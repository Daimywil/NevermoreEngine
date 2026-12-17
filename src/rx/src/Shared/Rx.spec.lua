--!nonstrict
--[[
	@class Rx.spec.lua
]]

local require = (require :: any)(
		game:GetService("ServerScriptService"):FindFirstChild("LoaderUtils", true).Parent
	).bootstrapStory(script) :: typeof(require(script.Parent.loader).load(script))

local Jest = require("Jest")
local Observable = require("Observable")
local Rx = require("Rx")

local describe = Jest.Globals.describe
local expect = Jest.Globals.expect
local it = Jest.Globals.it

describe("Rx.combineLatest({})", function()
	local observe = Rx.combineLatest({})
	local externalResult

	it("should execute immediately", function()
		local sub = observe:Subscribe(function(result)
			externalResult = result
		end)

		expect(externalResult).toEqual(expect.any("table"))
		sub:Destroy()
	end)
end)

describe("Rx.combineLatest({ value = 5 })", function()
	local observe = Rx.combineLatest({ value = 5 })
	local externalResult

	it("should execute immediately", function()
		local sub = observe:Subscribe(function(result)
			externalResult = result
		end)

		expect(externalResult).toEqual(expect.any("table"))
		expect(externalResult.value).toEqual(5)
		sub:Destroy()
	end)
end)

describe("Rx.combineLatest({ value = Rx.of(5) })", function()
	local observe = Rx.combineLatest({ value = Rx.of(5) })
	local externalResult

	it("should execute immediately", function()
		local sub = observe:Subscribe(function(result)
			externalResult = result
		end)

		expect(externalResult).toEqual(expect.any("table"))
		expect(externalResult.value).toEqual(5)
		sub:Destroy()
	end)
end)

-- An observable whose subscriptions can be fired by hand, and a log of when it is subscribed to and cleaned up.
local function createSource(name, log)
	local source = {}
	source.observable = Observable.new(function(sub)
		table.insert(log, "subscribe " .. name)
		source.sub = sub
		return function()
			table.insert(log, "clean " .. name)
		end
	end)
	return source
end

-- Runs the same cases for a different number of observables, since each number may have its own implementation
for count = 1, 4 do
	describe(string.format("Rx.combineLatestValues with %d observables", count), function()
		local function setup()
			local log = {}
			local sources = {}
			local observables = {}
			for index = 1, count do
				sources[index] = createSource(tostring(index), log)
				observables[index] = sources[index].observable
			end
			local sub = Rx.combineLatestValues(table.unpack(observables)):Subscribe(function(...)
				local values = {}
				for index = 1, select("#", ...) do
					values[index] = tostring((select(index, ...)))
				end
				table.insert(log, "fire " .. table.concat(values, " "))
			end, function(message)
				table.insert(log, "fail " .. tostring(message))
			end, function()
				table.insert(log, "complete")
			end)
			return sub, sources, log
		end

		it("should subscribe in order and emit once every observable has emitted", function()
			local sub, sources, log = setup()
			local expected = {}
			for index = 1, count do
				table.insert(expected, "subscribe " .. index)
			end
			expect(log).toEqual(expected)

			local values = {}
			for index = count, 1, -1 do
				sources[index].sub:Fire("v" .. index)
				values[index] = "v" .. index
			end
			table.insert(expected, "fire " .. table.concat(values, " "))
			expect(log).toEqual(expected)

			sources[1].sub:Fire("again")
			values[1] = "again"
			table.insert(expected, "fire " .. table.concat(values, " "))
			expect(log).toEqual(expected)
			sub:Destroy()
		end)

		it("should count nil as a value", function()
			local sub, sources, log = setup()
			table.clear(log)
			for index = 1, count do
				sources[index].sub:Fire(nil)
			end
			expect(log).toEqual({ "fire " .. table.concat(table.create(count, "nil"), " ") })
			sub:Destroy()
		end)

		it("should clean every subscription up", function()
			local sub, _sources, log = setup()
			table.clear(log)
			sub:Destroy()
			local expected = {}
			for index = 1, count do
				table.insert(expected, "clean " .. index)
			end
			expect(log).toEqual(expected)
		end)

		it("should complete once every observable has completed", function()
			local sub, sources, log = setup()
			for index = 1, count do
				expect(table.find(log, "complete")).toEqual(nil)
				sources[index].sub:Complete()
			end
			expect(table.find(log, "complete")).toEqual(expect.any("number"))
			expect(sub:IsPending()).toEqual(false)
		end)

		it("should fail when an observable fails", function()
			local sub, sources, log = setup()
			sources[count].sub:Fail("broken")
			expect(table.find(log, "fail broken")).toEqual(expect.any("number"))
			expect(sub:IsPending()).toEqual(false)
		end)
	end)
end

describe("Rx.combineLatestValues", function()
	it("should not emit for an observable that is subscribed to after another one failed", function()
		local results = {}
		local failed = false
		local sub = Rx.combineLatestValues(Rx.failed(), Rx.of(1)):Subscribe(function(...)
			table.insert(results, { ... })
		end, function()
			failed = true
		end)

		expect(failed).toEqual(true)
		expect(results).toEqual({})
		sub:Destroy()
	end)

	it("should emit and complete without observables", function()
		local fired, completed = 0, 0
		Rx.combineLatestValues():Subscribe(function()
			fired += 1
		end, nil, function()
			completed += 1
		end)

		expect(fired).toEqual(1)
		expect(completed).toEqual(1)
	end)
end)

describe("Rx.combineLatestMap", function()
	it("should emit what project returns for the latest values", function()
		local log = {}
		local a, b, c = createSource("a", log), createSource("b", log), createSource("c", log)
		local pairResults = {}
		local listResults = {}
		local pairSub = Rx.combineLatestMap(function(x, y)
			return x + y
		end, a.observable, b.observable):Subscribe(function(value)
			table.insert(pairResults, value)
		end)
		local firstA, firstB = a.sub, b.sub
		local listSub = Rx.combineLatestMap(function(x, y, z)
			return x + y + z
		end, a.observable, b.observable, c.observable):Subscribe(function(value)
			table.insert(listResults, value)
		end)

		firstA:Fire(1)
		firstB:Fire(10)
		firstA:Fire(2)
		a.sub:Fire(1)
		b.sub:Fire(10)
		c.sub:Fire(100)
		b.sub:Fire(20)

		expect(pairResults).toEqual({ 11, 12 })
		expect(listResults).toEqual({ 111, 121 })
		pairSub:Destroy()
		listSub:Destroy()
	end)
end)

describe("Rx.skipWhile", function()
	it("should emit the value that ends the skipping and every value after it", function()
		local results = {}
		local sub = Rx.of(0, 0, 1, 0, 2)
			:Pipe({
				Rx.skipWhile(function(_, value)
					return value == 0
				end),
			})
			:Subscribe(function(value)
				table.insert(results, value)
			end)

		expect(results).toEqual({ 1, 0, 2 })
		sub:Destroy()
	end)

	it("should pass a 1-based index to the predicate", function()
		local indexes = {}
		local sub = Rx.of("a", "b", "c")
			:Pipe({
				Rx.skipWhile(function(index)
					table.insert(indexes, index)
					return index < 2
				end),
			})
			:Subscribe(function() end)

		expect(indexes).toEqual({ 1, 2 })
		sub:Destroy()
	end)
end)
