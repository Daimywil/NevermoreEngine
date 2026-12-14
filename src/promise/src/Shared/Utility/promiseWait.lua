--!strict
--[=[
	Wraps the task.delay() API in a promise

	@class promiseWait
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Promise = require("Promise")

return function(time: number): Promise.Promise<()>
	return Promise.new(function(resolve, _)
		task.delay(time, function()
			resolve()
		end)
	end)
end
