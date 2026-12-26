-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local HttpService = game:GetService("HttpService")
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local LaunchGameFunction = require(Parent.GameLaunch).LaunchGame
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local Analytics = require(Parent.MomentsCommon).Analytics
local EventNames = Analytics.EventNames
local FireAnalyticsEventFunction = Analytics.fireAnalyticsEvent
local ConstantsModule = require(Moments.Constants)
local ConstantsModule1 = require(Moments.ExperienceDetailsSheet.Constants)
local _ = require(Moments.ExperienceDetailsSheet.Types)
local EmitRecommendationActionModule = require(Moments.Analytics.emitRecommendationAction)
local MomentsFeedTypeModule = require(Moments.Enums.MomentsFeedType)
local UseMomentsSessionFunction = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local GetMomentsPreferencesStoreModule = require(Moments.Stores.GetMomentsPreferencesStore)
local SessionUtilModule = require(Moments.Analytics.sessionUtil)
local GetToastStoreModule = require(Moments.Stores.GetToastStore)
local ListenForTeleportFailureModule = require(script.Parent.listenForTeleportFailure)
local FFlagMomentsPlayEventModule = require(Moments.Flags.FFlagMomentsPlayEvent)
local FFlagMomentsRecommendationFeedTypeModule = require(Moments.Flags.FFlagMomentsRecommendationFeedType)
local FFlagMomentsShowIarcRatingModule = require(Moments.Flags.FFlagMomentsShowIarcRating)
local FFlagGameJoinRatingContextParams = require(Parent.SharedFlags).FFlagGameJoinRatingContextParams
local Data = { joining = ConstantsModule1.LocalizationKeys.joining }

local function getFeedType(RecommendationSource) --[[ Line: 55 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Analytics (copy), MomentsFeedTypeModule (copy)
	return if RecommendationSource == Analytics.RecommendationSource.Following then MomentsFeedTypeModule.Following elseif RecommendationSource == Analytics.RecommendationSource.Trending then MomentsFeedTypeModule.Trending else nil
end

return function()
	-- upvalues: UseLocalizationFunction (copy), Data (copy), UseMomentsSessionFunction (copy), ReactModule (copy), GetMomentsPreferencesStoreModule (copy), FireAnalyticsEventFunction (copy), EventNames (copy), Analytics (copy), FFlagMomentsRecommendationFeedTypeModule (copy), HttpService (copy), EmitRecommendationActionModule (copy), ConstantsModule (copy), MomentsFeedTypeModule (copy), GetToastStoreModule (copy), SessionUtilModule (copy), FFlagMomentsPlayEventModule (copy), Moments (copy), ListenForTeleportFailureModule (copy), LaunchGameFunction (copy), ConstantsModule1 (copy), FFlagMomentsShowIarcRatingModule (copy), FFlagGameJoinRatingContextParams (copy), getFeedType (copy)
	local UseLocalizationResult = UseLocalizationFunction(Data)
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
		-- upvalues: GetMomentsPreferencesStoreModule (upval), UseRefResult (copy), UseMomentsSessionResult (copy), FireAnalyticsEventFunction (upval), EventNames (upval), Analytics (upval), FFlagMomentsRecommendationFeedTypeModule (upval), HttpService (upval), EmitRecommendationActionModule (upval), ConstantsModule (upval), MomentsFeedTypeModule (upval), GetToastStoreModule (upval), UseLocalizationResult (copy), SessionUtilModule (upval), FFlagMomentsPlayEventModule (upval), Moments (upval), ListenForTeleportFailureModule (upval), LaunchGameFunction (upval), ConstantsModule1 (upval), FFlagMomentsShowIarcRatingModule (upval), FFlagGameJoinRatingContextParams (upval), getFeedType (upval)
		local MomentsPreferencesStoreModule = GetMomentsPreferencesStoreModule(false)
		
		if UseRefResult.current ~= nil then
			UseRefResult.current()
			UseRefResult.current = nil
		end
		MomentsPreferencesStoreModule.setTeleporting(true)
		local p3 = p2 or p1.placeId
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
				destinationPlaceId = tostring(p3)
			})
		end
		local Guid = nil
		if FFlagMomentsRecommendationFeedTypeModule or p1.recommendationSource ~= Analytics.RecommendationSource.Following then
			local Data = {
				itemId = FeedItemId,
				tracingId = TracingId,
				momentsSessionId = MomentsSessionId,
				actionType = ConstantsModule.RecommendationActionType.Play,
				destinationPlaceId = p3,
				contentType = p1.contentType
			}
			local FeedType = nil
			
			if FFlagMomentsRecommendationFeedTypeModule then
				local RecommendationSource = p1.recommendationSource
				FeedType = getFeedType(RecommendationSource)
			else
				FeedType = nil
			end
			Data.feedType = FeedType
			Guid = EmitRecommendationActionModule(Data)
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
		LaunchGameFunction(tostring(p3), ConstantsModule1.JoinReferralPage, {
			moments_play_intent_id = Guid,
			universeId = if FFlagMomentsShowIarcRatingModule and FFlagGameJoinRatingContextParams and p1.universeId > 0 then p1.universeId else nil
		}, nil, ConstantsModule1.JoinLaunchSource)
	end, { UseLocalizationResult.joining, UseMomentsSessionResult })
end