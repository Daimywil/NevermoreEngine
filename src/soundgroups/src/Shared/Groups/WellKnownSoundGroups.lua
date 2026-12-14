--!strict
--[=[
	@class WellKnownSoundGroups
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

export type WellKnownSoundGroups = {
	MASTER: "Master",
	SFX: "Master.SoundEffects",
	MUSIC: "Master.Music",
	VOICE: "Master.Voice",
}

return Table.readonly({
	MASTER = "Master",

	SFX = "Master.SoundEffects",
	MUSIC = "Master.Music",
	VOICE = "Master.Voice",
} :: WellKnownSoundGroups)
