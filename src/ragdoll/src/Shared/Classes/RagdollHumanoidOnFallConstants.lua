--!nonstrict
--[=[
	Constants for [RagdollHumanoidOnFall].
	@class RagdollHumanoidOnFallConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	REMOTE_EVENT_NAME = "RagdollHumanoidOnFallRemoteEvent",
})
