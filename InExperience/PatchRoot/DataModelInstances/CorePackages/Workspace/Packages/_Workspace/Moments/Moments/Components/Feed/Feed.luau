-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 28.4ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local LocalizationModule = require(Parent.Localization)
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Analytics = MomentsCommonModule.Analytics
local EventNames = Analytics.EventNames
local FireAnalyticsEventFunction = Analytics.fireAnalyticsEvent
local MomentsSurfaceLoadManager = MomentsCommonModule.Performance.MomentsSurfaceLoadManager
local FFlagMomentsPostInsightsIxpEnabledModule = require(Moments.Flags.FFlagMomentsPostInsightsIxpEnabled)
local FFlagMomentsRemoveDeletedFromProfile = SharedFlagsModule.FFlagMomentsRemoveDeletedFromProfile
local FFlagMomentsOptimisticProfilePending = SharedFlagsModule.FFlagMomentsOptimisticProfilePending
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlagsModule.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsCreatorFollowPreferenceModule = require(Moments.Flags.FFlagMomentsCreatorFollowPreference)
local FFlagMomentsCommentLevelEventsModule = require(Moments.Flags.FFlagMomentsCommentLevelEvents)
local FFlagMomentsDeferAvatarPostsHydration = SharedFlagsModule.FFlagMomentsDeferAvatarPostsHydration
local FFlagMomentsFeedMediaLoadAttemptedEvent = MomentsCommonModule.Flags.FFlagMomentsFeedMediaLoadAttemptedEvent
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsCommentDeepLinks = SharedFlagsModule.FFlagMomentsCommentDeepLinks
local GetCommentsSheetStoreModule = if FFlagMomentsComments then require(Moments.Components.Comments.Sheet.getCommentsSheetStore) else nil
local FFlagMomentsCreatorAnalyticsModule = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local GetPostInsightsPageStoreModule = if FFlagMomentsCreatorAnalyticsModule then require(Moments.Components.PostInsights.getPostInsightsPageStore) else nil
local VerticalPagerModule = require(Moments.Components.VerticalPager)
local _ = require(script.Parent.FeedTypes)
local FeedStateViewModule = require(script.Parent.FeedStateView)
local CreateFeedStoreModule = require(script.Parent.createFeedStore)
local FeedItemRegistryModule = require(script.Parent.feedItemRegistry)
local GetFeedScrollLimitModule = require(script.Parent.getFeedScrollLimit)
local UseFeedTelemetryModule = require(script.Parent.useFeedTelemetry)
local FeedNavigationBarModule = require(script.Parent.FeedNavigationBar)
local ImmersiveChromeControllerModule = require(script.Parent.ImmersiveChromeController)
local FFlagMomentsContextualMenuFocusNavigationModule = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)
local FFlagMomentsHideNavBarOnScrollModule = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local DeletionConfirmationDialogModule = require(script.Parent.DeletionConfirmationDialog)
local GetImmersiveChromeStoreModule = require(Moments.Stores.GetImmersiveChromeStore)
local FFlagMomentsCommentsCloseOnFeedJumpModule = require(Moments.Flags.FFlagMomentsCommentsCloseOnFeedJump)
local FFlagMomentsFixTappedMomentIndexModule = require(Moments.Flags.FFlagMomentsFixTappedMomentIndex)
local GetMomentsCapabilitiesFunction = MomentsCommonModule.Stores.GetMomentsCapabilities
local UseMomentsSessionFunction = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local FFlagMomentsSearchInterfaceModule = require(Moments.Flags.FFlagMomentsSearchInterface)
local GetToastStoreModule = require(Moments.Stores.GetToastStore)
local GetDeletedMomentsStoreModule = require(Moments.Stores.GetDeletedMomentsStore)
local GetExperienceDetailsSheetStoreModule = require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore)
local FFlagMomentsParentTimeLimit = MomentsCommonModule.Flags.FFlagMomentsParentTimeLimit
local DeleteMomentModule = require(Moments.Moderation.deleteMoment)
local LogMomentViewBeganModule = require(Moments.Analytics.logMomentViewBegan)
local FFlagMomentsImpressionPrimaryEntityModule = require(Moments.Flags.FFlagMomentsImpressionPrimaryEntity)
local UseMomentsHostFunction = require(Moments.MomentsHostContext).useMomentsHost
local FFlagMomentsNavigationEventModule = require(Moments.Flags.FFlagMomentsNavigationEvent)
local FFlagMomentsEndDwellWhenAppHiddenModule = require(Moments.Flags.FFlagMomentsEndDwellWhenAppHidden)
local FFlagMomentsNotInterestedModule = require(Moments.Flags.FFlagMomentsNotInterested)
local LogFeedEndStateReachedModule = require(Moments.Analytics.logFeedEndStateReached)
local MakeFeedActionFieldsModule = require(Moments.Analytics.makeFeedActionFields)
local MomentMediaCoordinatorProviderModule = require(script.Parent.Media.MomentMediaCoordinatorProvider)
local SurfaceReadyTrackerModule = require(script.Parent.SurfaceReadyTracker)
local SwipeLatencyTrackerModule = require(script.Parent.SwipeLatencyTracker)
local VerticalPager = VerticalPagerModule.VerticalPager
local FeedContext = require(script.Parent.FeedContext).FeedContext
local NoopTelemetry = require(script.Parent.feedTelemetry).createNoopTelemetry()
local Config = { deletedToast = "Feature.Moments.Label.PostDeleted" }

local function renderFeedItem(p1, p2)
	-- upvalues: FeedItemRegistryModule (copy)
	local FeedItemRegistryModuleEntry = FeedItemRegistryModule[p1.kind]
	
	return if FeedItemRegistryModuleEntry == nil then nil else FeedItemRegistryModuleEntry.render(p1, p2)
