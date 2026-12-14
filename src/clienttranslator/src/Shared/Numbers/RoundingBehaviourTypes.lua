--!strict
--[=[
	@class RoundingBehaviourTypes
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local SimpleEnum = require("SimpleEnum")

export type RoundingBehaviourType = "roundToClosest" | "truncate" | "None"

return SimpleEnum.new({
	ROUND_TO_CLOSEST = "roundToClosest" :: "roundToClosest",
	TRUNCATE = "truncate" :: "truncate",
	NONE = "none" :: "none",
})
