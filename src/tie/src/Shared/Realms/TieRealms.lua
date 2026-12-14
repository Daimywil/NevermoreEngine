--!strict
--[=[
	Realms sort of have to be a first class citizen...

	@class TieRealms
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local SimpleEnum = require("SimpleEnum")

export type TieRealm = "shared" | "client" | "server"

return SimpleEnum.new({
	SHARED = "shared" :: "shared",
	CLIENT = "client" :: "client",
	SERVER = "server" :: "server",
})
