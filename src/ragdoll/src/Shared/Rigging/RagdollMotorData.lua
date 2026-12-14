--!nonstrict
--[=[
	@class RagdollMotorData
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local AdorneeData = require("AdorneeData")

return AdorneeData.new({
	IsMotorAnimated = false,
	RagdollSpringReturnSpeed = 20,
})
