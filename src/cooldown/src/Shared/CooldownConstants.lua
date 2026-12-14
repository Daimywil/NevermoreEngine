--!strict
--[=[
	Holds constants for the cooldown.
	@class CooldownConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	COOLDOWN_TIME_NAME = "CooldownTime",
	COOLDOWN_START_TIME_ATTRIBUTE = "CooldownStartTime",
})
