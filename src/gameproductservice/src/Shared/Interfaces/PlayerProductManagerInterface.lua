--!nonstrict
--[=[
	@class PlayerProductManagerInterface
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local TieDefinition = require("TieDefinition")

return TieDefinition.new("PlayerProductManager", {
	GetPlayer = TieDefinition.Types.METHOD,
	IsOwnable = TieDefinition.Types.METHOD,
	IsPromptOpen = TieDefinition.Types.METHOD,
	PromisePlayerPromptClosed = TieDefinition.Types.METHOD,
	GetAssetTrackerOrError = TieDefinition.Types.METHOD,
	GetOwnershipTrackerOrError = TieDefinition.Types.METHOD,
})
