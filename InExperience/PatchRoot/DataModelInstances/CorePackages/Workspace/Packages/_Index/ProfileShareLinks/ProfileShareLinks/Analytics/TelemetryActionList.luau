-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("ProfileShareLinks").Parent
local DashModule = require(Parent.Dash)
local SupportedTelemetryBackends = require(Parent.SocialLuaAnalytics).Analytics.Enums.SupportedTelemetryBackends
local Identity = DashModule.identity

return {
	defaults = {
		links = "",
		throttlingThousandths = game:DefineFastInt("ProfileShareLinksAnalyticsThrottlingThousandths", 1000)
	},
	[require(script.Parent.EventNames).ProfileShareLinkActivated] = {
		description = "Profile share link button activated",
		lastUpdated = { 24, 6, 11 },
		backendsList = {
			{
				type = SupportedTelemetryBackends.RobloxTelemetryCounter,
				dynamicCustomFields = { context = Identity, shareType = Identity }
			}
		}
	}
}