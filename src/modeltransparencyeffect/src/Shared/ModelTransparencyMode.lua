--!strict
--[=[
	@class ModelTransparencyMode
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local SimpleEnum = require("SimpleEnum")

export type ModelTransparencyMode = "SetTransparency" | "SetLocalTransparencyModifier"

return SimpleEnum.new({
	TRANSPARENCY = "SetTransparency" :: "SetTransparency",
	LOCAL_TRANSPARENCY = "SetLocalTransparencyModifier" :: "SetLocalTransparencyModifier",
})
