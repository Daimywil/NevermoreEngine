--!strict
--[=[
	@class RxPartBoundingBoxUtils
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Observable = require("Observable")
local RxInstanceUtils = require("RxInstanceUtils")

local RxPartBoundingBoxUtils = {}

--[=[
	Observes the CFrame of a part

	@param part BasePart
	@return Observable<CFrame>
]=]
function RxPartBoundingBoxUtils.observePartCFrame(part: BasePart): Observable.Observable<CFrame>
	assert(typeof(part) == "Instance" and part:IsA("BasePart"), "Bad part")

	return RxInstanceUtils.observeProperty(part, "CFrame")
end

return RxPartBoundingBoxUtils
