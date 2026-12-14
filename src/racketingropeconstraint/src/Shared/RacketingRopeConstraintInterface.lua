--!nonstrict
--[=[
	@class RacketingRopeConstraintInterface
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local TieDefinition = require("TieDefinition")

return TieDefinition.new("RacketingRopeConstraint", {
	PromiseConstrained = TieDefinition.Types.METHOD,
	ObserveIsConstrained = TieDefinition.Types.METHOD,
})
