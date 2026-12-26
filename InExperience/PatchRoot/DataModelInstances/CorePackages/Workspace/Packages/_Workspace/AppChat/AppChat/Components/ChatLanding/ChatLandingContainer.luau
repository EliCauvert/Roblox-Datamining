-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 29.6ms ]]

local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppCommonLibModule = require(Parent.AppCommonLib)
local AppNavBarModule = require(Parent.AppNavBar)
local VisibilityControl = AppNavBarModule.VisibilityControl
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local ComponentsModule = require(Parent.FriendsLanding.Components)
local ReactModule = require(Parent.React)
local RoactRoduxModule = require(Parent.RoactRodux)
local SharedFlagsModule = require(Parent.SharedFlags)
local UseThemeBackgroundFunction = require(Parent.ThemeBackground).useThemeBackground
local UIBloxModule = require(Parent.UIBlox)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseEffectOnMountFunction = require(Parent.RoactUtils).Hooks.useEffectOnMount
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UsePreviousFunction = require(Parent.RoactUtils).Hooks.usePrevious
local AppPage = require(Parent.RobloxAppEnums).AppPage
local ChatLoadingContainerModule = require(script.Parent.ChatLoading.ChatLoadingContainer)
local ChatLandingTelemetryEventsModule = require(script.Parent.ChatLandingTelemetryEvents)
local ConversationGroupsEntryContainerModule = require(script.Parent.ConversationGroupsEntryContainer)
local ConversationListWithTopBarModule = require(script.Parent.ConversationListWithTopBar)
local NewResult = require(script.Parent.Logger):new(script.Name)
local NoConversationsLandingModule = require(script.Parent.NoConversationsLanding)
local MapDispatchToPropsModule = require(script.Parent.mapDispatchToProps)
local ChatLandingTelemetryLayerModule = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatLandingTelemetryStateModule = require(AppChat.Contexts.TelemetryState.ChatLandingTelemetryState)
local ComposeFunction = require(AppChat.SocialLibraries).RoduxTools.compose
local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)
local CreateConversationModule = require(AppChat.Conversations.Thunks.createConversation)
local CreateConversationErrorModule = require(AppChat.Analytics.Enums.CreateConversationError)
local EmptyStateTypeModule = require(AppChat.Analytics.Enums.EmptyStateType)
local EnumScreensModule = require(AppChat.EnumScreens)
local EventNamesModule = require(AppChat.Analytics.EventNames)
local FetchConversationsByPageModule = require(AppChat.Conversations.Thunks.fetchConversationsByPage)
local GetConversationTitleModule = require(AppChat.Conversations.getConversationTitle)
local GetOtherParticipantsModule = require(AppChat.Conversations.getOtherParticipants)
local ParseCreateConversationErrorsModule = require(AppChat.Conversations.Thunks.parseCreateConversationErrors)
local RoactPaginator = require(AppChat.SocialLibraries).RoactPaginator
local UseAnalyticsModule = require(AppChat.Analytics.useAnalytics)
local UseChatPlacementContextFunction = require(AppChat.Contexts.ChatPlacementContext).useChatPlacementContext
local UseChatIsVisibleModule = require(AppChat.Hooks.useChatIsVisible)
local UseAppChatIsWideModeModule = require(AppChat.Hooks.useAppChatIsWideMode)
local UseIsAppLoadedModule = require(AppChat.Hooks.useIsAppLoaded)
local UseIsChatEnabledModule = require(AppChat.Hooks.useIsChatEnabled)
local UseChatSettingsRetrievalStatusModule = require(AppChat.Hooks.useChatSettingsRetrievalStatus)
local UseIsExternalNavigationAvailableModule = require(AppChat.Hooks.useIsExternalNavigationAvailable)
local UseIsGroupChatEnabledModule = require(AppChat.Hooks.useIsGroupChatEnabled)
local UseIsInExperienceModule = require(AppChat.Hooks.useIsInExperience)
local UseIsUserPendingModule = require(AppChat.Hooks.useIsUserPending)
local UseIsChatEnabledFromReasonModule = require(AppChat.Hooks.useIsChatEnabledFromReason)
local UseAnalyticsModule1 = require(AppChat.Analytics.useAnalytics)
local UseTelemetryModule = require(AppChat.Telemetry.useTelemetry)
local FFlagAppChatPerfTrackingModule = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestonesModule = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local AppChatPerfTrackerModule = require(AppChat.Telemetry.AppChatPerfTracker)
local FFlagAppChatConsoleFocusFixesModule = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatServerSideConversationSearchModule = require(AppChat.Flags.FFlagAppChatServerSideConversationSearch)
local FFlagAppChatSearchSendPlacementModule = require(AppChat.Flags.FFlagAppChatSearchSendPlacement)
local FFlagAppChatSkipSearchWhenChatDisabledModule = require(AppChat.Flags.FFlagAppChatSkipSearchWhenChatDisabled)
local UseCallbackFunction = ReactModule.useCallback
local UseEffectFunction = ReactModule.useEffect
local IsVRAppBuildFunction = AppCommonLibModule.IsVRAppBuild
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local UseTextSizeOffsetFunction = UIBloxModule.Core.Style.useTextSizeOffset
local NoFriendsView = ComponentsModule.NoFriendsView
local FFlagAppIaScrollAway = SharedFlagsModule.FFlagAppIaScrollAway
local FFlagEnableScrollAwayContentScrollableFix = SharedFlagsModule.FFlagEnableScrollAwayContentScrollableFix
local FFlagSignalsNavP3hMisc = SharedFlagsModule.FFlagSignalsNavP3hMisc
local FFlagSignalsNavDeferProjection = SharedFlagsModule.FFlagSignalsNavDeferProjection
local UseSignalsEffect = if FFlagSignalsNavDeferProjection then require(Parent.RobloxAppHooks).useSignalsEffect else nil
local IsChatVisible = if FFlagSignalsNavDeferProjection then require(AppChat.Utils.getIsChatVisibleNow).isChatVisible else nil
local GetFFlagChatTabHideGroupsLinkOnVRModule = require(AppChat.Flags.getFFlagChatTabHideGroupsLinkOnVR)
local GetTopBarStoreModule = require(AppChat.Stores.GetTopBarStore)
local PartyPageCarouselExperimentation = require(Parent.SocialExperiments).PartyPageCarouselExperimentation
local SquadQuickStartExperimentation = require(Parent.SocialExperiments).SquadQuickStartExperimentation
local UseCanAccessPartyModule = require(Parent.Squads.useCanAccessParty)
local UseConversationListModule = require(AppChat.Hooks.useConversationList)
local UseConversationSearchListPropsModule = require(AppChat.Hooks.useConversationSearchListProps)
local UseChatSearchSessionModule = require(AppChat.Hooks.useChatSearchSession)
local FFlagAppChatSearchSessionTelemetryModule = require(AppChat.Flags.FFlagAppChatSearchSessionTelemetry)
local FFlagAppChatVisibleIsInConversationModule = require(AppChat.Flags.FFlagAppChatVisibleIsInConversation)
local GetIsInConversationForTelemetryModule = require(script.Parent.Utils.getIsInConversationForTelemetry)
local FFlagAppChatConversationLoadRetryModule = require(AppChat.Flags.FFlagAppChatConversationLoadRetry)
local Text = if game.PlaceId > 0 then tostring(game.PlaceId) else nil
local Text1 = if game.GameId > 0 then tostring(game.GameId) else nil
local Data = {
	topBarHeight = 0,
	isShowingFilterBox = false,
	navigateToSquadLobby = function() end
}

