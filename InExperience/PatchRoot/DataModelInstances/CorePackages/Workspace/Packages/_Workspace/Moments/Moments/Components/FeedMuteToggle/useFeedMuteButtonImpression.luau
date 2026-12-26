-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local FFlagMomentsFixOverlayRemountImpressionsModule = require(Moments.Flags.FFlagMomentsFixOverlayRemountImpressions)
local MomentImpressionMemoryModule = require(Moments.Components.Feed.Items.Moment.MomentImpressionMemory)
local _ = require(script.Parent.getFeedMuteVariant)
local UseIsSettledActiveMomentModule = require(script.Parent.useIsSettledActiveMoment)
local EventNames = MomentsCommonModule.Analytics.EventNames
local FireAnalyticsEventFunction = MomentsCommonModule.Analytics.fireAnalyticsEvent

return function(Placement, MomentId, p1)
	-- upvalues: UseIsSettledActiveMomentModule (copy), FFlagMomentsFixOverlayRemountImpressionsModule (copy), MomentImpressionMemoryModule (copy), ReactModule (copy), FireAnalyticsEventFunction (copy), EventNames (copy)
	local UseIsSettledActiveMomentModuleResult = UseIsSettledActiveMomentModule()
	local UseImpressionRefResult = if FFlagMomentsFixOverlayRemountImpressionsModule and p1 ~= nil then MomentImpressionMemoryModule.useImpressionRef(p1) else ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseImpressionRefResult (copy), UseIsSettledActiveMomentModuleResult (copy), FireAnalyticsEventFunction (upval), EventNames (upval), Placement (copy), MomentId (copy)
		local Current = UseImpressionRefResult.current
		UseImpressionRefResult.current = UseIsSettledActiveMomentModuleResult
		
		if UseIsSettledActiveMomentModuleResult and not Current then
			FireAnalyticsEventFunction(EventNames.FeedMuteButtonImpression, { placement = Placement, momentId = MomentId })
		end
	end, {
		UseIsSettledActiveMomentModuleResult,
		Placement,
		MomentId
	})
end