--!nonstrict
--[=[
	@class InputKeyMapService
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local ServiceBag = require("ServiceBag")

local InputKeyMapService = {}
InputKeyMapService.ServiceName = "InputKeyMapService"

function InputKeyMapService:Init(serviceBag: ServiceBag.ServiceBag)
	assert(not self._serviceBag, "Already initialized")
	self._serviceBag = assert(serviceBag, "No serviceBag")

	-- Internal
	self._serviceBag:GetService(require("InputKeyMapRegistryServiceShared"))
	self._serviceBag:GetService(require("InputKeyMapTranslator"))
end

return InputKeyMapService
