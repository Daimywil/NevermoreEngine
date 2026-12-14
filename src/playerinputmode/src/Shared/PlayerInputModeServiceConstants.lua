--!strict
--[=[
	@class PlayerInputModeServiceConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	REMOTE_EVENT_NAME = "PlayerInputModeRemoteEvent",
	INPUT_MODE_ATTRIBUTE = "PlayerInputMode",
	REQUEST_SET_INPUT_MODE = "requestSetInputMode",
})
