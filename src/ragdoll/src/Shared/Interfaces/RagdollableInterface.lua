--!nonstrict
--[=[
	@class RagdollableInterface
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local TieDefinition = require("TieDefinition")

return TieDefinition.new("Ragdollable", {
	Ragdolled = TieDefinition.Types.SIGNAL,
	Unragdolled = TieDefinition.Types.SIGNAL,

	Ragdoll = TieDefinition.Types.METHOD,
	Unragdoll = TieDefinition.Types.METHOD,
	ObserveIsRagdolled = TieDefinition.Types.METHOD,
	IsRagdolled = TieDefinition.Types.METHOD,
})
