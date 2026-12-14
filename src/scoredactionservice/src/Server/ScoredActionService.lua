--!strict
--[=[
	@class ScoredActionService
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local ServiceBag = require("ServiceBag")

local ScoredActionService = {}
ScoredActionService.ServiceName = "ScoredActionService"

function ScoredActionService:Init(serviceBag: ServiceBag.ServiceBag)
	assert(not self._serviceBag, "Already initialized")
	self._serviceBag = assert(serviceBag, "No serviceBag")

	-- External
	self._serviceBag:GetService(require("InputKeyMapService"))
end

return ScoredActionService
