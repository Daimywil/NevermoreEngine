--!nonstrict
--[=[
	@class PlayerAssetMarketTrackerInterface
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local TieDefinition = require("TieDefinition")

return TieDefinition.new("PlayerAssetMarketTracker", {
	ObservePromptOpenCount = TieDefinition.Types.METHOD,
	ObserveAssetPurchased = TieDefinition.Types.METHOD,
	PromisePromptPurchase = TieDefinition.Types.METHOD,
	HasPurchasedThisSession = TieDefinition.Types.METHOD,
	IsPromptOpen = TieDefinition.Types.METHOD,

	Purchased = TieDefinition.Types.SIGNAL,
	PromptClosed = TieDefinition.Types.SIGNAL,
	ShowPromptRequested = TieDefinition.Types.SIGNAL,
})
