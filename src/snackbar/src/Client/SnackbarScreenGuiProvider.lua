--!nonstrict
--[=[
	@class SnackbarScreenGuiProvider
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local GenericScreenGuiProvider = require("GenericScreenGuiProvider")

return GenericScreenGuiProvider.new({
	SNACKBAR = 0,
})
