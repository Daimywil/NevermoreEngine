--!nonstrict
--[[
	@class ChatProviderTranslator
]]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

return require("JSONTranslator").new("ChatProviderTranslator", "en", {
	chatTags = {
		dev = "(dev)",
		mod = "(mod)",
	},
})
