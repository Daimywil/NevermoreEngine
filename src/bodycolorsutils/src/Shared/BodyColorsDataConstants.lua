--!nonstrict
--[=[
	@class BodyColorsDataConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	ATTRIBUTE_MAPPING = {
		headColor = "HeadColor",
		leftArmColor = "LeftArmColor",
		leftLegColor = "LeftLegColor",
		rightArmColor = "RightArmColor",
		rightLegColor = "RightLegColor",
		torsoColor = "TorsoColor",
	},
})
