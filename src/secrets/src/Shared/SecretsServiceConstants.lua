--!strict
--[=[
	@class SecretsServiceConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	REMOTE_FUNCTION_NAME = "SecretsServiceRemoteFunction",
	REQUEST_SECRET_KEY_NAMES_LIST = "requestSecretKeyNamesList",
})
