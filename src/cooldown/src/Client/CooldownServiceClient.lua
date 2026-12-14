--!strict
--[=[
	@class CooldownServiceClient
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local CooldownServiceClient = {}
CooldownServiceClient.ServiceName = "CooldownServiceClient"
local ServiceBag = require("ServiceBag")

function CooldownServiceClient:Init(serviceBag: ServiceBag.ServiceBag)
	assert(not self._serviceBag, "Already initialized")
	self._serviceBag = assert(serviceBag, "No serviceBag")

	-- External
	self._serviceBag:GetService(require("TimeSyncService"))

	-- Internal
	self._serviceBag:GetService(require("CooldownClient"))
	self._serviceBag:GetService(require("CooldownShared"))
end

return CooldownServiceClient
