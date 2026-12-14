--!strict
--[=[
	@class DataStoreSnapshotUtils
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Symbol = require("Symbol")

local DataStoreSnapshotUtils = {}

function DataStoreSnapshotUtils.isEmptySnapshot(snapshot: any): boolean
	return not Symbol.isSymbol(snapshot) and type(snapshot) == "table" and next(snapshot) == nil
end

return DataStoreSnapshotUtils
