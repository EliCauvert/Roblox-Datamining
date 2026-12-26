-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MomentsCommonModule = require(script:FindFirstAncestor("Moments").Parent.MomentsCommon)
local FirePostInsightsCoachmarkEventModule = require(script.Parent.firePostInsightsCoachmarkEvent)
local PostInsightsCoachmarkImpressionCacheModule = require(script.Parent.postInsightsCoachmarkImpressionCache)
local EventNames = MomentsCommonModule.Analytics.EventNames

return function()
	-- upvalues: PostInsightsCoachmarkImpressionCacheModule (copy), FirePostInsightsCoachmarkEventModule (copy), EventNames (copy)
	local Value: number = PostInsightsCoachmarkImpressionCacheModule.getValue()
	
	if Value < 0 then return end
	PostInsightsCoachmarkImpressionCacheModule.dismissValue()
	
	if Value > 0 then
		FirePostInsightsCoachmarkEventModule(EventNames.FTUXTooltipDismissed)
	end
end