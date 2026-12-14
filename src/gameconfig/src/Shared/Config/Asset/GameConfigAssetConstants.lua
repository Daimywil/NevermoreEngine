--!strict
--[=[
	@class GameConfigAssetConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	ASSET_TYPE_ATTRIBUTE = "AssetType",
	ASSET_ID_ATTRIBUTE = "AssetId",
})
