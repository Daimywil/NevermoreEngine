--!strict
--[=[
	@class TimeSyncConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	REMOTE_EVENT_NAME = "TimeSyncServiceRemoteEvent",
	REMOTE_FUNCTION_NAME = "TimeSyncServiceRemoteFunction",
})
