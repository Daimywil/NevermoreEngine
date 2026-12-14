--!nonstrict
--[[
	@class PermissionLevel.spec.lua
]]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Jest = require("Jest")
local PermissionLevel = require("PermissionLevel")

local describe = Jest.Globals.describe
local expect = Jest.Globals.expect
local it = Jest.Globals.it

describe("PermissionLevel", function()
	it("should have ADMIN set to admin", function()
		expect(PermissionLevel.ADMIN).toEqual("admin")
	end)

	it("should have CREATOR set to creator", function()
		expect(PermissionLevel.CREATOR).toEqual("creator")
	end)
end)
