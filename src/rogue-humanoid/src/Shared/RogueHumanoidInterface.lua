--!strict
--[=[
	@class RogueHumanoidInterface
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local TieDefinition = require("TieDefinition")

return TieDefinition.new("RogueHumanoid", {
	CreateMultiplier = TieDefinition.Types.METHOD,
	CreateAdditive = TieDefinition.Types.METHOD,
})
