--!strict
--[=[
	@class TemplateReplicationModes
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local SimpleEnum = require("SimpleEnum")

export type TemplateReplicationMode = "client" | "server" | "shared"

return SimpleEnum.new({
	CLIENT = "client" :: "client",
	SERVER = "server" :: "server",
	SHARED = "shared" :: "shared",
})
