--!nonstrict
--[[
	Unit tests for Brio.lua
]]

local require = (require :: any)(
		game:GetService("ServerScriptService"):FindFirstChild("LoaderUtils", true).Parent
	).bootstrapStory(script) :: typeof(require(script.Parent.loader).load(script))

local Brio = require("Brio")
local Jest = require("Jest")

local describe = Jest.Globals.describe
local expect = Jest.Globals.expect
local it = Jest.Globals.it

local function createLog()
	local log = {}
	return log, function(text)
		return function()
			table.insert(log, text)
		end
	end
end

describe("Brio:ToMaid()", function()
	it("should clean the maid once when the brio dies", function()
		local log, add = createLog()
		local brio = Brio.new(1)
		brio:ToMaid():GiveTask(add("maid"))
		expect(log).toEqual({})

		brio:Kill()
		brio:Kill()
		expect(log).toEqual({ "maid" })
	end)

	it("should clean the newest maid first", function()
		local log, add = createLog()
		local brio = Brio.new(1)
		brio:ToMaid():GiveTask(add("maid 1"))
		brio:ToMaid():GiveTask(add("maid 2"))
		brio:ToMaid():GiveTask(add("maid 3"))

		brio:Kill()
		expect(log).toEqual({ "maid 3", "maid 2", "maid 1" })
	end)

	it("should keep its place between died listeners", function()
		local log, add = createLog()
		local brio = Brio.new(1)
		brio:ToMaid():GiveTask(add("maid 1"))
		brio:GetDiedSignal():Connect(add("listener 1"))
		brio:ToMaid():GiveTask(add("maid 2"))
		brio:GetDiedSignal():Connect(add("listener 2"))

		brio:Kill()
		expect(log).toEqual({ "listener 2", "maid 2", "listener 1", "maid 1" })
	end)

	it("should not clean a maid again that was cleaned before the brio died", function()
		local log, add = createLog()
		local brio = Brio.new(1)
		local maid = brio:ToMaid()
		maid:GiveTask(add("before"))
		maid:DoCleaning()
		maid:GiveTask(add("after"))

		brio:Kill()
		expect(log).toEqual({ "before" })
	end)

	it("should not clean a maid again that was cleaned before the died signal was made", function()
		local log, add = createLog()
		local brio = Brio.new(1)
		local maid = brio:ToMaid()
		maid:DoCleaning()
		maid:GiveTask(add("after"))
		brio:GetDiedSignal():Connect(add("listener"))

		brio:Kill()
		expect(log).toEqual({ "listener" })
	end)

	it("should clean a maid that is made after another one was cleaned", function()
		local log, add = createLog()
		local brio = Brio.new(1)
		brio:ToMaid():DoCleaning()
		brio:ToMaid():GiveTask(add("maid 2"))

		brio:Kill()
		expect(log).toEqual({ "maid 2" })
	end)

	it("should be dead while the maid is cleaned", function()
		local brio = Brio.new(1)
		local wasDead
		brio:ToMaid():GiveTask(function()
			wasDead = brio:IsDead()
			brio:Kill()
		end)

		brio:Kill()
		expect(wasDead).toEqual(true)
	end)

	it("should clean the other maids when a task yields", function()
		local log, add = createLog()
		local brio = Brio.new(1)
		local thread
		brio:ToMaid():GiveTask(add("maid 1"))
		brio:ToMaid():GiveTask(function()
			thread = coroutine.running()
			coroutine.yield()
			table.insert(log, "resumed")
		end)

		brio:Kill()
		expect(log).toEqual({ "maid 1" })

		task.spawn(thread)
		expect(log).toEqual({ "maid 1", "resumed" })
	end)

	it("should not make who kills the brio wait for a task that yields", function()
		local thread
		local log, add = createLog()
		local brio = Brio.new(1)
		brio:ToMaid():GiveTask(function()
			thread = coroutine.running()
			coroutine.yield()
		end)

		brio:Kill()
		add("killed")()
		expect(log).toEqual({ "killed" })
		task.spawn(thread)
	end)

	it("should throw when the brio is dead", function()
		local brio = Brio.new(1)
		brio:Kill()

		expect(function()
			brio:ToMaid()
		end).toThrow("Brio is dead")
	end)
end)

describe("Brio:ToMaidAndValue()", function()
	it("should return a maid and every value", function()
		local maid, first, second = Brio.new("a", "b"):ToMaidAndValue()
		expect(maid.ClassName).toEqual("Maid")
		expect(first).toEqual("a")
		expect(second).toEqual("b")
	end)
end)
