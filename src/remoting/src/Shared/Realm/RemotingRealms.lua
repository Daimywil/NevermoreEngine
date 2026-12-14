--!strict
--[=[
	@class RemotingRealms
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local SimpleEnum = require("SimpleEnum")

export type RemotingRealm = "server" | "client"

return SimpleEnum.new({
	SERVER = "server" :: "server",
	CLIENT = "client" :: "client",
})