local function finishChatLandingTTIIfReady(IsInteractive, NumElementsRendered) --[[ Line: 126 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: AppChatPerfTrackerModule (copy)
	if IsInteractive and AppChatPerfTrackerModule.isActive(AppChatPerfTrackerModule.Events.ChatLandingTTI) then
		AppChatPerfTrackerModule.finish(AppChatPerfTrackerModule.Events.ChatLandingTTI, { numElementsRendered = NumElementsRendered })
	end
end

function ChatLandingContainer(p1)
	-- upvalues: CryoModule (copy), Data (copy), UseAnalyticsModule (copy), UseChatPlacementContextFunction (copy), UseDispatchFunction (copy), UseIsChatEnabledModule (copy), UseIsGroupChatEnabledModule (copy), UseIsChatEnabledFromReasonModule (copy), UseIsInExperienceModule (copy), UseAppChatIsWideModeModule (copy), FFlagAppChatPerfTrackingModule (copy), FFlagAppChatMessageTTIMilestonesModule (copy), AppChatPerfTrackerModule (copy), UseIsAppLoadedModule (copy), UseLocalUserIdFunction (copy), UseNavigationFunction (copy), UseThemeBackgroundFunction (copy), UseStyleFunction (copy), UseTextSizeOffsetFunction (copy), UseAnalyticsModule1 (copy), FFlagAppChatConsoleFocusFixesModule (copy), UseTokensFunction (copy), UseConversationListModule (copy), FFlagAppChatConversationLoadRetryModule (copy), FFlagAppChatServerSideConversationSearchModule (copy), FFlagAppChatSkipSearchWhenChatDisabledModule (copy), UseConversationSearchListPropsModule (copy), FFlagAppChatSearchSendPlacementModule (copy), FFlagAppChatSearchSessionTelemetryModule (copy), UseChatSearchSessionModule (copy), UsePreviousFunction (copy), UseEffectFunction (copy), NewResult (copy), FetchConversationsByPageModule (copy), ReactModule (copy), GetOtherParticipantsModule (copy), UseIsUserPendingModule (copy), ConversationChannelsModule (copy), GetConversationTitleModule (copy), UseTelemetryModule (copy), ChatLandingTelemetryLayerModule (copy), ChatLandingTelemetryStateModule (copy), UseEffectOnMountFunction (copy), ChatLandingTelemetryEventsModule (copy), UseLocalizationFunction (copy), UseCallbackFunction (copy), PartyPageCarouselExperimentation (copy), HttpService (copy), EventNamesModule (copy), Text (copy), Text1 (copy), EnumScreensModule (copy), CreateConversationModule (copy), ParseCreateConversationErrorsModule (copy), CreateConversationErrorModule (copy), UseChatSettingsRetrievalStatusModule (copy), UseIsExternalNavigationAvailableModule (copy), FFlagAppIaScrollAway (copy), AppNavBarModule (copy), UseCanAccessPartyModule (copy), SquadQuickStartExperimentation (copy), ChatLoadingContainerModule (copy), FoundationModule (copy), NoFriendsView (copy), EmptyStateTypeModule (copy), AppPage (copy), NoConversationsLandingModule (copy), ConversationListWithTopBarModule (copy), FFlagEnableScrollAwayContentScrollableFix (copy), VisibilityControl (copy), GetFFlagChatTabHideGroupsLinkOnVRModule (copy), IsVRAppBuildFunction (copy), GetTopBarStoreModule (copy), ConversationGroupsEntryContainerModule (copy), UseChatIsVisibleModule (copy), FFlagAppChatVisibleIsInConversationModule (copy), GetIsInConversationForTelemetryModule (copy), FFlagSignalsNavDeferProjection (copy), UseSignalsEffect (copy), IsChatVisible (copy), FFlagSignalsNavP3hMisc (copy), finishChatLandingTTIIfReady (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, p1)
	local UseAnalyticsModuleResult = UseAnalyticsModule()
	local UseChatPlacementContextResult = UseChatPlacementContextFunction()
	local UseDispatchResult = UseDispatchFunction()
	local UseIsChatEnabledModuleResult = UseIsChatEnabledModule()
	local UseIsGroupChatEnabledModuleResult = UseIsGroupChatEnabledModule()
	local PrivacySettingsEnabled = UseIsChatEnabledFromReasonModule("privacySettingsEnabled")
	local GlobalRulesEnabled = UseIsChatEnabledFromReasonModule("globalRulesEnabled")
	local ThirdPartyPrivacySettingsEnabled = UseIsChatEnabledFromReasonModule("thirdPartyPrivacySettingsEnabled")
	local UseIsInExperienceModuleResult = UseIsInExperienceModule()
	local UseAppChatIsWideModeModuleResult = UseAppChatIsWideModeModule(UseIsInExperienceModuleResult)
	
	if FFlagAppChatPerfTrackingModule and FFlagAppChatMessageTTIMilestonesModule and AppChatPerfTrackerModule.Hooks then
		AppChatPerfTrackerModule.Hooks.useTTIRenderAndMountedTracking(AppChatPerfTrackerModule.getEventName(AppChatPerfTrackerModule.Events.ChatLandingTTI) or "")
	end
	local UseIsAppLoadedModuleResult = UseIsAppLoadedModule()
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local UseNavigationResult = UseNavigationFunction()
	local HasUseThemeBackgroundResult = UseThemeBackgroundFunction() ~= nil
	local UseStyleResult = UseStyleFunction()
	local UseTextSizeOffsetResult: number = UseTextSizeOffsetFunction()
	local UseAnalyticsModuleResult1 = UseAnalyticsModule1()
	local UseTokensResult = if FFlagAppChatConsoleFocusFixesModule then UseTokensFunction() else nil
	local NewSize = if FFlagAppChatConsoleFocusFixesModule then UseTokensResult.Size.Size_1600 + 2 * UseTextSizeOffsetResult else 64 + 2 * UseTextSizeOffsetResult
	local NavigateToLuaAppPagesScreenProps = UseNavigationResult.getScreenProps("navigateToLuaAppPages", {})
	local UseConversationListModuleResult = UseConversationListModule(true)
	local Items = UseConversationListModuleResult.items
	local ListStatus = UseConversationListModuleResult.listStatus
	local IsIsFetchingConversations = ListStatus.isFetchingConversations == true
	local Enabled = #Items > 0
	local IsOldestConversationIsFetched = ListStatus.oldestConversationIsFetched == true
	local Enabled1 = false
	local Enabled2 = false
	
	if FFlagAppChatConversationLoadRetryModule then
		local IsIsFetchingNextPage = ListStatus.isFetchingNextPage == true
		Enabled1 = ListStatus.isFetchingConversations == true and not IsIsFetchingNextPage
		Enabled2 = ListStatus.error ~= nil and (ListStatus.hasFetchedInitialPage ~= true and not Enabled1)
	end
	local Enabled3 = false
	local T = {}
	
	if FFlagAppChatServerSideConversationSearchModule then
		local IsIsShowingFilterBox = JoinResult.isShowingFilterBox == true
		
		if FFlagAppChatSkipSearchWhenChatDisabledModule then
			IsIsShowingFilterBox = IsIsShowingFilterBox and UseIsChatEnabledModuleResult
		end
		Enabled3, T = UseConversationSearchListPropsModule(JoinResult.filterText, IsIsShowingFilterBox, UseLocalUserIdResult, UseIsGroupChatEnabledModuleResult, JoinResult.navigateToConversation, if FFlagAppChatSearchSendPlacementModule then UseChatPlacementContextResult.chatPlacement else nil)
	end
	if FFlagAppChatSearchSessionTelemetryModule then
		local HasS = JoinResult.isShowingFilterBox == true and (JoinResult.filterText ~= nil and JoinResult.filterText:match("%S") ~= nil)
		
		if FFlagAppChatServerSideConversationSearchModule and FFlagAppChatSkipSearchWhenChatDisabledModule then
			HasS = HasS and UseIsChatEnabledModuleResult
		end
		UseChatSearchSessionModule(HasS, FFlagAppChatServerSideConversationSearchModule)
	end
	local UsePreviousResult = UsePreviousFunction(UseIsChatEnabledModuleResult)
	UseEffectFunction(function()
		-- upvalues: NewResult (upval), UsePreviousResult (copy), UseIsChatEnabledModuleResult (copy), UseDispatchResult (copy), FetchConversationsByPageModule (upval)
		NewResult:debug("Comparing previousIsChatEnabled ({}) --> isChatEnabled ({})", UsePreviousResult, UseIsChatEnabledModuleResult)
		
		if UsePreviousResult ~= nil and UsePreviousResult ~= UseIsChatEnabledModuleResult and UseIsChatEnabledModuleResult then
			NewResult:info("Chat has become enabled, fetching conversations")
			UseDispatchResult(FetchConversationsByPageModule())
		end
	end, {
		UseDispatchResult,
		UseIsChatEnabledModuleResult,
		UsePreviousResult
	})
	local UseMemoResult, UseMemoResult2, UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: Items (copy), CryoModule (upval), GetOtherParticipantsModule (upval), UseLocalUserIdResult (copy), UseIsUserPendingModule (upval), ConversationChannelsModule (upval), GetConversationTitleModule (upval), UseIsGroupChatEnabledModuleResult (copy)
		local Count = 0
		local Count1 = 0
		local JoinResults = {}
		
		for _, Item in Items do
			local JoinResult = if Item.otherParticipants == nil then CryoModule.Dictionary.join(Item, {
				otherParticipants = GetOtherParticipantsModule(Item, UseLocalUserIdResult)
			}) else Item
			
			if UseIsUserPendingModule(JoinResult) then
				Count += 1
			end
			if JoinResult.moderationType == ConversationChannelsModule.ModerationType.TrustedComms then
				Count1 += 1
			end
			local ConversationTitleModule = GetConversationTitleModule(JoinResult)
			
			if UseIsGroupChatEnabledModuleResult or JoinResult.conversationType ~= "MultiUserConversation" then
				table.insert(JoinResults, CryoModule.Dictionary.join(JoinResult, { title = ConversationTitleModule }))
			end
		end
		return JoinResults, Count, Count1
	end, {
		Items,
		UseIsGroupChatEnabledModuleResult,
		UseLocalUserIdResult
	})
	local UseTelemetryModuleResult = UseTelemetryModule(ChatLandingTelemetryLayerModule.Context)
	local UseRefResult = ReactModule.useRef(UseTelemetryModuleResult.emit)
	UseRefResult.current = UseTelemetryModuleResult.emit
	
	local function v122(...)
		-- upvalues: UseRefResult (copy)
		UseRefResult.current(...)
	end
	
	local UseSetStateResult = ChatLandingTelemetryStateModule.useSetState()
	UseEffectFunction(function()
		-- upvalues: UseSetStateResult (copy), CryoModule (upval), UseMemoResult (copy), UseMemoResult2 (copy), UseMemoResult3 (copy)
		UseSetStateResult(function(p2)
			-- upvalues: CryoModule (upval), UseMemoResult (upval), UseMemoResult2 (upval), UseMemoResult3 (upval)
			return CryoModule.Dictionary.join(p2, {
				chatLandingListCount = #UseMemoResult,
				pendingConversationCount = UseMemoResult2,
				unfilteredConversationCount = UseMemoResult3
			})
		end)
	end, {
		#UseMemoResult,
		UseMemoResult2,
		UseMemoResult3,
		UseSetStateResult
	})
	UseEffectOnMountFunction(function()
		-- upvalues: UseTelemetryModuleResult (copy), ChatLandingTelemetryEventsModule (upval), UseIsChatEnabledModuleResult (copy)
		UseTelemetryModuleResult.emit(ChatLandingTelemetryEventsModule.ScreenRendered, { isChatEnabled = UseIsChatEnabledModuleResult })
	end)
	local UseLocalizationResult = UseLocalizationFunction({
		chatUnavailableWithUser = "Feature.Chat.Message.ChatUnavailableWithUser",
		networkErrorText = "Feature.Toast.NetworkingError.SomethingIsWrong",
		conversationLoadError = if FFlagAppChatConversationLoadRetryModule then "CommonUI.Messages.Response.PageError" else nil,
		refresh = if FFlagAppChatConversationLoadRetryModule then "CommonUI.Controls.Action.Refresh" else nil
	})
	local UseCallbackResult = UseCallbackFunction(function()
		-- upvalues: PartyPageCarouselExperimentation (upval), HttpService (upval), UseAnalyticsModuleResult (copy), EventNamesModule (upval), UseChatPlacementContextResult (copy), Text (upval), Text1 (upval), UseNavigationResult (copy), EnumScreensModule (upval)
		if PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
			local Guid = HttpService:GenerateGUID(false)
			UseAnalyticsModuleResult.fireAnalyticsEvent(EventNamesModule.ChatLandingPartyQuickStartButtonClicked, {
				clickLocation = UseChatPlacementContextResult.chatPlacement,
				partyAttemptId = Guid,
				placeId = Text,
				universeId = Text1
			})
			UseNavigationResult.navigate(EnumScreensModule.QuickStartSquadInviteFriends, { uuid = Guid })
		end
	end, {
		UseAnalyticsModuleResult,
		UseChatPlacementContextResult,
		UseNavigationResult,
		Text,
		Text1
	})
	local UseCallbackResult1 = UseCallbackFunction(function(p2)
		-- upvalues: PartyPageCarouselExperimentation (upval), UseDispatchResult (copy), CreateConversationModule (upval), UseAnalyticsModuleResult1 (copy), FFlagAppChatPerfTrackingModule (upval), AppChatPerfTrackerModule (upval), UseNavigationResult (copy), EnumScreensModule (upval), ParseCreateConversationErrorsModule (upval), UseLocalizationResult (copy), EventNamesModule (upval), CreateConversationErrorModule (upval)
		if PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
			UseDispatchResult(CreateConversationModule("one_to_one", { p2 }, UseAnalyticsModuleResult1, "navigateToConversationFromSocialCarousel")):andThen(function(Result)
				-- upvalues: FFlagAppChatPerfTrackingModule (upval), AppChatPerfTrackerModule (upval), UseNavigationResult (upval), EnumScreensModule (upval)
				if FFlagAppChatPerfTrackingModule then
					AppChatPerfTrackerModule.start(AppChatPerfTrackerModule.Events.ChatConversationTTI, { conversationId = Result.id })
				end
				UseNavigationResult.navigate(EnumScreensModule.ChatConversation, { conversationId = Result.id })
			end):catch(function(Err)
				-- upvalues: ParseCreateConversationErrorsModule (upval), UseLocalizationResult (upval), UseNavigationResult (upval), EnumScreensModule (upval), UseAnalyticsModuleResult1 (upval), EventNamesModule (upval), CreateConversationErrorModule (upval)
				local ChatUnavailableWithUser = if ParseCreateConversationErrorsModule(Err) == "participant_chat_disabled" then UseLocalizationResult.chatUnavailableWithUser else UseLocalizationResult.networkErrorText
				UseNavigationResult.navigate(EnumScreensModule.RoactChatToast, {
					toastProps = { toastContent = { toastTitle = ChatUnavailableWithUser } }
				})
				
				if UseAnalyticsModuleResult1 then
					UseAnalyticsModuleResult1.fireAnalyticsEvent(EventNamesModule.NewConversationCreated, {
						createConversationResult = CreateConversationErrorModule.FetchConversationError
					})
				end
			end)
		end
	end, {
		UseDispatchResult,
		UseLocalizationResult,
		ParseCreateConversationErrorsModule,
		UseNavigationResult,
		UseAnalyticsModuleResult1
	})
	local IsEmpty = CryoModule.isEmpty(UseMemoResult)
	local IsNotDone: boolean = UseChatSettingsRetrievalStatusModule() ~= "Done" or (IsEmpty and IsIsFetchingConversations or IsEmpty and Enabled)
	local Flag = false
	local Flag1 = false
	local Flag2 = false
	local UseIsExternalNavigationAvailableModuleResult = UseIsExternalNavigationAvailableModule({
		EnumScreensModule.AddFriends,
		EnumScreensModule.PrivacySettings,
		EnumScreensModule.Groups
	})
	local ScrollAwayEnabled = FFlagAppIaScrollAway and (not UseIsInExperienceModuleResult and AppNavBarModule.getScrollAwayEnabled())
	local UseCanAccessPartyModuleResult = UseCanAccessPartyModule()
	local UseCanAccessPartyModuleResult1 = SquadQuickStartExperimentation.getPartyQuickStartChangesEnabled() and UseCanAccessPartyModuleResult
	local IsNotDone1 = IsNotDone
	
	if FFlagAppChatConversationLoadRetryModule and UseIsChatEnabledModuleResult and not Enabled3 and IsEmpty then
		IsNotDone1 = IsNotDone1 or Enabled1
	end
	local Element = nil
	if IsNotDone1 then
		Element = ReactModule.createElement(ChatLoadingContainerModule, {
			cellWidth = 375,
			topBarHeight = JoinResult.topBarHeight,
			pageHeaderText = JoinResult.pageHeaderText,
			cellHeight = NewSize,
			topPadding = if FFlagAppIaScrollAway and ScrollAwayEnabled then JoinResult.topBarHeight else nil,
			pageBackgroundTransparency = if HasUseThemeBackgroundResult then 1 else nil
		})
		Flag = true
	elseif FFlagAppChatConversationLoadRetryModule and UseIsChatEnabledModuleResult and not Enabled3 and IsEmpty and UseIsAppLoadedModuleResult and not IsIsFetchingConversations and Enabled2 then
		Element = ReactModule.createElement(FoundationModule.Empty, {
			text = UseLocalizationResult.conversationLoadError,
			button = {
				text = UseLocalizationResult.refresh,
				onActivated = JoinResult.onRetryConversations
			}
		})
		Flag = true
	elseif UseIsChatEnabledModuleResult and (Enabled3 or not IsEmpty or not UseIsAppLoadedModuleResult or IsIsFetchingConversations) then
		Flag = true
		Flag1 = true
		Flag2 = true
		Element = ReactModule.createElement(ConversationListWithTopBarModule, CryoModule.Dictionary.join(JoinResult, {
			filterText = JoinResult.isShowingFilterBox and JoinResult.filterText or nil,
			key = `conversationListWithTopBar{JoinResult.filterText}`,
			itemList = UseMemoResult,
			appLoaded = UseIsAppLoadedModuleResult,
			localUserId = UseLocalUserIdResult,
			conversationsIsFetching = IsIsFetchingConversations,
			oldestConversationIsFetched = IsOldestConversationIsFetched,
			entryHeight = NewSize,
			isInExperience = UseIsInExperienceModuleResult,
			isWideMode = UseAppChatIsWideModeModuleResult,
			navigateToConversationFromUserId = if PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then UseCallbackResult1 else nil,
			navigateToQuickStartSquadInviteFriends = if PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then UseCallbackResult else nil,
			showGroupsLink = UseIsExternalNavigationAvailableModuleResult[EnumScreensModule.Groups],
			canvasTopPadding = if FFlagAppIaScrollAway and ScrollAwayEnabled then JoinResult.topBarHeight else nil,
			pageBackgroundTransparency = if HasUseThemeBackgroundResult then 1 else nil,
			canAccessParty = UseCanAccessPartyModuleResult,
			isPartyQuickStartEnabled = UseCanAccessPartyModuleResult1
		}, T))
	elseif UseIsChatEnabledModuleResult then
		Element = ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = UseStyleResult.Theme.BackgroundDefault.Color,
			BackgroundTransparency = if HasUseThemeBackgroundResult then 1 else UseStyleResult.Tokens.Color.None.Transparency
		}, {
			NoFriendsView = ReactModule.createElement(NoFriendsView, {
				noFriendsHeaderKey = "Feature.Chat.Label.AddFriends",
				noFriendsTextLabelKey = "Feature.Chat.Text.NoFriends",
				addFriendsBtnLabelKey = "Feature.Chat.Label.AddFriends",
				pageRenderReport = function()
					-- upvalues: UseTelemetryModuleResult (copy), ChatLandingTelemetryEventsModule (upval), EmptyStateTypeModule (upval)
					UseTelemetryModuleResult.emit(ChatLandingTelemetryEventsModule.ChatEmptyStateScreenRendered, { emptyStateType = EmptyStateTypeModule.NoFriendsView })
				end,
				openAddFriendsPage = function()
					-- upvalues: UseTelemetryModuleResult (copy), ChatLandingTelemetryEventsModule (upval), NavigateToLuaAppPagesScreenProps (copy), AppPage (upval)
					UseTelemetryModuleResult.emit(ChatLandingTelemetryEventsModule.ChatAddFriendsBtnClicked, {})
					NavigateToLuaAppPagesScreenProps[AppPage.CoHubAddConnections]()
				end,
				addFriendsBtnEnabled = UseIsExternalNavigationAvailableModuleResult[EnumScreensModule.AddFriends]
			})
		})
		Flag = true
	else
		Element = ReactModule.createElement(NoConversationsLandingModule, {
			chatEnabled = UseIsChatEnabledModuleResult,
			privacySettingsEnabled = PrivacySettingsEnabled,
			globalRulesEnabled = GlobalRulesEnabled,
			thirdPartyPrivacySettingsEnabled = ThirdPartyPrivacySettingsEnabled,
			canNavigateToPrivacySettings = UseIsExternalNavigationAvailableModuleResult[EnumScreensModule.PrivacySettings],
			canNavigateToAddFriends = UseIsExternalNavigationAvailableModuleResult[EnumScreensModule.AddFriends],
			onCallToAction = function(p2)
				-- upvalues: JoinResult (copy), UseTelemetryModuleResult (copy), ChatLandingTelemetryEventsModule (upval), NavigateToLuaAppPagesScreenProps (copy), AppPage (upval)
				if p2 == "privacy" then
					JoinResult.navigateToPrivacy()
					
					return
				end
				if p2 == "friends" then
					UseTelemetryModuleResult.emit(ChatLandingTelemetryEventsModule.ChatAddFriendsBtnClicked, {})
					NavigateToLuaAppPagesScreenProps[AppPage.CoHubAddConnections]()
				end
			end,
			fireRenderEvent = function(p2)
				-- upvalues: EmptyStateTypeModule (upval), UseTelemetryModuleResult (copy), ChatLandingTelemetryEventsModule (upval)
				UseTelemetryModuleResult.emit(ChatLandingTelemetryEventsModule.ChatEmptyStateScreenRendered, {
					emptyStateType = if p2 == "friends" then EmptyStateTypeModule.NoFriendsView elseif p2 == "privacy" then EmptyStateTypeModule.ChatSettingsDisabledView elseif p2 == "regional" then EmptyStateTypeModule.ChatUnavailableRegionView else EmptyStateTypeModule.EmptyConversationList
				})
			end
		})
	end
	if FFlagAppIaScrollAway and FFlagEnableScrollAwayContentScrollableFix then
		UseEffectFunction(function()
			-- upvalues: ScrollAwayEnabled (copy), VisibilityControl (upval), Flag2 (ref)
			if ScrollAwayEnabled then
				VisibilityControl.setContentScrollable(Flag2)
			end
		end, { Flag2, ScrollAwayEnabled })
	end
	if GetFFlagChatTabHideGroupsLinkOnVRModule() and IsVRAppBuildFunction() then
		Flag = true
	end
	UseEffectFunction(function()
		-- upvalues: UseIsInExperienceModuleResult (copy), GetTopBarStoreModule (upval), EnumScreensModule (upval), Flag1 (ref)
		if UseIsInExperienceModuleResult then
			GetTopBarStoreModule(false).setScreenTopBar(EnumScreensModule.ChatLanding, { rightHidden = not Flag1 })
		end
	end, { Flag1, UseIsInExperienceModuleResult })
	local Element1 = if not Flag and UseIsExternalNavigationAvailableModuleResult[EnumScreensModule.Groups] then ReactModule.createElement(ReactModule.Fragment, nil, {
		UIPadding = if FFlagAppIaScrollAway and ScrollAwayEnabled then ReactModule.createElement("UIPadding", { PaddingTop = UDim.new(0, JoinResult.topBarHeight) }) else nil,
		groupsLink = ReactModule.createElement(ConversationGroupsEntryContainerModule, { entryHeight = NewSize }),
		chatFrame = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, -NewSize),
			Position = UDim2.new(0, 0, 0, NewSize)
		}, { chatContainer = Element })
	}) else Element
	local UseChatIsVisibleModuleResult = UseChatIsVisibleModule()
	ReactModule.useEffect(function()
		-- upvalues: UseChatIsVisibleModuleResult (copy), v122 (copy), ChatLandingTelemetryEventsModule (upval), UseIsChatEnabledModuleResult (copy), IsNotDone (copy), FFlagAppChatVisibleIsInConversationModule (upval), GetIsInConversationForTelemetryModule (upval), UseNavigationResult (copy)
		if UseChatIsVisibleModuleResult then
			v122(ChatLandingTelemetryEventsModule.AppChatVisible, {
				isChatEnabled = UseIsChatEnabledModuleResult,
				isChatLoading = IsNotDone,
				isInConversation = if FFlagAppChatVisibleIsInConversationModule then GetIsInConversationForTelemetryModule(UseNavigationResult) else nil
			})
		end
	end, {
		UseChatIsVisibleModuleResult,
		UseIsChatEnabledModuleResult,
		IsNotDone
	})
	
	if FFlagAppChatPerfTrackingModule then
		ReactModule.useEffect(function()
			-- upvalues: UseChatIsVisibleModuleResult (copy), IsNotDone1 (ref), UseIsChatEnabledModuleResult (copy), NewResult (upval), UseMemoResult (copy), AppChatPerfTrackerModule (upval)
			if not UseChatIsVisibleModuleResult then return end
			local UseIsChatEnabledModuleResult1 = not IsNotDone1 and UseIsChatEnabledModuleResult
			NewResult:debug("TTI Ready Check (ChatLanding): isLoading={}, isChatEnabled={}, itemCount={}, ready={}", IsNotDone1, UseIsChatEnabledModuleResult, #UseMemoResult, UseIsChatEnabledModuleResult1)
			
			if UseIsChatEnabledModuleResult1 and AppChatPerfTrackerModule.isActive(AppChatPerfTrackerModule.Events.ChatLandingTTI) then
				AppChatPerfTrackerModule.finish(AppChatPerfTrackerModule.Events.ChatLandingTTI, { numElementsRendered = #UseMemoResult })
			end
		end, {
			UseChatIsVisibleModuleResult,
			IsNotDone1,
			UseIsChatEnabledModuleResult,
			#UseMemoResult
		})
		
		if FFlagSignalsNavDeferProjection then
			local Current = {
				isInteractive = not IsNotDone1 and UseIsChatEnabledModuleResult,
				numElementsRendered = #UseMemoResult
			}
			local UseRefResult2 = ReactModule.useRef(Current)
			
			if UseChatIsVisibleModuleResult then
				UseRefResult2.current = Current
			end
			UseSignalsEffect(IsChatVisible, function(p2)
				-- upvalues: UseRefResult2 (copy), AppChatPerfTrackerModule (upval), finishChatLandingTTIIfReady (upval)
				if p2 then
					local Current = UseRefResult2.current
					local NumElementsRendered = Current.numElementsRendered
					finishChatLandingTTIIfReady(Current.isInteractive, NumElementsRendered)
				end
			end)
		end
	end
	local UseRefResult1 = ReactModule.useRef({
		isChatEnabled = UseIsChatEnabledModuleResult,
		isChatLoading = IsNotDone
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), UseIsChatEnabledModuleResult (copy), IsNotDone (copy)
		UseRefResult1.current = {
			isChatEnabled = UseIsChatEnabledModuleResult,
			isChatLoading = IsNotDone
		}
	end, { UseIsChatEnabledModuleResult, IsNotDone })
	UseEffectFunction(function()
		-- upvalues: UseChatIsVisibleModuleResult (copy), v122 (copy), ChatLandingTelemetryEventsModule (upval), UseRefResult1 (copy)
		return function()
			-- upvalues: UseChatIsVisibleModuleResult (upval), v122 (upval), ChatLandingTelemetryEventsModule (upval), UseRefResult1 (upval)
			if UseChatIsVisibleModuleResult then
				v122(ChatLandingTelemetryEventsModule.AppChatClosed, UseRefResult1.current)
			end
		end
	end, { UseChatIsVisibleModuleResult })
	
	if not FFlagSignalsNavP3hMisc then
		return Element1
	end
	local UseRefResult3 = ReactModule.useRef(nil)
	
	if UseChatIsVisibleModuleResult or UseRefResult3.current == nil then
		UseRefResult3.current = Element1
	end
	return UseRefResult3.current
end

local function paginatorParameters()
	return { pageSize = 30 }
end

local v1 = ComposeFunction(RoactRoduxModule.connect(nil, MapDispatchToPropsModule), RoactPaginator.connect(paginatorParameters))(ChatLandingContainer)
local v2 = ComposeFunction(RoactRoduxModule.connect(nil, MapDispatchToPropsModule), RoactPaginator.connect(paginatorParameters))(function(p2)
	-- upvalues: RoactPaginator (copy), ReactModule (copy)
	local v3 = p2[RoactPaginator.loadNext]
	local v4 = p2[RoactPaginator.loadPrevious]
	local OnPaginatorReadyFunction = p2.onPaginatorReady
	ReactModule.useLayoutEffect(function()
		-- upvalues: OnPaginatorReadyFunction (copy), RoactPaginator (upval), v3 (copy), v4 (copy)
		OnPaginatorReadyFunction({
			[RoactPaginator.loadNext] = v3,
			[RoactPaginator.loadPrevious] = v4
		})
	end, { v3, v4, OnPaginatorReadyFunction })
	
	return nil
end)
local v3 = RoactRoduxModule.connect(nil, MapDispatchToPropsModule)(ChatLandingContainer)

local function ChatLandingContainerWithRetry(p2)
	-- upvalues: ReactModule (copy), UseCallbackFunction (copy), RoactPaginator (copy), v2 (copy), v3 (copy), CryoModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseRefResult = ReactModule.useRef({})
	local UseCallbackResult = UseCallbackFunction(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(A: number): number
			return A + 1
		end)
	end, {})
	local UseCallbackResult1 = UseCallbackFunction(function(Current)
		-- upvalues: UseRefResult (copy)
		UseRefResult.current = Current
	end, {})
	local UseCallbackResult2 = UseCallbackFunction(function(...)
		-- upvalues: UseRefResult (copy), RoactPaginator (upval)
		local CurrentEntry = UseRefResult.current[RoactPaginator.loadNext]
		
		if CurrentEntry then
			return CurrentEntry(...)
		else
			return nil
		end
	end, {})
	local UseCallbackResult3 = UseCallbackFunction(function(...)
		-- upvalues: UseRefResult (copy), RoactPaginator (upval)
		local CurrentEntry = UseRefResult.current[RoactPaginator.loadPrevious]
		
		if CurrentEntry then
			return CurrentEntry(...)
		else
			return nil
		end
	end, {})
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Paginator = ReactModule.createElement(v2, {
			key = UseStateResult,
			onPaginatorReady = UseCallbackResult1
		}),
		Landing = ReactModule.createElement(v3, CryoModule.Dictionary.join(p2, {
			[RoactPaginator.loadNext] = UseCallbackResult2,
			[RoactPaginator.loadPrevious] = UseCallbackResult3,
			onRetryConversations = UseCallbackResult
		}))
	})
end

return if FFlagAppChatConversationLoadRetryModule then ChatLandingContainerWithRetry else v1