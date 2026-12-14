--!strict
--[=[
	@class SoundGroupVolumeProperties
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local RoguePropertyTableDefinition = require("RoguePropertyTableDefinition")

return RoguePropertyTableDefinition.new("SoundGroupVolume", {
	Volume = 1,
})
