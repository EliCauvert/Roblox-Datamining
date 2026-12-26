-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SupportedTelemetryBackends = require(script:FindFirstAncestor("SetAlias").Parent.SocialLuaAnalytics).Analytics.Enums.SupportedTelemetryBackends

return {
	defaults = {
		links = "",
		throttlingThousandths = game:DefineFastInt("SetAliasAnalyticsThrottlingThousandths", 1000)
	},
	[require(script.Parent.Enums.EventNames).CustomizeNameLoadingStage] = {
		description = "Set Alias View Opened",
		lastUpdated = { 24, 6, 10 },
		backendsList = {
			{
				type = SupportedTelemetryBackends.RobloxTelemetryStat,
				dynamicCustomFields = {
					status = function(p1)
						return p1
					end
				}
			}
		}
	}
}