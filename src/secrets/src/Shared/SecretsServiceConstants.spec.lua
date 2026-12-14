--!nonstrict
--[[
	@class SecretsServiceConstants.spec.lua
]]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Jest = require("Jest")
local SecretsServiceConstants = require("SecretsServiceConstants")

local describe = Jest.Globals.describe
local expect = Jest.Globals.expect
local it = Jest.Globals.it

describe("SecretsServiceConstants", function()
	it("should have REMOTE_FUNCTION_NAME as a string", function()
		expect(type(SecretsServiceConstants.REMOTE_FUNCTION_NAME)).toEqual("string")
	end)

	it("should have REQUEST_SECRET_KEY_NAMES_LIST as a string", function()
		expect(type(SecretsServiceConstants.REQUEST_SECRET_KEY_NAMES_LIST)).toEqual("string")
	end)
end)
