--!strict
--[=[
	Batched Yield-Safe Signal Implementation

	Lua-side duplication of the [API of events on Roblox objects](https://create.roblox.com/docs/reference/engine/datatypes/RBXScriptSignal).

	Signals are needed for to ensure that for local events objects are passed by
	reference rather than by value where possible, as the BindableEvent objects
	always pass signal arguments by value, meaning tables will be deep copied.
	Roblox's deep copy method parses to a non-lua table compatable format.

	This class is designed to work both in deferred mode and in regular mode.
	It follows whatever mode is set.

	```lua
	local signal = Signal.new()

	local arg = {}

	signal:Connect(function(value)
		assert(arg == value, "Tables are preserved when firing a Signal")
	end)

	signal:Fire(arg)
	```

	:::info
	Why this over a direct [BindableEvent]? Well, in this case, the signal
	prevents Roblox from trying to serialize and desialize each table reference
	fired through the BindableEvent.
	:::

	This is a Signal class which has effectively identical behavior to a
	normal RBXScriptSignal, with the only difference being a couple extra
	stack frames at the bottom of the stack trace when an error is thrown
	This implementation caches runner coroutines, so the ability to yield in
	the signal handlers comes at minimal extra cost over a naive signal
	implementation that either always or never spawns a thread.

	Author notes:
	stravant - July 31st, 2021 - Created the file.
	Quenty - Auguest 21st, 2023 - Modified to fit Nevermore contract, with Moonwave docs

	@class GoodSignal
]=]

local freeRunnerThread: thread? = nil

-- Idle runner threads besides the free one. A fire has no free runner thread when it is inside a handler,
-- which runs in that thread itself, or when a handler yielded and took the thread with it. Its handlers then
-- run in a second thread, which is kept here once the first one is free again.
-- The table holds the threads weakly, so that the garbage collector still frees the ones that are not used.
local MAX_SPARE_RUNNER_THREADS = 16
local spareRunnerThreads: { thread } = setmetatable({} :: any, { __mode = "v" })

-- Function which acquires the handler runner thread it is called in, and runs
-- the function fn on it. The runner releases the thread afterwards.
local function acquireRunnerThreadAndCallEventHandler(fn, ...)
	freeRunnerThread = nil
	fn(...)
end

-- Coroutine runner that we create coroutines of. The coroutine can be
-- repeatedly resumed with functions to run followed by the argument to run
-- them with.
local function runEventHandlerInFreeThread()
	-- Note: We cannot use the initial set of arguments passed to
	-- runEventHandlerInFreeThread for a call to the handler, because those
	-- arguments would stay on the stack for the duration of the thread's
	-- existence, temporarily leaking references. Without access to raw bytecode
	-- there's no way for us to clear the "..." references from the stack.
	local runnerThread = coroutine.running()
	while true do
		acquireRunnerThreadAndCallEventHandler(coroutine.yield())
		-- The handler finished running, this runner thread is free again.
		-- If there was a currently idle runner thread already, it is kept as a spare.
		local otherRunnerThread = freeRunnerThread
		freeRunnerThread = runnerThread
		if otherRunnerThread then
			local spareCount = #spareRunnerThreads
			if spareCount < MAX_SPARE_RUNNER_THREADS then
				spareRunnerThreads[spareCount + 1] = otherRunnerThread
			end
		end
	end
end

-- Returns a spare runner thread, or a new one when there is no spare
local function takeRunnerThread(): thread
	local spareCount = #spareRunnerThreads
	if spareCount > 0 then
		local runnerThread = spareRunnerThreads[spareCount]
		spareRunnerThreads[spareCount] = nil
		return runnerThread
	end

	local runnerThread = coroutine.create(runEventHandlerInFreeThread)
	-- Get the runner thread to the first yield
	coroutine.resume(runnerThread)
	return runnerThread
end

--[=[
	A connection to a signal.

	@class Connection
]=]
local Connection = {}
Connection.ClassName = "Connection"
Connection.__index = Connection

export type SignalHandler<T...> = (T...) -> ()

export type Connection<T...> = typeof(setmetatable(
	{} :: {
		_signal: Signal<T...>?,
		_fn: SignalHandler<T...>?,
		_next: Connection<T...>?,
		_prev: (Connection<T...> | false)?,
	},
	{} :: typeof({ __index = Connection })
))

--[=[
	Constructs a new connection object. Not useful directly, use Signal:Connect instead.

	@param signal Signal<T...> -- The signal this connection is connected to
	@param fn (... T) -> () -- The function handler for this connection
	@return Connection
]=]
function Connection.new<T...>(signal: Signal<T...>, fn: SignalHandler<T...>): Connection<T...>
	return setmetatable({
		_signal = signal,
		_fn = fn,
	}, Connection) :: any
end

--[=[
	Returns whether the connection is still connected.

	@within Connection
	@return boolean
]=]
function Connection.IsConnected<T...>(self: Connection<T...>): boolean
	return rawget(self :: any, "_signal") ~= nil
end

--[=[
	Disconnects the connection from the signal.

	@within Connection
	@return ()
]=]
function Connection.Disconnect<T...>(self: Connection<T...>)
	local signal = rawget(self :: any, "_signal")
	if not signal then
		return
	end

	-- Unhook the node. Originally the good signal would not clear this signal and
	-- rely upon GC. However, this means that connections would keep themselves and other
	-- disconnected nodes in the chain alive, keeping the function closure alive, and in return
	-- keeping the signal alive. This means a `Maid` could keep full object trees alive if a
	-- connection was made to them.

	-- The list is doubly linked so unhooking is O(1). Walking from the head to find the
	-- previous node made disconnecting n connections oldest-first (the order a Maid cleans in) O(n^2).
	-- Writes don't need rawset: Connection has no __newindex. Reads do, since missing members error.
	local ourPrev = rawget(self :: any, "_prev")
	local ourNext = rawget(self :: any, "_next")

	if ourPrev then
		ourPrev._next = ourNext
	else
		signal._handlerListHead = ourNext or false
	end

	if ourNext then
		ourNext._prev = ourPrev
	end

	-- Clear all member variables that aren't _next so keeping a connection
	-- indexed allows for GC of other components. _next is kept so a Fire() that is
	-- currently on this node can still continue to the rest of the list.
	self._signal = nil
	self._fn = nil
	self._prev = nil
end

--[=[
	Alias for [Disconnect]

	@function Destroy
	@within Connection
]=]
Connection.Destroy = Connection.Disconnect

-- Make signal strict
setmetatable(Connection, {
	__index = function(_, key)
		error(string.format("Attempt to get Connection::%s (not a valid member)", tostring(key)), 2)
	end,
	__newindex = function(_, key, _)
		error(string.format("Attempt to set Connection::%s (not a valid member)", tostring(key)), 2)
	end,
})

-- Signal class
local Signal = {}
Signal.ClassName = "Signal"
Signal.__index = Signal

export type Signal<T...> = typeof(setmetatable(
	{} :: {
		_handlerListHead: Connection<T...> | false,
	},
	{} :: typeof({ __index = Signal })
))

--[=[
	Constructs a new signal.
	@return Signal<T...>
]=]
function Signal.new<T...>(): Signal<T...>
	return setmetatable({
		_handlerListHead = false,
	}, Signal) :: any
end

--[=[
	Returns whether a class is a signal

	@param value any
	@return boolean
]=]
function Signal.isSignal(value: any): boolean
	return type(value) == "table" and getmetatable(value) == Signal
end

--[=[
	Calls the function in a thread of its own, as [Signal.Fire] does for each handler, so the function
	may yield or error without affecting the caller. The thread is reused when the function returns
	without yielding, which makes this cheaper than `task.spawn`.

	@param fn (... T) -> () -- Function to call
	@param ... T -- Variable arguments to pass to the function
]=]
function Signal.spawn<T...>(fn: (T...) -> (), ...: T...): ()
	task.spawn(freeRunnerThread or takeRunnerThread(), fn, ...)
end

--[=[
	Connect a new handler to the event. Returns a connection object that can be disconnected.

	@param fn (... T) -> () -- Function handler called when `:Fire(...)` is called
	@return RBXScriptConnection
]=]
function Signal.Connect<T...>(self: Signal<T...>, fn: SignalHandler<T...>): Connection<T...>
	local head: any = self._handlerListHead
	local connection: any
	if head then
		-- Create with the link fields up front rather than adding them afterwards, which is slower.
		-- The first connection on a signal stays small, as most signals only have one.
		connection = setmetatable({
			_signal = self,
			_fn = fn,
			_next = head,
			_prev = false,
		}, Connection)
		head._prev = connection
	else
		connection = Connection.new(self, fn)
	end
	self._handlerListHead = connection
	return connection
end

--[=[
	Returns the number of connected handlers to the signal.

	@return number
]=]
function Signal.GetConnectionCount<T...>(self: Signal<T...>): number
	local n = 0
	local prev: any = self._handlerListHead
	while prev do
		n += 1
		prev = rawget(prev, "_next")
	end
	return n
end

--[=[
	Disconnects all connected events to the signal.

	:::info
	Disconnect all handlers. Since we use a linked list it suffices to clear the
	reference to the head handler.
	:::
]=]
function Signal.DisconnectAll<T...>(self: Signal<T...>): ()
	while self._handlerListHead do
		local last = self._handlerListHead
		last:Disconnect()
	end

	self._handlerListHead = false
end

--[=[
	Fire the event with the given arguments. All handlers will be invoked. Handlers follow

	::: info
	Signal:Fire(...) is implemented by running the handler functions on the
	coRunnerThread, and any time the resulting thread yielded without returning
	to us, that means that it yielded to the Roblox scheduler and has been taken
	over by Roblox scheduling, meaning we have to make a new coroutine runner.
	:::

	@param ... T -- Variable arguments to pass to handler
]=]
function Signal.Fire<T...>(self: Signal<T...>, ...: T...): ()
	local connection: any = self._handlerListHead
	while connection do
		-- capture our next node, which could after this be cleared or disconnected.
		-- any connections occuring during fire will be added to the _handerListHead and not be fired
		-- in this round. Any disconnections in the chain will still work here.
		local nextNode = rawget(connection, "_next")

		if rawget(connection, "_signal") then -- isConnected
			task.spawn(freeRunnerThread or takeRunnerThread(), connection._fn, ...)
		end

		connection = nextNode
	end
end

--[=[
	Wait for fire to be called, and return the arguments it was given.

	::: info
	Signal:Wait() is implemented in terms of a temporary connection using
	a Signal:Connect() which disconnects itself.
	:::

	@yields
	@return T
]=]
function Signal.Wait<T...>(self: Signal<T...>): T...
	local waitingCoroutine = coroutine.running()

	local connection: Connection<T...>
	connection = (self :: any):Connect(function(...)
		connection:Disconnect()
		if coroutine.status(waitingCoroutine) == "suspended" then
			task.spawn(waitingCoroutine, ...)
		end
	end)

	return coroutine.yield()
end

--[=[
	Connect a new, one-time handler to the event. Returns a connection object that can be disconnected.

	::: info
	-- Implement Signal:Once() in terms of a connection which disconnects
	-- itself before running the handler.
	:::

	@param fn (... T) -> () -- One-time function handler called when `:Fire(...)` is called
	@return RBXScriptConnection
]=]
function Signal.Once<T...>(self: Signal<T...>, fn: SignalHandler<T...>): Connection<T...>
	local connection: Connection<T...>
	connection = (self :: any):Connect(function(...)
		connection:Disconnect()
		fn(...)
	end)
	return connection
end

--[=[
	Alias for [DisconnectAll]

	@function Destroy
	@within Signal
]=]
Signal.Destroy = Signal.DisconnectAll

-- Make signal strict
setmetatable(Signal, {
	__index = function(_, key)
		error(string.format("Attempt to get Signal::%s (not a valid member)", tostring(key)), 2)
	end,
	__newindex = function(_, key, _)
		error(string.format("Attempt to set Signal::%s (not a valid member)", tostring(key)), 2)
	end,
})

return Signal
