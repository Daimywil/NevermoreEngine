--!nonstrict
--[[
	Unit tests for BrioUtils.lua
]]

local require = (require :: any)(
		game:GetService("ServerScriptService"):FindFirstChild("LoaderUtils", true).Parent
	).bootstrapStory(script) :: typeof(require(script.Parent.loader).load(script))

local Brio = require("Brio")
local BrioUtils = require("BrioUtils")
local Jest = require("Jest")

local describe = Jest.Globals.describe
local expect = Jest.Globals.expect
local it = Jest.Globals.it

describe("BrioUtils.flatten({})", function()
	local brio = BrioUtils.flatten({})

	describe("should return a brio that", function()
		it("is a brio", function()
			expect(brio).toEqual(expect.any("table"))
			expect(Brio.isBrio(brio)).toEqual(true)
		end)

		it("is alive", function()
			expect(not brio:IsDead()).toEqual(true)
		end)

		it("contains a table", function()
			expect(brio:GetValue()).toEqual(expect.any("table"))
		end)

		it("contains a table with nothing in it", function()
			expect(next(brio:GetValue())).toEqual(nil)
		end)
	end)
end)

describe("BrioUtils.flatten with out a brio in it", function()
	local brio = BrioUtils.flatten({
		value = 5,
	})

	describe("should return a brio that", function()
		it("is a brio", function()
			expect(brio).toEqual(expect.any("table"))
			expect(Brio.isBrio(brio)).toEqual(true)
		end)

		it("is alive", function()
			expect(not brio:IsDead()).toEqual(true)
		end)

		it("contains a table", function()
			expect(brio:GetValue()).toEqual(expect.any("table"))
		end)

		it("contains a table with value", function()
			expect(brio:GetValue().value).toEqual(5)
		end)
	end)
end)

describe("BrioUtils.flatten a dead brio in it", function()
	local brio = BrioUtils.flatten({
		value = Brio.DEAD,
	})

	describe("should return a brio that", function()
		it("is a brio", function()
			expect(brio).toEqual(expect.any("table"))
			expect(Brio.isBrio(brio)).toEqual(true)
		end)

		it("is dead", function()
			expect(brio:IsDead()).toEqual(true)
		end)
	end)
end)

-- Every way to derive a brio from one other brio
for name, derive in
	{
		clone = BrioUtils.clone,
		withOtherValues = function(brio)
			return BrioUtils.withOtherValues(brio, 1)
		end,
		first = function(brio)
			return BrioUtils.first({ brio }, 1)
		end,
		extend = function(brio)
			return BrioUtils.extend(brio, 1)
		end,
		prepend = function(brio)
			return BrioUtils.prepend(brio, 1)
		end,
	}
do
	describe("BrioUtils." .. name, function()
		it("should return a brio that dies with the original", function()
			local brio = Brio.new("a")
			local derived = derive(brio)
			local cleaned = 0
			derived:ToMaid():GiveTask(function()
				cleaned += 1
			end)
			expect(derived:IsDead()).toEqual(false)

			brio:Kill()
			expect(derived:IsDead()).toEqual(true)
			expect(cleaned).toEqual(1)
		end)

		it("should let go of the original when it dies first", function()
			local brio = Brio.new("a")
			local derived = derive(brio)
			expect(brio:GetDiedSignal():GetConnectionCount()).toEqual(1)

			derived:Kill()
			expect(brio:IsDead()).toEqual(false)
			expect(brio:GetDiedSignal():GetConnectionCount()).toEqual(0)
		end)

		it("should return a dead brio for a dead one", function()
			local brio = Brio.new("a")
			brio:Kill()
			expect(derive(brio):IsDead()).toEqual(true)
		end)
	end)
end

describe("BrioUtils.first with several brios", function()
	it("should die with any of them and let go of the others", function()
		for index = 1, 3 do
			local brios = { Brio.new("a"), Brio.new("b"), Brio.new("c") }
			local first = BrioUtils.first(brios, "value")
			expect(first:GetValue()).toEqual("value")

			brios[index]:Kill()
			expect(first:IsDead()).toEqual(true)
			for _, brio in brios do
				if not brio:IsDead() then
					expect(brio:GetDiedSignal():GetConnectionCount()).toEqual(0)
				end
			end
		end
	end)

	it("should stay alive without any", function()
		expect(BrioUtils.first({}, "value"):IsDead()).toEqual(false)
	end)
end)

describe("BrioUtils.merge", function()
	it("should have the values of both and die with either", function()
		for index = 1, 2 do
			local brios = { Brio.new("a"), Brio.new("b") }
			local merged = BrioUtils.merge(brios[1], brios[2])
			local first, second = merged:GetValue()
			expect(first).toEqual("a")
			expect(second).toEqual("b")

			brios[index]:Kill()
			expect(merged:IsDead()).toEqual(true)
			expect(brios[3 - index]:GetDiedSignal():GetConnectionCount()).toEqual(0)
		end
	end)
end)
