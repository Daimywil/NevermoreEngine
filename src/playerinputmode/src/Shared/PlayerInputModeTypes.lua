--!strict
--[=[
	@class PlayerInputModeTypes
]=]

local require = shared.loader or require((script :: any):FindFirstAncestor("node_modules")["@daimywil"].loader)

local SimpleEnum = require("SimpleEnum")

return SimpleEnum.new({
	GAMEPAD = "gamepad" :: "gamepad",
	TOUCH = "touch" :: "touch",
	KEYBOARD = "keyboard" :: "keyboard",
})
