--!strict
--[=[
	Token to use for deleting.
	@server
	@class DataStoreDeleteToken
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Symbol = require("Symbol")

export type DataStoreDeleteToken = Symbol.Symbol

return Symbol.named("dataStoreDeleteToken") :: DataStoreDeleteToken
