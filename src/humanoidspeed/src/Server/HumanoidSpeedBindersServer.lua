--!nonstrict
--[=[
	Holds binders
	@class HumanoidSpeedBindersServer
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local BinderProvider = require("BinderProvider")
local ServiceBag = require("ServiceBag")

return BinderProvider.new(script.Name, function(self, serviceBag: ServiceBag.ServiceBag)
	serviceBag:GetService(require("RogueHumanoidService"))

	--[=[
	@prop HumanoidSpeed Binder<HumanoidSpeed>
	@within HumanoidSpeedBindersServer
]=]
	self:Add(serviceBag:GetService(require("HumanoidSpeed")))
end)
