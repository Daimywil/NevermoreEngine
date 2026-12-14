--!strict
--[=[
	@class HideService
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local ServiceBag = require("ServiceBag")

local HideService = {}
HideService.ServiceName = "HideService"

function HideService:Init(serviceBag: ServiceBag.ServiceBag)
	assert(not self._serviceBag, "Already initialized")
	self._serviceBag = assert(serviceBag, "No serviceBag")

	-- Binders
	self._serviceBag:GetService(require("Hide"))
	self._serviceBag:GetService(require("DynamicHide"))
end

return HideService
