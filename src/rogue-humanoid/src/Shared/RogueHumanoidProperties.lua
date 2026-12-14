--!nonstrict
--[=[
	@class RogueHumanoidProperties
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local StarterPlayer = game:GetService("StarterPlayer")

local RoguePropertyTableDefinition = require("RoguePropertyTableDefinition")

return RoguePropertyTableDefinition.new("RogueHumanoidProperties", {
	WalkSpeed = StarterPlayer.CharacterWalkSpeed,
	JumpHeight = StarterPlayer.CharacterJumpHeight,
	JumpPower = StarterPlayer.CharacterJumpPower,
	CharacterUseJumpPower = StarterPlayer.CharacterUseJumpPower,

	Scale = 1,
	ScaleMax = 20,
	ScaleMin = 0.2,

	MaxHealth = 100,
})
