-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local ReactModule = require(AppChat.Parent.React)

return require(AppChat.Telemetry.createReactTelemetryLayer)(ReactModule.createContext(function()
	return {}
end), {
	context = "platformChat",
	locale = "unknown",
	entryPoint = "unknown",
	userId = "unknown",
	placement = require(AppChat.Contexts.ChatPlacementContext).Enum.Unknown
})