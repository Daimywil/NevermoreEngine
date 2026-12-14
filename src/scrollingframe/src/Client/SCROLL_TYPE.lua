--!strict
--[=[
	ScrollType enum, determines scrolling behavior
	@class ScrollType
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	Vertical = { Direction = "y" },
	Horizontal = { Direction = "x" },
})
