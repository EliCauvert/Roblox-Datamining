local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local InExperienceDetailsPromptContainerModule = require(Parent.InExperienceDetailsPrompt.InExperienceDetailsPromptContainer)
local GetExperienceDetailsSheetStoreModule = require(script.Parent.getExperienceDetailsSheetStore)
local UseHideTabBarWhileOpenModule = require(script.Parent.useHideTabBarWhileOpen)
local UseJoinExperienceModule = require(Moments.ExperienceDetailsSheet.Join.useJoinExperience)
local FFlagMomentsFixRecommendationImpressionLifecycle = SharedFlagsModule.FFlagMomentsFixRecommendationImpressionLifecycle
local FFlagMomentsTabsBehindModalScrim = SharedFlagsModule.FFlagMomentsTabsBehindModalScrim
local FFlagMomentsNavigationEvent = SharedFlagsModule.FFlagMomentsNavigationEvent
local FFlagMomentsPlayEvent = SharedFlagsModule.FFlagMomentsPlayEvent
local NavigationDestinationTypeModule = require(Moments.Enums.NavigationDestinationType)
local Analytics = MomentsCommonModule.Analytics
local EventNames = Analytics.EventNames
local FireAnalyticsEventFunction = Analytics.fireAnalyticsEvent

return ReactModule.memo(function()
	-- upvalues: GetExperienceDetailsSheetStoreModule (copy), UseSignalStateFunction (copy), UseJoinExperienceModule (copy), FFlagMomentsTabsBehindModalScrim (copy), UseHideTabBarWhileOpenModule (copy), ReactModule (copy), FireAnalyticsEventFunction (copy), EventNames (copy), Analytics (copy), FFlagMomentsFixRecommendationImpressionLifecycle (copy), FFlagMomentsNavigationEvent (copy), NavigationDestinationTypeModule (copy), FFlagMomentsPlayEvent (copy), InExperienceDetailsPromptContainerModule (copy)
	local ExperienceDetailsSheetStoreModule = GetExperienceDetailsSheetStoreModule(false)
	local UseSignalStateResult = UseSignalStateFunction(ExperienceDetailsSheetStoreModule.getIsOpen)
	local UseSignalStateResult1 = UseSignalStateFunction(ExperienceDetailsSheetStoreModule.getContext)
	local UseJoinExperienceModuleResult = UseJoinExperienceModule()
	
	if not FFlagMomentsTabsBehindModalScrim then
		UseHideTabBarWhileOpenModule(UseSignalStateResult)
	end
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), UseSignalStateResult1 (copy), FireAnalyticsEventFunction (upval), EventNames (upval), Analytics (upval)
		if UseSignalStateResult and UseSignalStateResult1 then
			if UseSignalStateResult1.feedItemId ~= nil and UseSignalStateResult1.feedItemId ~= "" then
				FireAnalyticsEventFunction(EventNames.ExperienceDetailsOpened, {
					feedItemId = UseSignalStateResult1.feedItemId,
					feedSessionId = UseSignalStateResult1.tracingId or "",
					placeId = tostring(UseSignalStateResult1.placeId),
					universeId = tostring(UseSignalStateResult1.universeId)
				})
				
				return
			end
			Analytics.reportMomentSkip("feed_action", if UseSignalStateResult1.feedItemId == nil then "nil" else "empty", { action = "edp" })
		end
	end, { UseSignalStateResult, UseSignalStateResult1 })
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseSignalStateResult1 (copy), FFlagMomentsFixRecommendationImpressionLifecycle (upval), FFlagMomentsNavigationEvent (upval), NavigationDestinationTypeModule (upval), UseJoinExperienceModuleResult (copy), FFlagMomentsPlayEvent (upval), ExperienceDetailsSheetStoreModule (copy)
		if UseSignalStateResult1 then
			local OnBeforeJoinResult = if FFlagMomentsFixRecommendationImpressionLifecycle and UseSignalStateResult1.onBeforeJoin ~= nil then UseSignalStateResult1.onBeforeJoin(if FFlagMomentsNavigationEvent then NavigationDestinationTypeModule.ExperienceJoin else nil) else nil
			UseJoinExperienceModuleResult(UseSignalStateResult1, p1, if FFlagMomentsPlayEvent then OnBeforeJoinResult else nil)
		end
		ExperienceDetailsSheetStoreModule.close()
	end, {
		UseJoinExperienceModuleResult,
		UseSignalStateResult1,
		ExperienceDetailsSheetStoreModule.close
	})
	
	return if UseSignalStateResult and UseSignalStateResult1 ~= nil then ReactModule.createElement(InExperienceDetailsPromptContainerModule, {
		universeId = tostring(UseSignalStateResult1.universeId),
		onClose = ExperienceDetailsSheetStoreModule.close,
		onJoin = UseResult
	}) else nil
end)