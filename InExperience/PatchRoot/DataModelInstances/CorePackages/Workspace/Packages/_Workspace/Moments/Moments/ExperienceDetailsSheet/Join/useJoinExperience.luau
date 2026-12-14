local HttpService = game:GetService("HttpService")
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local LaunchGameFunction = require(Parent.GameLaunch).LaunchGame
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local Analytics = require(Parent.MomentsCommon).Analytics
local EventNames = Analytics.EventNames
local FireAnalyticsEventFunction = Analytics.fireAnalyticsEvent
local RecommendationSource = Analytics.RecommendationSource
local ConstantsModule = require(Moments.Constants)
local ConstantsModule1 = require(Moments.ExperienceDetailsSheet.Constants)
local _ = require(Moments.ExperienceDetailsSheet.Types)
local EmitRecommendationActionModule = require(Moments.Analytics.emitRecommendationAction)
local RecommendationFeedTypeModule = require(Moments.Analytics.RecommendationFeedType)
local MomentsFeedTypeModule = require(Moments.Enums.MomentsFeedType)
local UseMomentsSessionFunction = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local GetMomentsPreferencesStoreModule = require(Moments.Stores.GetMomentsPreferencesStore)
local SessionUtilModule = require(Moments.Analytics.sessionUtil)
local GetToastStoreModule = require(Moments.Stores.GetToastStore)
local ListenForTeleportFailureModule = require(script.Parent.listenForTeleportFailure)
local FFlagMomentsPlayEventModule = require(Moments.Flags.FFlagMomentsPlayEvent)
local FFlagMomentsRecommendationFeedTypeModule = require(Moments.Flags.FFlagMomentsRecommendationFeedType)
local FFlagMomentsSurfaceEngagementTelemetryModule = require(Moments.Flags.FFlagMomentsSurfaceEngagementTelemetry)
local FFlagMomentsShowIarcRatingModule = require(Moments.Flags.FFlagMomentsShowIarcRating)
local FFlagGameJoinRatingContextParams = require(Parent.SharedFlags).FFlagGameJoinRatingContextParams
local config = { joining = ConstantsModule1.LocalizationKeys.joining }

local function _(Following)
	-- upvalues: RecommendationSource (copy), MomentsFeedTypeModule (copy)
	return if Following == RecommendationSource.Following then MomentsFeedTypeModule.Following elseif Following == RecommendationSource.Trending then MomentsFeedTypeModule.Trending else nil
end

