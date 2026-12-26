-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("AppChatNetworking").Parent
local LoggingProtocolModule = require(Parent.LoggingProtocol)

return require(Parent.SocialLuaAnalytics).Telemetry.createEmitter({
	telemetryImpl = LoggingProtocolModule.default,
	defaultTelemetryConfig = {
		links = "",
		throttlingThousandths = game:DefineFastInt("AppChatNetworkingTelemetryThrottlingThousandths", 800)
	},
	getSharedInfo = function()
		return {}
	end
})