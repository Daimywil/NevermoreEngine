--!strict
--[=[
	@class RemotingRealmUtils
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local RunService = game:GetService("RunService")

local RemotingRealms = require("RemotingRealms")

local RemotingRealmUtils = {}

function RemotingRealmUtils.isRemotingRealm(realm: any): boolean
	return realm == RemotingRealms.SERVER or realm == RemotingRealms.CLIENT
end

function RemotingRealmUtils.inferRemotingRealm(): RemotingRealms.RemotingRealm
	if RunService:IsServer() then
		return RemotingRealms.SERVER
	elseif RunService:IsClient() then
		return RemotingRealms.CLIENT
	else
		error("[RemotingRealmUtils.inferRemotingRealm] - Unknown RunService state")
	end
end

return RemotingRealmUtils
