--!nonstrict
--[=[
	@class UnragdollAutomaticallyConstants
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Table = require("Table")

return Table.readonly({
	UNRAGDOLL_AUTOMATICALLY_ATTRIBUTE = "UnragdollAutomatically",
	UNRAGDOLL_AUTOMATIC_TIME_ATTRIBUTE = "UnragdollAutomaticTime",
})
