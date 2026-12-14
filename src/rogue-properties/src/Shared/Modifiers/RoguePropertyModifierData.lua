--!nonstrict
--[=[
	@class RoguePropertyModifierData
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local AdorneeData = require("AdorneeData")
local AdorneeDataEntry = require("AdorneeDataEntry")
local ValueBaseValue = require("ValueBaseValue")
local t = require("t")

return AdorneeData.new({
	Enabled = true,
	Order = 0,
	RoguePropertySourceLink = AdorneeDataEntry.new(t.optional(t.Instance), function(adornee)
		return ValueBaseValue.new(adornee, "ObjectValue", "RoguePropertySourceLink", nil)
	end),
})
