-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("UserList").Parent
local LoggingProtocolModule = require(Parent.LoggingProtocol)

return require(Parent.SocialLuaAnalytics).Telemetry.createEmitter({
	telemetryImpl = LoggingProtocolModule.default,
	defaultTelemetryConfig = {
		links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/user_list_interactions.proto",
		throttlingThousandths = game:DefineFastInt("UserListAnalyticsThrottlingThousandths", 10000)
	},
	getSharedInfo = function()
		return {}
	end
})