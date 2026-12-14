--!nonstrict
--[=[
	Retrieves CmdrTemplateProviderServer
	@class CmdrTemplateProviderServer
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local TemplateProvider = require("TemplateProvider")

return TemplateProvider.new(script.Name, script)
