--!nonstrict
--[=[
	@class RoguePropertyConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	INSTANCE_ATTRIBUTE_VALUE = "_DATAMODEL_INSTANCE",
})
