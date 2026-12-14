--!nonstrict
--[=[
	@class ClipCharacterConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	COLLISION_GROUP_NAME = "ClipCharacters",
})
