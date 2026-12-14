--!strict
--[=[
	@class GameConfigServiceConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	DEFAULT_CONFIG_NAME = "DefaultGameConfig",
})
