--!nonstrict
--[=[
	Like a template provider, but it also reparents and retrieves tagged objects

	@class TaggedTemplateProvider
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local RxCollectionServiceUtils = require("RxCollectionServiceUtils")
local TemplateProvider = require("TemplateProvider")

local TaggedTemplateProvider = {}

function TaggedTemplateProvider.new(providerName: string, tagName: string): TemplateProvider.TemplateProvider
	assert(type(providerName) == "string", "bad providerName")
	assert(type(tagName) == "string", "Bad tagName")

	return TemplateProvider.new(providerName, RxCollectionServiceUtils.observeTaggedBrio(tagName))
end

return TaggedTemplateProvider
