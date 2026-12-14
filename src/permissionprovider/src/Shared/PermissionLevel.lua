--!strict
--[=[
	@class PermissionLevel
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local SimpleEnum = require("SimpleEnum")

export type PermissionLevel = "admin" | "creator"

return SimpleEnum.new({
	ADMIN = "admin" :: "admin",
	CREATOR = "creator" :: "creator",
})
