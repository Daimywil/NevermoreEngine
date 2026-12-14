--!nonstrict
--[=[
	@class RogueHumanoidService
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local ServiceBag = require("ServiceBag")

local RogueHumanoidService = {}
RogueHumanoidService.ServiceName = "RogueHumanoidService"

function RogueHumanoidService:Init(serviceBag: ServiceBag.ServiceBag)
	assert(not self._serviceBag, "Already initialized")
	self._serviceBag = assert(serviceBag, "No serviceBag")

	-- External
	self._serviceBag:GetService(require("RoguePropertyService"))

	-- Internal
	self._serviceBag:GetService(require("RogueHumanoid"))
end

return RogueHumanoidService