end

local function feedItemKey(p1, p2)
	-- upvalues: FeedItemRegistryModule (copy)
	local FeedItemRegistryModuleEntry = FeedItemRegistryModule[p1.kind]
	local Key = if FeedItemRegistryModuleEntry == nil then nil else FeedItemRegistryModuleEntry.getKey(p1)
	
	return if Key == nil or Key == "" then tostring(p2) else Key
end

local function feedItemDedupeKey(p1)
	-- upvalues: FeedItemRegistryModule (copy)
	local FeedItemRegistryModuleEntry = FeedItemRegistryModule[p1.kind]
	
	return if FeedItemRegistryModuleEntry == nil then nil else FeedItemRegistryModuleEntry.getKey(p1)
end

local function feedItemAttribution(Item, p1)
	-- upvalues: FFlagMomentsDeferAvatarPostsHydration (copy), FeedItemRegistryModule (copy)
	if FFlagMomentsDeferAvatarPostsHydration and Item.kind == "avatarMoment" and Item.deferred ~= nil then
		local LoadResult = Item.deferred.getLoadResult(p1)
		
		if LoadResult == nil or LoadResult.item == nil then
			return nil
		end
	end
	local FeedItemRegistryModuleEntry = FeedItemRegistryModule[Item.kind]
	
	return if FeedItemRegistryModuleEntry == nil then nil else FeedItemRegistryModuleEntry.getAttribution(Item)
end

local function withLimitReachedHidden(IsLimitReached, Pager)
	-- upvalues: FFlagMomentsParentTimeLimit (copy), ReactModule (copy)
	if FFlagMomentsParentTimeLimit then
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			ZIndex = 1,
			Size = UDim2.fromScale(1, 1),
			Visible = not IsLimitReached
		}, { Pager = Pager })
	else
		return Pager
	end
end

local function stringOrNil(PlaceId) --[[ Line: 169 | Recovered 2 calls inlined by the compiler ]]
	return if PlaceId == nil then nil else tostring(PlaceId)
end

local function makeMediaLoadEventFields(MediaLoadEventFields, Source)
	-- upvalues: stringOrNil (copy)
	local RecommendationMetadata = MediaLoadEventFields.recommendationMetadata
	local FeedItemId = if RecommendationMetadata == nil then nil else RecommendationMetadata.feedItemId
	local TracingId = if RecommendationMetadata == nil then nil else RecommendationMetadata.tracingId
	local PlaceId = MediaLoadEventFields.metadata.placeId
	local StringOrNilResult = stringOrNil(PlaceId)
	local UniverseId = MediaLoadEventFields.metadata.universeId
	
	return {
		momentId = MediaLoadEventFields.momentId,
		assetId = tostring(MediaLoadEventFields.assetId),
		captureType = MediaLoadEventFields.metadata.captureType.Name,
		creatorId = tostring(MediaLoadEventFields.creatorId),
		itemId = FeedItemId,
		tracingId = TracingId,
		recommendationSource = Source.recommendationSource or "",
		feedSourceId = Source.id or "",
		placeId = StringOrNilResult,
		universeId = stringOrNil(UniverseId)
	}
end

local MomentsFeed = nil

