--!strict
--[=[
	Constants for the permission system
	@class PermissionProviderConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

export type PermissionProviderConstants = {
	DEFAULT_REMOTE_FUNCTION_NAME: "PermissionProviderDefaultRemoteFunction",
	GROUP_RANK_CONFIG_TYPE: "GroupRankConfigType",
	SINGLE_USER_CONFIG_TYPE: "SingleUserConfigType",
}

return Table.readonly({
	DEFAULT_REMOTE_FUNCTION_NAME = "PermissionProviderDefaultRemoteFunction",

	-- types
	GROUP_RANK_CONFIG_TYPE = "GroupRankConfigType",
	SINGLE_USER_CONFIG_TYPE = "SingleUserConfigType",
} :: PermissionProviderConstants)
