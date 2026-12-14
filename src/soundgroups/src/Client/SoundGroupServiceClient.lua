--!strict
--[=[
	@class SoundGroupServiceClient
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Maid = require("Maid")
local ServiceBag = require("ServiceBag")

local SoundGroupServiceClient = {}
SoundGroupServiceClient.ServiceName = "SoundGroupServiceClient"

function SoundGroupServiceClient:Init(serviceBag: ServiceBag.ServiceBag)
	assert(not self._serviceBag, "Already initialized")
	self._serviceBag = assert(serviceBag, "No serviceBag")
	self._maid = Maid.new()

	-- External
	self._serviceBag:GetService(require("TieRealmService"))
	self._serviceBag:GetService(require("RoguePropertyService"))

	-- Internal
	self._serviceBag:GetService(require("SoundEffectService"))
end

function SoundGroupServiceClient:Destroy()
	self._maid:DoCleaning()
end

return SoundGroupServiceClient