local function getLogger() --[[ Line: 190 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: MomentsFeed (ref), Parent (copy)
	if MomentsFeed == nil then
		MomentsFeed = require(Parent.Loggers).Logger:new("Moments.Feed")
	end
	return MomentsFeed
end

local function useNotInterestedSheetActivity(p1)
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	
	return p1 and not UseStateResult, UseStateResult2
end

return function(Frame: Frame)
	-- upvalues: NoopTelemetry (copy), FFlagMomentsComments (copy), GetCommentsSheetStoreModule (copy), SignalsReactModule (copy), FFlagMomentsNotInterestedModule (copy), ReactModule (copy), FFlagMomentsCreatorAnalyticsModule (copy), GetPostInsightsPageStoreModule (copy), GetImmersiveChromeStoreModule (copy), UseLocalizationFunction (copy), Config (copy), UseMomentsSessionFunction (copy), GetToastStoreModule (copy), GetFeedScrollLimitModule (copy), GetMomentsCapabilitiesFunction (copy), CreateFeedStoreModule (copy), feedItemDedupeKey (copy), FFlagMomentsParentTimeLimit (copy), Moments (copy), GetExperienceDetailsSheetStoreModule (copy), FFlagMomentsCommentsCloseOnFeedJumpModule (copy), FFlagMomentsRenderAvatarPostsInFeed (copy), SignalsModule (copy), FFlagMomentsNavigationEventModule (copy), UseMomentsHostFunction (copy), FFlagMomentsPostInsightsIxpEnabledModule (copy), FFlagMomentsDeferAvatarPostsHydration (copy), LogMomentViewBeganModule (copy), FFlagMomentsImpressionPrimaryEntityModule (copy), FireAnalyticsEventFunction (copy), EventNames (copy), LogFeedEndStateReachedModule (copy), UseFeedTelemetryModule (copy), feedItemAttribution (copy), FFlagMomentsEndDwellWhenAppHiddenModule (copy), Parent (copy), FFlagMomentsOptimisticProfilePending (copy), FFlagMomentsFixTappedMomentIndexModule (copy), MomentsSurfaceLoadManager (copy), DeleteMomentModule (copy), MomentsFeed (ref), FFlagMomentsRemoveDeletedFromProfile (copy), GetDeletedMomentsStoreModule (copy), MakeFeedActionFieldsModule (copy), makeMediaLoadEventFields (copy), Analytics (copy), FFlagMomentsFeedMediaLoadAttemptedEvent (copy), FFlagMomentsCommentDeepLinks (copy), FFlagMomentsCreatorFollowPreferenceModule (copy), FFlagMomentsCommentLevelEventsModule (copy), FFlagMomentsHideNavBarOnScrollModule (copy), ImmersiveChromeControllerModule (copy), FeedContext (copy), withLimitReachedHidden (copy), VerticalPager (copy), renderFeedItem (copy), feedItemKey (copy), FeedStateViewModule (copy), FFlagMomentsContextualMenuFocusNavigationModule (copy), FeedNavigationBarModule (copy), SwipeLatencyTrackerModule (copy), FFlagMomentsSearchInterfaceModule (copy), DeletionConfirmationDialogModule (copy), MomentMediaCoordinatorProviderModule (copy), SurfaceReadyTrackerModule (copy), getLogger (copy)
	local Source = Frame.source
	local NoActive = Frame.active == nil or Frame.active
	local NoActive1 = if Frame.playbackActive == nil then NoActive else Frame.playbackActive
	local NoShowNavigationBar = Frame.showNavigationBar == nil or Frame.showNavigationBar
	local Telemetry = Frame.telemetry or NoopTelemetry
	local IsTrackSurfaceLoad = Frame.trackSurfaceLoad == true
	local UseSignalStateResult = false
	local UseSignalStateResult1 = false
	
	if FFlagMomentsComments and GetCommentsSheetStoreModule ~= nil then
		UseSignalStateResult = SignalsReactModule.useSignalState(GetCommentsSheetStoreModule(false).getIsOpen)
		UseSignalStateResult1 = SignalsReactModule.useSignalState(GetCommentsSheetStoreModule(false).getIsExpanded)
	end
	local NoUseSignalStateResult: boolean = NoActive and not UseSignalStateResult
	local Enabled = false
	
	if FFlagMomentsNotInterestedModule then
		local UseStateResult, UseStateResult2 = ReactModule.useState(false)
		NoUseSignalStateResult = NoUseSignalStateResult and not UseStateResult
		Enabled = UseStateResult2
	end
	local UseSignalStateResult2 = false
	
	if FFlagMomentsCreatorAnalyticsModule and GetPostInsightsPageStoreModule ~= nil then
		UseSignalStateResult2 = SignalsReactModule.useSignalState(GetPostInsightsPageStoreModule(false).getIsOpen)
		
		if UseSignalStateResult2 then
			NoUseSignalStateResult = false
		end
	end
	local NoUseSignalStateResult1 = if NoActive1 then not UseSignalStateResult2 and not UseSignalStateResult1 else not UseSignalStateResult2 and NoActive1
	local ImmersiveChromeStoreModule = GetImmersiveChromeStoreModule(false)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local UseMomentsSessionResult = UseMomentsSessionFunction()
	local ToastStoreModule = GetToastStoreModule(false)
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(UseMomentsSessionResult.getPendingDeletion)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetFeedScrollLimitModule (upval), GetMomentsCapabilitiesFunction (upval), CreateFeedStoreModule (upval), Source (copy), feedItemDedupeKey (upval), IsTrackSurfaceLoad (copy), FFlagMomentsParentTimeLimit (upval), Moments (upval)
		return CreateFeedStoreModule(Source, feedItemDedupeKey, IsTrackSurfaceLoad, GetFeedScrollLimitModule(true, true, function()
			-- upvalues: GetMomentsCapabilitiesFunction (upval)
			return GetMomentsCapabilitiesFunction(false)
		end), if FFlagMomentsParentTimeLimit then require(Moments.Stores.GetMomentsUsageStore)(false) else nil)
	end, { Source, IsTrackSurfaceLoad })
	local PlaybackActive: boolean = NoActive1
	ReactModule.useEffect(function()
		-- upvalues: FFlagMomentsParentTimeLimit (upval), PlaybackActive (copy), Moments (upval)
		if not FFlagMomentsParentTimeLimit or not PlaybackActive then return end
		local RetainWatchingResult = require(Moments.Stores.GetMomentsUsageStore)(false).retainWatching()
		
		return function()
			-- upvalues: RetainWatchingResult (copy)
			RetainWatchingResult()
		end
	end, { PlaybackActive })
	local UseSignalStateResult4 = SignalsReactModule.useSignalState(UseMemoResult.getStatus)
	local IsLimitReached: boolean = FFlagMomentsParentTimeLimit and UseSignalStateResult4 == "LimitReached"
	
	if IsLimitReached then
		NoActive1 = false
		NoUseSignalStateResult1 = false
	end
	ReactModule.useEffect(function()
		-- upvalues: IsLimitReached (copy), GetExperienceDetailsSheetStoreModule (upval), GetCommentsSheetStoreModule (upval), GetPostInsightsPageStoreModule (upval)
		if not IsLimitReached then return end
		GetExperienceDetailsSheetStoreModule(false).close()
		
		if GetCommentsSheetStoreModule ~= nil then
			local CommentsSheetStoreModule = GetCommentsSheetStoreModule(false)
			
			if CommentsSheetStoreModule.getIsOpen(false) then
				CommentsSheetStoreModule.close("navigation_hidden")
			end
		end
		if GetPostInsightsPageStoreModule ~= nil then
			GetPostInsightsPageStoreModule(false).close()
		end
	end, { IsLimitReached })
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		UseMemoResult.loadInitial()
		
		return function()
			-- upvalues: UseMemoResult (upval)
			UseMemoResult.dispose()
		end
	end, { UseMemoResult })
	
	if FFlagMomentsCommentsCloseOnFeedJumpModule and GetCommentsSheetStoreModule ~= nil then
		ReactModule.useEffect(function()
			-- upvalues: NoActive (copy), GetCommentsSheetStoreModule (upval), UseMemoResult (copy), FFlagMomentsRenderAvatarPostsInFeed (upval), SignalsModule (upval)
			if not NoActive then return end
			local CommentsSheetStoreModule = GetCommentsSheetStoreModule(false)
			
			local function getCurrentPosition(p1)
				-- upvalues: UseMemoResult (upval), FFlagMomentsRenderAvatarPostsInFeed (upval)
				local CurrentItem = UseMemoResult.pager.getCurrentItem(p1)
				
				if CurrentItem == nil or CurrentItem.kind == "skeleton" then
					return nil
				elseif CurrentItem.kind == "moment" or FFlagMomentsRenderAvatarPostsInFeed and CurrentItem.kind == "avatarMoment" then
					local Moment = CurrentItem.moment
					
					return Moment.recommendationMetadata.feedItemId or `moment:{Moment.momentId}`
				else
					return `kind:{CurrentItem.kind}`
				end
			end
			
			local CurrentPosition = getCurrentPosition(false)
			
			return SignalsModule.createEffect(function(p1)
				-- upvalues: getCurrentPosition (copy), CurrentPosition (ref), CommentsSheetStoreModule (copy)
				local CurrentPosition1 = getCurrentPosition(p1)
				
				if CurrentPosition1 == nil or CurrentPosition1 == CurrentPosition then return end
				local FeedItemId = CurrentPosition
				CurrentPosition = CurrentPosition1
				
				if FeedItemId ~= nil and CommentsSheetStoreModule.getIsOpen(false) and CommentsSheetStoreModule.getFeedItemId(false) == FeedItemId then
					CommentsSheetStoreModule.close()
				end
			end)
		end, { NoActive, UseMemoResult })
	end
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseRefResult1 (copy), FFlagMomentsNavigationEventModule (upval), UseRefResult2 (copy)
		local Methods = {
			onTargetCommitted = function(p1, p2, p3)
				-- upvalues: UseRefResult1 (upval)
				local CurrentFunction: (any, any, any) -> () = UseRefResult1.current
				
				if CurrentFunction ~= nil then
					CurrentFunction(p1, p2, p3)
				end
			end
		}
		
		if FFlagMomentsNavigationEventModule then
			function Methods.onUserStep(p1, p2)
				-- upvalues: UseRefResult2 (upval)
				local CurrentFunction: (any, any) -> () = UseRefResult2.current
				
				if CurrentFunction ~= nil then
					CurrentFunction(p1, p2)
				end
			end
		end
		return Methods
	end, {})
	local UseRefResult3 = ReactModule.useRef(0)
	local UseRefResult4 = ReactModule.useRef(false)
	local UseRefResult5 = ReactModule.useRef(0)
	local UseRefResult6 = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseRefResult4 (copy), UseRefResult3 (copy), UseRefResult6 (copy), FFlagMomentsNavigationEventModule (upval), UseRefResult5 (copy), UseMemoResult (copy), FFlagMomentsParentTimeLimit (upval)
		if UseRefResult4.current or DateTime.now().UnixTimestampMillis < UseRefResult3.current then return end
		local CurrentFunction: (any) -> () = UseRefResult6.current
		
		if FFlagMomentsNavigationEventModule and p1 ~= nil and CurrentFunction ~= nil then
			CurrentFunction(p1)
		end
		UseRefResult4.current = true
		UseRefResult5.current += 1
		local Current = UseRefResult5.current
		UseMemoResult.refresh()
		task.spawn(function()
			-- upvalues: UseRefResult4 (upval), Current (copy), UseRefResult5 (upval), UseMemoResult (upval), UseRefResult3 (upval), FFlagMomentsParentTimeLimit (upval)
			while UseRefResult4.current and Current == UseRefResult5.current do
				local Status = UseMemoResult.getStatus(false)
				
				if Status == "Loaded" or Status == "Empty" then
					UseRefResult4.current = false
					UseRefResult3.current = DateTime.now().UnixTimestampMillis + 1000
					break
				end
				if Status == "Failed" or FFlagMomentsParentTimeLimit and Status == "LimitReached" then
					UseRefResult4.current = false
					break
				end
				task.wait()
			end
		end)
	end, { UseMemoResult })
	local UseResult1 = ReactModule.useCallback(function(Moment)
		-- upvalues: UseMemoResult (copy), UseRefResult (copy)
		UseMemoResult.prependItem({ kind = "moment", moment = Moment })
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current.scrollToIndex(1)
		end
	end, { UseMemoResult })
	local UseRefResult7 = ReactModule.useRef(nil)
	local HasOpenAvatarLookTryOn = UseMomentsHostFunction().openAvatarLookTryOn ~= nil
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval), FFlagMomentsDeferAvatarPostsHydration (upval), FFlagMomentsPostInsightsIxpEnabledModule (upval), Moments (upval), Source (copy), UseRefResult7 (copy), LogMomentViewBeganModule (upval), UseMomentsSessionResult (copy), FFlagMomentsNavigationEventModule (upval), FFlagMomentsImpressionPrimaryEntityModule (upval), HasOpenAvatarLookTryOn (copy)
		if p2.kind ~= "moment" and (not FFlagMomentsRenderAvatarPostsInFeed or p2.kind ~= "avatarMoment") then return end
		local Moment = p2.moment
		
		if FFlagMomentsDeferAvatarPostsHydration and p2.kind == "avatarMoment" and p2.deferred ~= nil then
			local LoadResult = p2.deferred.getLoadResult(false)
			
			if LoadResult == nil or LoadResult.item == nil then return end
			Moment = LoadResult.item.moment
		end
		if FFlagMomentsPostInsightsIxpEnabledModule then
			require(Moments.Analytics.logPostInsightsLayerExposure)(Moment, Source.recommendationSource)
		end
		local CurrentFunction = UseRefResult7.current
		LogMomentViewBeganModule(Moment, UseMomentsSessionResult.getSessionSource(false), if FFlagMomentsNavigationEventModule and CurrentFunction ~= nil then CurrentFunction() else nil, if FFlagMomentsImpressionPrimaryEntityModule then HasOpenAvatarLookTryOn else nil)
	end, {
		UseMomentsSessionResult,
		HasOpenAvatarLookTryOn,
		FFlagMomentsPostInsightsIxpEnabledModule and Source.recommendationSource or false
	})
	local HasTelemetry = Frame.telemetry ~= nil
	local UseResult3 = ReactModule.useCallback(function(MediaLoadEventFields, p2)
		-- upvalues: Moments (upval), FireAnalyticsEventFunction (upval), EventNames (upval), HasTelemetry (copy)
		FireAnalyticsEventFunction(EventNames.MomentsNavigationEvent, require(Moments.Analytics.makeMomentsNavigationFields)({
			feedItemId = MediaLoadEventFields.itemId,
			viewId = p2.viewId,
			durationSeconds = p2.durationSeconds,
			destinationType = p2.destination,
			itemPosition = p2.itemPosition,
			tracingId = MediaLoadEventFields.tracingId,
			includeRecommendationDetail = HasTelemetry,
			clientEventTimestampMs = DateTime.now().UnixTimestampMillis
		}))
	end, { HasTelemetry })
	local UseFeedTelemetryModuleResult = UseFeedTelemetryModule(UseMemoResult.pager, {
		telemetry = Telemetry,
		active = NoActive and not IsLimitReached,
		getAttribution = feedItemAttribution,
		recommendationSource = Source.recommendationSource,
		onItemBecameActive = UseResult2,
		onEndStateReached = ReactModule.useCallback(function(ItemPosition)
			-- upvalues: LogFeedEndStateReachedModule (upval), UseMomentsSessionResult (copy), Source (copy)
			LogFeedEndStateReachedModule({
				source = UseMomentsSessionResult.getSessionSource(false),
				recommendationSource = Source.recommendationSource or "",
				feedSourceId = Source.id or "",
				itemPosition = ItemPosition
			})
		end, { UseMomentsSessionResult, Source }),
		onViewEnded = if FFlagMomentsNavigationEventModule then UseResult3 else nil,
		inactiveDestination = if FFlagMomentsNavigationEventModule then Frame.inactiveDestination else nil,
		getIsAway = if FFlagMomentsEndDwellWhenAppHiddenModule then require(Parent.AppAttention.GetAppAttentionStore)(false).getIsAway else nil,
		visible = if FFlagMomentsEndDwellWhenAppHiddenModule then NoActive1 else nil
	})
	UseRefResult7.current = UseFeedTelemetryModuleResult.getViewId
	UseRefResult6.current = UseFeedTelemetryModuleResult.flushView
	UseRefResult2.current = UseFeedTelemetryModuleResult.noteUserStep
	ReactModule.useImperativeHandle(Frame.controllerRef, function()
		-- upvalues: UseResult1 (copy), UseResult (copy), UseFeedTelemetryModuleResult (copy)
		return {
			prependMoment = UseResult1,
			refresh = UseResult,
			flushView = UseFeedTelemetryModuleResult.flushView
		}
	end, {
		UseResult1,
		UseResult,
		UseFeedTelemetryModuleResult.flushView
	})
	local UseRefResult8 = ReactModule.useRef(NoActive1)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult8 (copy), NoActive1 (ref), UseMemoResult (copy), UseResult2 (copy)
		local Current = UseRefResult8.current
		UseRefResult8.current = NoActive1
		
		if NoActive1 and not Current then
			local CurrentItem = UseMemoResult.pager.getCurrentItem(false)
			
			if CurrentItem ~= nil then
				UseResult2(CurrentItem)
			end
		end
	end, { NoActive1, UseMemoResult, UseResult2 })
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current.next()
		end
	end, {})
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current.previous()
		end
	end, {})
	local UseSignalStateResult5 = nil
	local UseSignalStateResult6 = nil
	
	if FFlagMomentsOptimisticProfilePending then
		UseSignalStateResult5 = SignalsReactModule.useSignalState(UseMemoResult.getInitialIndex)
		UseSignalStateResult6 = SignalsReactModule.useSignalState(UseMemoResult.getError)
	end
	local IsNotUseSignalStateResultMatch: boolean = FFlagMomentsFixTappedMomentIndexModule and (UseSignalStateResult5 ~= nil and UseSignalStateResult5 ~= math.huge)
	local UseSignalStateResult7 = SignalsReactModule.useSignalState(UseMemoResult.getLoadMoreFailed)
	local UseRefResult9 = ReactModule.useRef({})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult5 (copy), UseRefResult4 (copy), UseRefResult3 (copy)
		return function()
			-- upvalues: UseRefResult5 (upval), UseRefResult4 (upval), UseRefResult3 (upval)
			UseRefResult5.current += 1
			UseRefResult4.current = false
			UseRefResult3.current = 0
		end
	end, { UseMemoResult })
	local UseRefResult10 = ReactModule.useRef(false)
	local UseRefResult11 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult10 (copy), IsTrackSurfaceLoad (copy), MomentsSurfaceLoadManager (upval), FireAnalyticsEventFunction (upval), EventNames (upval)
		if not UseRefResult10.current then
			UseRefResult10.current = true
			
			if IsTrackSurfaceLoad then
				MomentsSurfaceLoadManager.renderStarted()
				MomentsSurfaceLoadManager.surfaceMounted()
			end
			FireAnalyticsEventFunction(EventNames.MomentsFirstUIRenderedTimestamp, {
				value = if IsTrackSurfaceLoad and MomentsSurfaceLoadManager.isSessionActive() then MomentsSurfaceLoadManager.elapsedMs() else DateTime.now().UnixTimestampMillis
			})
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: IsTrackSurfaceLoad (copy), UseRefResult11 (copy), UseSignalStateResult4 (copy), FireAnalyticsEventFunction (upval), EventNames (upval)
		if IsTrackSurfaceLoad then return end
		if not UseRefResult11.current and (UseSignalStateResult4 == "Loaded" or UseSignalStateResult4 == "LoadingMore") then
			UseRefResult11.current = true
			FireAnalyticsEventFunction(EventNames.MomentsFirstContentLoadedTimestamp, { value = DateTime.now().UnixTimestampMillis })
		end
	end, { UseSignalStateResult4 })
	local UseRefResult12 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult4 (copy), UseRefResult12 (copy), FireAnalyticsEventFunction (upval), EventNames (upval), Source (copy), UseMemoResult (copy)
		if UseSignalStateResult4 ~= UseRefResult12.current then
			if UseSignalStateResult4 == "Failed" then
				FireAnalyticsEventFunction(EventNames.FeedLoadFailed, {
					recommendationSource = Source.recommendationSource or "",
					feedSourceId = Source.id or "",
					failureReason = UseMemoResult.getError(false) or ""
				})
			elseif UseSignalStateResult4 == "Empty" then
				FireAnalyticsEventFunction(EventNames.FeedNoMomentsFetched, {
					recommendationSource = Source.recommendationSource or "",
					feedSourceId = Source.id or ""
				})
			end
		end
		UseRefResult12.current = UseSignalStateResult4
	end, { UseSignalStateResult4 })
	local UseRefResult13 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult7 (copy), UseRefResult13 (copy), UseMemoResult (copy), feedItemAttribution (upval), FireAnalyticsEventFunction (upval), EventNames (upval), Source (copy)
		if UseSignalStateResult7 and not UseRefResult13.current then
			local Item = UseMemoResult.pager.getItems(false)[UseMemoResult.pager.getCurrentIndex(false)]
			local FeedItemAttributionResult = if Item == nil then nil else feedItemAttribution(Item)
			FireAnalyticsEventFunction(EventNames.FeedLoadMoreFailed, {
				recommendationSource = Source.recommendationSource or "",
				feedSourceId = Source.id or "",
				itemId = if FeedItemAttributionResult == nil then nil else FeedItemAttributionResult.itemId,
				tracingId = if FeedItemAttributionResult == nil then nil else FeedItemAttributionResult.tracingId
			})
		end
		UseRefResult13.current = UseSignalStateResult7
	end, { UseSignalStateResult7 })
	local UseResult6 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), UseRefResult (copy)
		local CurrentIndex = UseMemoResult.pager.getCurrentIndex(false)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current.removeItem(CurrentIndex)
		end
	end, { UseMemoResult })
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: UseSignalStateResult3 (copy), UseMomentsSessionResult (copy), DeleteMomentModule (upval), MomentsFeed (upval), Parent (upval), UseResult6 (copy), FFlagMomentsRemoveDeletedFromProfile (upval), FFlagMomentsOptimisticProfilePending (upval), GetDeletedMomentsStoreModule (upval), MakeFeedActionFieldsModule (upval), FireAnalyticsEventFunction (upval), EventNames (upval), ToastStoreModule (copy), UseLocalizationResult (copy), getLogger (upval)
		if UseSignalStateResult3 then
			local MomentId = UseSignalStateResult3.momentId
			local FeedItemId = UseSignalStateResult3.feedItemId
			local FeedSessionId = UseSignalStateResult3.feedSessionId
			
			if FeedItemId == nil or FeedItemId == "" then
				UseMomentsSessionResult.clearPendingDeletion()
				
				return
			end
			task.spawn(function()
				-- upvalues: DeleteMomentModule (upval), FeedItemId (copy), MomentsFeed (upval), Parent (upval), MomentId (copy), getLogger (upval)
				local v1, v2 = DeleteMomentModule(FeedItemId):await()
				
				if not v1 then
					getLogger():warning("Failed to delete moment {}: {}", MomentId, (tostring(v2)))
				end
			end)
			UseResult6()
			
			if FFlagMomentsRemoveDeletedFromProfile or FFlagMomentsOptimisticProfilePending then
				GetDeletedMomentsStoreModule(false).markDeleted(MomentId)
			end
			local Delete = MakeFeedActionFieldsModule(MomentId, FeedItemId, FeedSessionId, "delete")
			
			if Delete then
				FireAnalyticsEventFunction(EventNames.MomentItemDeleted, Delete)
			end
			ToastStoreModule.triggerToast({
				text = "",
				variant = "snackbar",
				title = UseLocalizationResult.deletedToast
			})
		end
		UseMomentsSessionResult.clearPendingDeletion()
	end, {
		UseSignalStateResult3,
		UseMomentsSessionResult,
		ToastStoreModule,
		UseLocalizationResult,
		UseResult6
	})
	local UseResult8 = ReactModule.useCallback(function()
		-- upvalues: UseMomentsSessionResult (copy)
		UseMomentsSessionResult.clearPendingDeletion()
	end, { UseMomentsSessionResult })
	local UseResult9 = ReactModule.useCallback(function(MediaLoadEventFields, FailureReason)
		-- upvalues: MomentsFeed (upval), Parent (upval), makeMediaLoadEventFields (upval), Source (copy), FireAnalyticsEventFunction (upval), EventNames (upval), getLogger (upval)
		getLogger():debug("Filtering moment after media load failure | momentId: {}, assetId: {}, captureType: {}, failureReason: {}", MediaLoadEventFields.momentId, tostring(MediaLoadEventFields.assetId), MediaLoadEventFields.metadata.captureType.Name, FailureReason or "nil")
		local MediaLoadEventFields1 = makeMediaLoadEventFields(MediaLoadEventFields, Source)
		
		if FailureReason ~= nil then
			MediaLoadEventFields1.failureReason = FailureReason
		end
		FireAnalyticsEventFunction(EventNames.FeedMediaLoadFailed, MediaLoadEventFields1)
	end, { Source })
	local UseResult10 = ReactModule.useCallback(function(TargetId, p2)
		-- upvalues: FFlagMomentsDeferAvatarPostsHydration (upval), UseRefResult9 (copy), UseMemoResult (copy), FFlagMomentsRenderAvatarPostsInFeed (upval), UseResult9 (copy), FFlagMomentsFixTappedMomentIndexModule (upval), UseRefResult (copy)
		if not FFlagMomentsDeferAvatarPostsHydration and UseRefResult9.current[TargetId] then return end
		local Items = UseMemoResult.pager.getItems(false)
		
		for i, Item in Items do
			if (Item.kind == "moment" or FFlagMomentsRenderAvatarPostsInFeed and Item.kind == "avatarMoment") and Item.moment.momentId == TargetId then
				if FFlagMomentsDeferAvatarPostsHydration then
					local Item1 = if Item.kind == "avatarMoment" and Item.deferred ~= nil then Item else TargetId
					
					if UseRefResult9.current[Item1] then break end
					UseRefResult9.current[Item1] = true
				else
					UseRefResult9.current[TargetId] = true
				end
				UseResult9(Item.moment, p2)
				
				if FFlagMomentsFixTappedMomentIndexModule and UseMemoResult.isInitialMoment(Item) then
					local Copy = table.clone(Items)
					Copy[i] = {
						kind = "unavailableMoment",
						isModerated = false,
						targetId = TargetId
					}
					UseMemoResult.pager.setItems(Copy)
					break
				end
				local Current = UseRefResult.current
				
				if Current == nil then
					UseMemoResult.pager.removeItem(i)
					break
				else
					Current.removeItem(i)
					break
				end
			end
		end
	end, { UseMemoResult, UseResult9 })
	local UseResult11 = ReactModule.useCallback(function(MomentId)
		-- upvalues: Analytics (upval), UseMemoResult (copy), FFlagMomentsFeedMediaLoadAttemptedEvent (upval), FireAnalyticsEventFunction (upval), EventNames (upval), makeMediaLoadEventFields (upval), Source (copy)
		Analytics.reportMomentsFeedMediaLoad("attempted", UseMemoResult.observabilityFeedType)
		
		if FFlagMomentsFeedMediaLoadAttemptedEvent then
			for _, Value in UseMemoResult.pager.getItems(false) do
				if Value.kind == "moment" and Value.moment.momentId == MomentId then
					FireAnalyticsEventFunction(EventNames.FeedMediaLoadAttempted, (makeMediaLoadEventFields(Value.moment, Source)))
					break
				end
			end
		end
	end, { UseMemoResult, Source })
	local UseResult12 = ReactModule.useCallback(function(p3, p4)
		-- upvalues: Analytics (upval), UseMemoResult (copy), UseResult10 (copy)
		Analytics.reportMomentsFeedMediaLoad("failed", UseMemoResult.observabilityFeedType, p4)
		UseResult10(p3, p4)
	end, { UseMemoResult, UseResult10 })
	
	if FFlagMomentsDeferAvatarPostsHydration then
		ReactModule.useEffect(function()
			-- upvalues: SignalsModule (upval), UseMemoResult (copy), UseResult12 (copy)
			local T = {}
			local Flag = false
			local Effect = SignalsModule.createEffect(function(p3)
				-- upvalues: UseMemoResult (upval), T (copy), Flag (ref), UseResult12 (upval)
				local Items = UseMemoResult.pager.getItems(p3)
				
				for _, Item in Items do
					if Item.kind == "avatarMoment" and Item.deferred ~= nil then
						local LoadResult = Item.deferred.getLoadResult(p3)
						local MomentId = Item.moment.momentId
						
						if LoadResult ~= nil and LoadResult.item == nil and not T[Item] then
							T[Item] = true
							task.defer(function()
								-- upvalues: Flag (upval), UseResult12 (upval), MomentId (copy)
								if not Flag then
									UseResult12(MomentId, "avatar post hydration failed")
								end
							end)
						end
					end
				end
				local ReconcileStatusAfterRemovalFunction: () -> () = UseMemoResult.reconcileStatusAfterRemoval
				
				if #Items == 0 and ReconcileStatusAfterRemovalFunction ~= nil then
					ReconcileStatusAfterRemovalFunction()
				end
			end)
			
			return function()
				-- upvalues: Flag (ref), Effect (copy)
				Flag = true
				Effect()
			end
		end, { UseMemoResult, UseResult12 })
	end
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), NoActive (copy), NoActive1 (ref), FFlagMomentsRenderAvatarPostsInFeed (upval), FFlagMomentsCommentDeepLinks (upval), Source (copy), Telemetry (copy), FFlagMomentsCreatorFollowPreferenceModule (upval), FFlagMomentsCommentLevelEventsModule (upval), UseFeedTelemetryModuleResult (copy), ImmersiveChromeStoreModule (copy), UseResult6 (copy), FFlagMomentsNotInterestedModule (upval), Enabled (ref), NoopTelemetry (upval), UseResult4 (copy), Frame (copy)
		return {
			getStatus = UseMemoResult.getStatus,
			isActiveFeed = NoActive,
			isPlaybackActive = NoActive1,
			getCurrentIndex = if FFlagMomentsRenderAvatarPostsInFeed then UseMemoResult.pager.getCurrentIndex else nil,
			getCurrentItem = if FFlagMomentsCommentDeepLinks then UseMemoResult.pager.getCurrentItem else nil,
			recommendationSource = Source.recommendationSource,
			logAction = function(p3, p4, p5)
				-- upvalues: Telemetry (upval)
				return Telemetry.logAction(p3, p4, p5)
			end,
			logPreference = if FFlagMomentsCreatorFollowPreferenceModule then function(p3, p4)
				-- upvalues: Telemetry (upval)
				local LogPreferenceFunction: (any, any) -> () = Telemetry.logPreference
				assert(LogPreferenceFunction ~= nil, "Expected preference telemetry when follow preferences are enabled")
				LogPreferenceFunction(p3, p4)
			end else nil,
			logCommentImpression = if FFlagMomentsCommentLevelEventsModule then Telemetry.logCommentImpression else nil,
			logCommentAction = if FFlagMomentsCommentLevelEventsModule then Telemetry.logCommentAction else nil,
			flushView = UseFeedTelemetryModuleResult.flushView,
			getChromeVisible = ImmersiveChromeStoreModule.getChromeVisible,
			revealChrome = ImmersiveChromeStoreModule.revealChrome,
			removeCurrentItem = UseResult6,
			setNotInterestedSheetOpen = if FFlagMomentsNotInterestedModule and Enabled and Telemetry ~= NoopTelemetry then Enabled else nil,
			scrollToNext = UseResult4,
			loadMoreBeyondLimit = UseMemoResult.loadBeyondLimit,
			getCanLoadMoreBeyondLimit = UseMemoResult.getCanLoadMoreBeyondLimit,
			caughtUpState = Frame.caughtUpState
		}
	end, {
		UseMemoResult, NoActive, NoActive1, Source, Telemetry,
		UseFeedTelemetryModuleResult.flushView, ImmersiveChromeStoreModule, UseResult6,
		UseResult4, Enabled, Frame.caughtUpState
	})
	local IsLoaded: boolean = NoShowNavigationBar and (UseSignalStateResult4 == "Loaded" or UseSignalStateResult4 == "LoadingMore")
	local HasAppNavBarHideAfterSwipes: boolean = FFlagMomentsHideNavBarOnScrollModule and Frame.appNavBarHideAfterSwipes ~= nil
	local Element = ReactModule.createElement(ImmersiveChromeControllerModule, {
		pager = UseMemoResult.pager,
		active = NoActive and NoActive1,
		controllerRef = UseRefResult,
		coveringOverlay = UseSignalStateResult,
		hideAppNavBarAfterSwipes = if HasAppNavBarHideAfterSwipes then Frame.appNavBarHideAfterSwipes else nil
	})
	local Element1 = ReactModule.createElement(FeedContext.Provider, { value = UseMemoResult2 }, {
		Root = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			AnchorPoint = Frame.AnchorPoint,
			LayoutOrder = Frame.LayoutOrder,
			Position = Frame.Position,
			Size = Frame.Size or UDim2.fromScale(1, 1),
			ZIndex = Frame.ZIndex
		}, {
			Pager = withLimitReachedHidden(IsLimitReached, ReactModule.createElement(VerticalPager, {
				ZIndex = 1,
				store = UseMemoResult.pager,
				renderItem = renderFeedItem,
				keyExtractor = feedItemKey,
				analytics = UseMemoResult1,
				onEndReached = UseMemoResult.loadMore,
				active = NoUseSignalStateResult and (UseSignalStateResult4 ~= "Failed" and (UseSignalStateResult4 ~= "Empty" and not IsLimitReached)),
				controllerRef = UseRefResult,
				initialIndex = if FFlagMomentsOptimisticProfilePending then if IsNotUseSignalStateResultMatch then nil else UseSignalStateResult5 or Frame.initialIndex else Frame.initialIndex,
				tuning = Frame.pager,
				Size = UDim2.fromScale(1, 1)
			})),
			StateOverlay = ReactModule.createElement(FeedStateViewModule, {
				zIndex = 2,
				status = UseSignalStateResult4,
				loadMoreFailed = UseSignalStateResult7 or FFlagMomentsOptimisticProfilePending and UseSignalStateResult6 ~= nil,
				onRetry = UseMemoResult.retry,
				emptyContent = Frame.emptyContent,
				emptyState = Frame.emptyState,
				active = if FFlagMomentsContextualMenuFocusNavigationModule then NoUseSignalStateResult else nil
			}),
			NavBar = if IsLoaded then ReactModule.createElement(FeedNavigationBarModule, {
				zIndex = 3,
				pager = UseMemoResult.pager,
				active = NoUseSignalStateResult,
				onScrollToNext = UseResult4,
				onScrollToPrevious = UseResult5
			}) else nil,
			ImmersiveController = if HasAppNavBarHideAfterSwipes then nil else Element,
			ImmersiveControllerAppNavBar = if HasAppNavBarHideAfterSwipes then Element else nil,
			SwipeLatency = ReactModule.createElement(SwipeLatencyTrackerModule, {
				pager = UseMemoResult.pager,
				controllerRef = UseRefResult,
				onTargetCommittedRef = UseRefResult1
			}),
			DeletionDialog = if UseSignalStateResult3 == nil or FFlagMomentsSearchInterfaceModule and not NoActive then nil else ReactModule.createElement(DeletionConfirmationDialogModule, { onCancel = UseResult8, onConfirm = UseResult7 })
		})
	})
	
	return ReactModule.createElement(MomentMediaCoordinatorProviderModule, {
		pager = UseMemoResult.pager,
		playbackActive = NoUseSignalStateResult1,
		createCoordinator = Frame.createCoordinator,
		onMediaItemLoadAttempted = UseResult11,
		onMediaItemFailed = UseResult12
	}, if IsTrackSurfaceLoad then {
		Feed = Element1,
		SurfaceReadyTracker = ReactModule.createElement(SurfaceReadyTrackerModule, { pager = UseMemoResult.pager })
	} else Element1)
end