--!strict
--[[
	Provides translations for game configuration
	@class GameConfigTranslator
]]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

return require("JSONTranslator").new("GameConfigTranslator", "en", {
	assetKeys = {
		name = {
			unknown = "???",
		},
		description = {
			unknown = "???",
		},
	},
})
