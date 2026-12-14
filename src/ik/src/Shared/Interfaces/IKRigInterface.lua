--!nonstrict
--[=[
	@class IKRigInterface
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local TieDefinition = require("TieDefinition")

return TieDefinition.new("IKRig", {
	GetPlayer = TieDefinition.Types.METHOD,
	GetHumanoid = TieDefinition.Types.METHOD,

	PromiseLeftArm = TieDefinition.Types.METHOD,
	PromiseRightArm = TieDefinition.Types.METHOD,
	GetLeftArm = TieDefinition.Types.METHOD,
	GetRightArm = TieDefinition.Types.METHOD,

	GetAimPosition = TieDefinition.Types.METHOD,
})
