--!nonstrict
--[=[
	Holds binders
	@class HumanoidSpeedBindersClient
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local BinderProvider = require("BinderProvider")
local ServiceBag = require("ServiceBag")

return BinderProvider.new(script.Name, function(self, serviceBag: ServiceBag.ServiceBag)
	serviceBag:GetService(require("RogueHumanoidServiceClient"))

	--[=[
	@prop HumanoidSpeed Binder<HumanoidSpeedClient>
	@within HumanoidSpeedBindersClient
]=]
	self:Add(serviceBag:GetService(require("HumanoidSpeedClient")))
end)
