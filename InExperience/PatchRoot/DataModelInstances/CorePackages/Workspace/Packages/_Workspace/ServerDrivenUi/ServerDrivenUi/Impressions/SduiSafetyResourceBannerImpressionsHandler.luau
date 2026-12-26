-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local DiscoveryAnalyticsModule = require(Parent.DiscoveryAnalytics)
local SafetyResourceBannerAction = DiscoveryAnalyticsModule.Constants.SafetyResourceBannerAction
local SendSafetyResourceBannerEventFunction = DiscoveryAnalyticsModule.Events.sendSafetyResourceBannerEvent
local _ = require(Parent.SduiCoreSystem)

return function(_, List, p1, _, _)
	-- upvalues: SendSafetyResourceBannerEventFunction (copy), SafetyResourceBannerAction (copy)
	for _, Value in List do
		local v1 = p1 and p1[Value] or {}
		SendSafetyResourceBannerEventFunction({
			action = SafetyResourceBannerAction.Impression,
			moderationCategory = v1.moderationCategory,
			url = v1.url,
			surface = v1.surface,
			textFilterRequestId = v1.textFilterRequestId
		})
	end
end