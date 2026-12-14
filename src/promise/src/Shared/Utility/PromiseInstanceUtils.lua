--!strict
--[=[
	@class PromiseInstanceUtils
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Maid = require("Maid")
local Promise = require("Promise")

local PromiseInstanceUtils = {}

--[=[
	Promise that resolves when an instance is removed

	@param instance Instance
	@return Promise
]=]
function PromiseInstanceUtils.promiseRemoved(instance: Instance): Promise.Promise<()>
	assert(instance:IsDescendantOf(game))

	local maid = Maid.new()
	local promise = Promise.new()

	maid:GiveTask(instance.AncestryChanged:Connect(function(_, parent)
		if not parent then
			promise:Resolve()
		end
	end))

	promise:Finally(function()
		maid:DoCleaning()
	end)

	return promise
end

return PromiseInstanceUtils
