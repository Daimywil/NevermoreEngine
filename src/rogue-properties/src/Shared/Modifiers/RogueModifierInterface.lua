--!nonstrict
--[=[
	@class RogueModifierInterface
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local TieDefinition = require("TieDefinition")

return TieDefinition.new("RogueModifier", {
	Order = TieDefinition.Types.PROPERTY,
	Source = TieDefinition.Types.PROPERTY,

	--
	GetModifiedVersion = TieDefinition.Types.METHOD,
	ObserveModifiedVersion = TieDefinition.Types.METHOD,
	GetInvertedVersion = TieDefinition.Types.METHOD,
})
