--!nonstrict
--[=[
	Server-side snackbar service. See [SnackbarServiceClient] for more details.

	@server
	@class SnackbarService
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local ServiceBag = require("ServiceBag")

local SnackbarService = {}
SnackbarService.ServiceName = "SnackbarService"

function SnackbarService:Init(serviceBag: ServiceBag.ServiceBag)
	assert(not self._serviceBag, "Already initialized")
	self._serviceBag = assert(serviceBag, "No serviceBag")
end

return SnackbarService
