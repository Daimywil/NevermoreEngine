--!strict
--[=[
	@class ChatTagConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	TAG_TEXT_ATTRIBUTE = "TagText",
	TAG_COLOR_ATTRIBUTE = "TagColor",
	TAG_KEY_ATTRIBUTE = "ChatTagKey",
	TAG_LOCALIZED_TEXT_ATTRIBUTE = "TagLocalizedText",
	TAG_PRIORITY_ATTRIBUTE = "TagPriority",
	USER_DISABLED_ATTRIBUTE = "UserDisabled",
})
