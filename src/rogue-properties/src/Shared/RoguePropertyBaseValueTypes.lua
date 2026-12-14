--!strict
--[=[
	@class RoguePropertyBaseValueTypes
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local SimpleEnum = require("SimpleEnum")

return SimpleEnum.new({
	INSTANCE = "instance" :: "instance",
	ANY = "any" :: "any",
})
