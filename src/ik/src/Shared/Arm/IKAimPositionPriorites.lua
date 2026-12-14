--!strict
--[=[
	@class IKAimPositionPriorites
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	DEFAULT = 0,
	LOW = 1000,
	MEDIUM = 3000,
	HIGH = 4000,
})
