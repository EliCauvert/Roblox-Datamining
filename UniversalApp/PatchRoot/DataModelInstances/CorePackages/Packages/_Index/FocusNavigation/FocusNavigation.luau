-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.EventPropagation)
local EngineInterfaceModule = require(script.EngineInterface)
local _ = require(script.types)

return {
	isValidFocusTarget = require(script.isValidFocusTarget),
	FocusNavigationService = require(script.FocusNavigationService),
	EngineInterface = {
		CoreGui = EngineInterfaceModule.CoreGui,
		PlayerGui = EngineInterfaceModule.PlayerGui
	}
}