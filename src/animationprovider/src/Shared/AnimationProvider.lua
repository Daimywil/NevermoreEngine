--!nonstrict
--[=[
	Provides animations for anything tagged with "AnimationContainer" and from a folder named "Animations"
	in ReplicatedStorage. See [TemplateProvider].

	@class AnimationProvider
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local TaggedTemplateProvider = require("TaggedTemplateProvider")

return TaggedTemplateProvider.new(script.Name, "AnimationContainer")
