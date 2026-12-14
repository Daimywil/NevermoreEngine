--!strict
--[=[
	Utility function to promise a bound class on an object
	@class promiseBoundClass
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local Binder = require("Binder")
local CancelToken = require("CancelToken")
local Promise = require("Promise")

--[=[
	Returns a promise that resolves when the class is bound to the instance.
	@param binder Binder<T>
	@param inst Instance
	@param cancelToken CancelToken
	@return Promise<T>
	@function promiseBoundClass
	@within promiseBoundClass
]=]
return function<T>(binder: Binder.Binder<T>, inst: Instance, cancelToken: CancelToken.CancelToken?): Promise.Promise<T>
	return binder:Promise(inst, cancelToken)
end
