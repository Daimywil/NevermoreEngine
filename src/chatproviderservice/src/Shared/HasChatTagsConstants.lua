--!strict
--[=[
	@class HasChatTagsConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	TAG_CONTAINER_NAME = "ChatProviderService_ChatTags",
})
