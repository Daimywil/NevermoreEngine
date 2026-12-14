--!nonstrict
--[=[
	@class RoguePropertyArrayConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	ARRAY_ENTRY_PERFIX = "ArrayEntry_",
})
