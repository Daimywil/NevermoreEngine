--!strict
--[=[
	@class SpawnServiceClient
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local ServiceBag = require("ServiceBag")

local SpawnServiceClient = {}
SpawnServiceClient.ServiceName = "SpawnServiceClient"

function SpawnServiceClient:Init(serviceBag: ServiceBag.ServiceBag)
	assert(not self._serviceBag, "Already initialized")
	self._serviceBag = assert(serviceBag, "No serviceBag")

	self._serviceBag:GetService(require("CmdrServiceClient"))
end

return SpawnServiceClient
