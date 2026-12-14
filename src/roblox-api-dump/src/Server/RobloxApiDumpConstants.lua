--!strict
--[=[
	@class RobloxApiDumpConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	ROOT_CLASS_NAME = "<<<ROOT>>>",
})
