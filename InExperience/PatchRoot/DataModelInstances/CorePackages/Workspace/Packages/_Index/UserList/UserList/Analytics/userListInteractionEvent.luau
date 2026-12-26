-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local UserList = script:FindFirstAncestor("UserList")
local SocialLuaAnalyticsModule = require(UserList.Parent.SocialLuaAnalytics)
local _ = require(UserList.Common.Types)

return SocialLuaAnalyticsModule.Telemetry.new({
	name = "UserListInteraction",
	description = "A user interacted with a user-list row",
	lastUpdated = { 2026, 9, 14 },
	backendsList = {
		{
			type = SocialLuaAnalyticsModule.Analytics.Enums.SupportedTelemetryBackends.EventIngest,
			standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo },
			format = function(p1, _)
				return p1
			end
		}
	}
})