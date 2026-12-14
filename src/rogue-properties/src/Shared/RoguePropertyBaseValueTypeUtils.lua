--!nonstrict
--[=[
	@class RoguePropertyBaseValueTypeUtils
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local RoguePropertyBaseValueTypes = require("RoguePropertyBaseValueTypes")

local RoguePropertyBaseValueTypeUtils = {}

function RoguePropertyBaseValueTypeUtils.isRoguePropertyBaseValueType(value)
	return value == RoguePropertyBaseValueTypes.INSTANCE or value == RoguePropertyBaseValueTypes.ANY
end

return RoguePropertyBaseValueTypeUtils
