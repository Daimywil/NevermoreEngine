--!strict
--[=[
	@class GameConfigConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	GAME_ID_ATTRIBUTE = "GameId",
})
