--!strict
--[=[
    @class SoundGroupVolumeInterface
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local TieDefinition = require("TieDefinition")

return TieDefinition.new("SoundGroupVolume", {
	CreateMultiplier = TieDefinition.Types.METHOD,
})
