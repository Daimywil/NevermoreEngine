--!nonstrict
--[=[
	@class PlayerSettingsInterface
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local TieDefinition = require("TieDefinition")

return TieDefinition.new("PlayerSettings", {
	GetSettingProperty = TieDefinition.Types.METHOD,
	GetValue = TieDefinition.Types.METHOD,
	SetValue = TieDefinition.Types.METHOD,
	ObserveValue = TieDefinition.Types.METHOD,
	RestoreDefault = TieDefinition.Types.METHOD,
	EnsureInitialized = TieDefinition.Types.METHOD,
	GetPlayer = TieDefinition.Types.METHOD,
})