return function()
	-- upvalues: UseLocalizationFunction (copy), config (copy), UseMomentsSessionFunction (copy), ReactModule (copy), GetMomentsPreferencesStoreModule (copy), FireAnalyticsEventFunction (copy), EventNames (copy), Analytics (copy), FFlagMomentsRecommendationFeedTypeModule (copy), RecommendationSource (copy), HttpService (copy), MomentsFeedTypeModule (copy), FFlagMomentsSurfaceEngagementTelemetryModule (copy), RecommendationFeedTypeModule (copy), EmitRecommendationActionModule (copy), ConstantsModule (copy), GetToastStoreModule (copy), SessionUtilModule (copy), FFlagMomentsPlayEventModule (copy), Moments (copy), ListenForTeleportFailureModule (copy), LaunchGameFunction (copy), ConstantsModule1 (copy), FFlagMomentsShowIarcRatingModule (copy), FFlagGameJoinRatingContextParams (copy)
	local UseLocalizationResult = UseLocalizationFunction(config)
	local UseMomentsSessionResult = UseMomentsSessionFunction()
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		return function()
			-- upvalues: UseRefResult (upval)
			if UseRefResult.current ~= nil then
				UseRefResult.current()
				UseRefResult.current = nil
			end
		end
	end, {})
	
	return ReactModule.useCallback(function(p1, p2, ViewId)
		-- upvalues: GetMomentsPreferencesStoreModule (upval), UseRefResult (copy), UseMomentsSessionResult (copy), FireAnalyticsEventFunction (upval), EventNames (upval), Analytics (upval), FFlagMomentsRecommendationFeedTypeModule (upval), RecommendationSource (upval), HttpService (upval), MomentsFeedTypeModule (upval), FFlagMomentsSurfaceEngagementTelemetryModule (upval), RecommendationFeedTypeModule (upval), EmitRecommendationActionModule (upval), ConstantsModule (upval), GetToastStoreModule (upval), UseLocalizationResult (copy), SessionUtilModule (upval), FFlagMomentsPlayEventModule (upval), Moments (upval), ListenForTeleportFailureModule (upval), LaunchGameFunction (upval), ConstantsModule1 (upval), FFlagMomentsShowIarcRatingModule (upval), FFlagGameJoinRatingContextParams (upval)
		local MomentsPreferencesStoreModule = GetMomentsPreferencesStoreModule(false)
		
		if UseRefResult.current ~= nil then
			UseRefResult.current()
			UseRefResult.current = nil
		end
		MomentsPreferencesStoreModule.setTeleporting(true)
		local P2 = p2 or p1.placeId
		local MomentsSessionId = UseMomentsSessionResult.getMomentsSessionId(false)
		local FeedItemId = p1.feedItemId or ""
		local TracingId = p1.tracingId or ""
		
		if p1.feedItemId == nil or p1.feedItemId == "" then
			Analytics.reportMomentSkip("feed_action", if p1.feedItemId == nil then "nil" else "empty", { action = "join" })
		else
			FireAnalyticsEventFunction(EventNames.FeedExperienceJoinAttempted, {
				feedItemId = p1.feedItemId,
				feedSessionId = TracingId,
				placeId = tostring(p1.placeId),
				universeId = tostring(p1.universeId),
				destinationPlaceId = tostring(P2)
			})
		end
		local Guid = nil
		if FFlagMomentsRecommendationFeedTypeModule or p1.recommendationSource ~= RecommendationSource.Following then
			local Following = nil
			if FFlagMomentsRecommendationFeedTypeModule then
				local RecommendationSource1 = p1.recommendationSource
				Following = if RecommendationSource1 == RecommendationSource.Following then MomentsFeedTypeModule.Following elseif RecommendationSource1 == RecommendationSource.Trending then MomentsFeedTypeModule.Trending else nil
			else
				Following = nil
			end
			if FFlagMomentsSurfaceEngagementTelemetryModule then
				Following = RecommendationFeedTypeModule.fromSurfaceSource(p1.recommendationSource) or Following
			end
			Guid = EmitRecommendationActionModule({
				itemId = FeedItemId,
				tracingId = TracingId,
				momentsSessionId = MomentsSessionId,
				actionType = ConstantsModule.RecommendationActionType.Play,
				destinationPlaceId = P2,
				contentType = p1.contentType,
				feedType = Following
			})
		else
			Guid = HttpService:GenerateGUID(false)
		end
		GetToastStoreModule(false).triggerToast({ text = "", title = UseLocalizationResult.joining })
		
		if Guid then
			SessionUtilModule.setPlayIntent(Guid)
		end
		if FFlagMomentsPlayEventModule and Guid ~= nil and p1.feedItemId ~= nil and p1.feedItemId ~= "" then
			FireAnalyticsEventFunction(EventNames.MomentsPlayEvent, require(Moments.Analytics.makeMomentsPlayFields)({
				feedItemId = p1.feedItemId,
				momentsPlayIntentId = Guid,
				viewId = ViewId,
				clientEventTimestampMs = DateTime.now().UnixTimestampMillis
			}))
		end
		UseRefResult.current = ListenForTeleportFailureModule(function()
			-- upvalues: UseRefResult (upval), MomentsPreferencesStoreModule (copy)
			UseRefResult.current = nil
			MomentsPreferencesStoreModule.setTeleporting(false)
		end)
		LaunchGameFunction(tostring(P2), ConstantsModule1.JoinReferralPage, {
			moments_play_intent_id = Guid,
			universeId = if FFlagMomentsShowIarcRatingModule and FFlagGameJoinRatingContextParams and p1.universeId > 0 then p1.universeId else nil
		}, nil, ConstantsModule1.JoinLaunchSource)
	end, { UseLocalizationResult.joining, UseMomentsSessionResult })
end