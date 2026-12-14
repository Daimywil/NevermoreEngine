--!strict
--[[
	@class InputKeyMapTranslator
]]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

return require("JSONTranslator").new("InputKeyMapTranslator", "en", {})
