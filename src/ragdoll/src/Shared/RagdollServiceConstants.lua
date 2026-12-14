--!strict
--[=[
	@class RagdollServiceConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	SCREEN_SHAKE_ENABLED_ATTRIBUTE = "RagdollScreenShakeEnabled",
})
