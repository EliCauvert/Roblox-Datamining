-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 27.0ms ]]

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local ReactOtterModule = require(Parent.ReactOtter)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local PromiseModule = require(Parent.Promise)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local AppChatModule = require(Parent.AppChat)
local UseConversationSearchModule = require(Parent.AppChat.useConversationSearch)
local ChatPlacementContextModule = require(Parent.AppChat.ChatPlacementContext)
local ConversationListTrailingItemsModule = require(Parent.AppChat.ConversationListTrailingItems)
local SearchIntroducedConversationIdsModule = require(Parent.AppChat.searchIntroducedConversationIds)
local FFlagFriendsChatServerSideConversationSearchModule = require(FriendsChat.Flags.FFlagFriendsChatServerSideConversationSearch)
local FFlagFriendsChatUseViewRecyclerConversationListModule = require(FriendsChat.Flags.FFlagFriendsChatUseViewRecyclerConversationList)
local FFlagFriendsChatConversationListFocusNav = require(Parent.SharedFlags).FFlagFriendsChatConversationListFocusNav
local FFlagExpChatTabShortcutNav = require(Parent.SharedFlags).FFlagExpChatTabShortcutNav
local BidirectionalFlatList = require(Parent.VirtualizedList).BidirectionalFlatList
local UseChatPlatformModule = require(Parent.ExpChatIntegration.useChatPlatform)
local UseChatInputBarSettingsModule = require(Parent.ExpChatIntegration.useChatInputBarSettings)
local UseInterpolatedClientSettingsModule = require(Parent.ExpChatIntegration.useInterpolatedClientSettings)
local UseChatWindowSettingsModule = require(Parent.ExpChatIntegration.useChatWindowSettings)
local UseFocusConversationListModule = require(script.Parent.useFocusConversationList)
local GetConversationRowHeightModule = require(script.Parent.getConversationRowHeight)
local ResolveListStateModule = require(script.Parent.resolveListState)
local UseConversationListPaginationModule = require(script.Parent.useConversationListPagination)
local UseChatWindowReportModule = require(script.Parent.Parent.Utils.useChatWindowReport)
local LayoutConstantsModule = require(FriendsChat.LayoutConstants)
local UseChatSearchSessionModule = require(Parent.AppChat.useChatSearchSession)
local UseChatSearchResultsTelemetryModule = require(Parent.AppChat.useChatSearchResultsTelemetry)
local FFlagAppChatSearchSessionTelemetryModule = require(Parent.AppChat.FFlagAppChatSearchSessionTelemetry)
local FFlagAppChatSearchSendPlacementModule = require(Parent.AppChat.FFlagAppChatSearchSendPlacement)
local UseFriendsChatLandingTelemetryModule = require(script.Parent.Parent.Telemetry.ChatLanding.useFriendsChatLandingTelemetry)
local GetLandingEmptyStateTypeModule = require(script.Parent.Parent.Telemetry.ChatLanding.getLandingEmptyStateType)
local UseSuggestedUsersImpressionTelemetryModule = require(script.Parent.Parent.Telemetry.ChatLanding.useSuggestedUsersImpressionTelemetry)
local UseSuggestedUserItemsModule = require(script.Parent.SuggestedUsers.useSuggestedUserItems)
local RenderSuggestedUserModule = require(script.Parent.SuggestedUsers.renderSuggestedUser)
local ShouldHideSearchBarModule = require(script.Parent.shouldHideSearchBar)
local UseIsUnderFriendCountThresholdModule = require(script.Parent.SuggestedUsers.useIsUnderFriendCountThreshold)
local FFlagFriendsChatSuggestedUsersModule = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsers)
local FFlagFriendsChatSuggestedUsersImpressionTelemetryModule = require(FriendsChat.Flags.FFlagFriendsChatSuggestedUsersImpressionTelemetry)
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local Icon = FoundationModule.Icon
local IconButton = FoundationModule.IconButton
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local InputSize = FoundationModule.Enums.InputSize
local Text = FoundationModule.Text
local View = FoundationModule.View
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local UseTextSizeOffsetFunction = FoundationModule.Hooks.useTextSizeOffset
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ConversationListViewRecycler = AppChatModule.Components.ChatLanding.ConversationListViewRecycler
local ConversationRow = AppChatModule.Components.ChatLanding.ConversationRow
local GetConversationTitleFunction = require(script.Parent.ExpChatConversationListAdapter).getConversationTitle
local UseConversationListFunction = AppChatModule.Hooks.useConversationList
local FriendsChatConversationListAutoscrollToTopThreshold = game:DefineFastInt("FriendsChatConversationListAutoscrollToTopThreshold", 33)
local FriendsChatConversationListInitialNumToRender = game:DefineFastInt("FriendsChatConversationListInitialNumToRender", 8)
local FriendsChatConversationListPaginationThresholdRows = game:DefineFastInt("FriendsChatConversationListPaginationThresholdRows", 10)
local FriendsChatConversationListScrollbarThickness = game:DefineFastInt("FriendsChatConversationListScrollbarThickness", 8)
local FriendsChatConversationListWindowSize = game:DefineFastInt("FriendsChatConversationListWindowSize", 2)
local FFlagFriendsChatScaleConversationRowHeightModule = require(FriendsChat.Flags.FFlagFriendsChatScaleConversationRowHeight)
local FFlagFriendsChatLandingTelemetryFieldsModule = require(FriendsChat.Flags.FFlagFriendsChatLandingTelemetryFields)
local NoFFlagFriendsChatUseViewRecyclerConversationListModule = not FFlagFriendsChatUseViewRecyclerConversationListModule
local FriendsChatConversationListScrollbarIdleHideMsRatio = game:DefineFastInt("FriendsChatConversationListScrollbarIdleHideMs", 1500) / 1000
local Config = {
	dampingRatio = 1,
	frequency = 2,
	restingVelocityLimit = 0.1,
	restingPositionLimit = 0.1
}
local Config1 = {
	NoFriends = "Feature.Chat.Text.NoFriends",
	SearchPlaceholder = "CommonUI.Controls.Action.Search",
	Loading = "Feature.Chat.Label.Loading",
	NoChatFound = "Feature.Chat.Label.NoChatFound",
	SomethingWentWrong = "CommonUI.Messages.Response.SomethingWentWrong"
}

local function getColorStyle(p1, Transparency)
	return { Color3 = p1, Transparency = Transparency }
end

local function getTransparencyOrBindingValue(p1, p2)
	-- upvalues: ReactIsModule (copy)
	if ReactIsModule.isBinding(p2) then
		return p2:map(function(Alpha): number
			-- upvalues: p1 (copy)
			return p1 + Alpha * (1 - p1)
		end)
	else
		return p2
	end
end

local function getTextTransparency(p1, p2)
	-- upvalues: ReactIsModule (copy)
	if ReactIsModule.isBinding(p1) then
		return p1:map(function(Alpha): number
			-- upvalues: p2 (copy)
			return p2 + Alpha * (1 - p2)
		end)
	else
		return p2
	end
end

local function mergeTransparency(Transparency, List)
	-- upvalues: ReactIsModule (copy), ReactModule (copy)
	local List1 = {}
	local Total: number = Transparency
	
	for _, Value in List do
		if ReactIsModule.isBinding(Value) then
			table.insert(List1, Value)
		else
			Total += (Value or 0) * (1 - Total)
		end
	end
	if #List1 == 0 then
		return Total
	else
		return ReactModule.joinBindings(List1):map(function(List): number
			-- upvalues: Total (ref)
			local Total1: number = Total
			
			for _, Value in List do
				Total1 += Value * (1 - Total1)
			end
			return Total1
		end)
	end
end

local function normalizeSearchText(p1): string
	return string.lower(p1 or "")
end

local function containsSearchText(PreviewContent, Pattern): boolean --[[ Line: 182 | Recovered 2 calls inlined by the compiler ]]
	return Pattern == "" or string.find(string.lower(PreviewContent or ""), Pattern, 1, true) ~= nil
end

return ReactModule.memo(function(Frame)
	-- upvalues: UseTokensFunction (copy), FFlagFriendsChatScaleConversationRowHeightModule (copy), UseTextSizeOffsetFunction (copy), UseChatPlatformModule (copy), UseChatWindowSettingsModule (copy), ReactModule (copy), UseLocalizationFunction (copy), Config1 (copy), UseInterpolatedClientSettingsModule (copy), ReactIsModule (copy), mergeTransparency (copy), GetConversationRowHeightModule (copy), UseChatInputBarSettingsModule (copy), LayoutConstantsModule (copy), FFlagExpChatTabShortcutNav (copy), FoundationModule (copy), UseConversationListFunction (copy), UseConversationListPaginationModule (copy), FFlagFriendsChatServerSideConversationSearchModule (copy), GetConversationTitleFunction (copy), UseConversationSearchModule (copy), FFlagAppChatSearchSendPlacementModule (copy), ChatPlacementContextModule (copy), FFlagAppChatSearchSessionTelemetryModule (copy), UseChatSearchResultsTelemetryModule (copy), ResolveListStateModule (copy), FFlagFriendsChatLandingTelemetryFieldsModule (copy), GetLandingEmptyStateTypeModule (copy), UseChatSearchSessionModule (copy), UseFriendsChatLandingTelemetryModule (copy), FFlagFriendsChatSuggestedUsersModule (copy), UseSuggestedUserItemsModule (copy), ConversationListTrailingItemsModule (copy), FFlagFriendsChatSuggestedUsersImpressionTelemetryModule (copy), UseSuggestedUsersImpressionTelemetryModule (copy), UseIsUnderFriendCountThresholdModule (copy), ShouldHideSearchBarModule (copy), SearchIntroducedConversationIdsModule (copy), RenderSuggestedUserModule (copy), UseChatWindowReportModule (copy), NoFFlagFriendsChatUseViewRecyclerConversationListModule (copy), ReactOtterModule (copy), FriendsChatConversationListScrollbarIdleHideMsRatio (copy), Config (copy), FFlagFriendsChatConversationListFocusNav (copy), UseFocusConversationListModule (copy), ConversationRow (copy), PromiseModule (copy), FFlagFriendsChatUseViewRecyclerConversationListModule (copy), ConversationListViewRecycler (copy), FriendsChatConversationListScrollbarThickness (copy), BidirectionalFlatList (copy), FriendsChatConversationListWindowSize (copy), FriendsChatConversationListInitialNumToRender (copy), FriendsChatConversationListPaginationThresholdRows (copy), FriendsChatConversationListAutoscrollToTopThreshold (copy), View (copy), Icon (copy), IconName (copy), IconSize (copy), NormalizeFontFaceFunction (copy), Text (copy), IconButton (copy), InputSize (copy), ButtonVariant (copy), containsSearchText (copy)
	local UseTokensResult = UseTokensFunction()
	local UseTextSizeOffsetResult = if FFlagFriendsChatScaleConversationRowHeightModule then UseTextSizeOffsetFunction() else nil
	local GetTransparencyStoreFunction = UseChatPlatformModule().getTransparencyStore
	local UseChatWindowSettingsModuleResult = UseChatWindowSettingsModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseChatWindowSettingsModuleResult (copy)
		return {
			BackgroundColor3 = UseChatWindowSettingsModuleResult.ChatWindowBackgroundColor3,
			BackgroundTransparency = UseChatWindowSettingsModuleResult.ChatWindowBackgroundTransparency
		}
	end, { UseChatWindowSettingsModuleResult })
	local ChatWindowSettings = Frame.chatWindowSettings or UseMemoResult
	local UseLocalizationResult = UseLocalizationFunction(Config1)
	local UseInterpolatedClientSettingsModuleResult = UseInterpolatedClientSettingsModule(ChatWindowSettings)
	local BackgroundTransparency = UseInterpolatedClientSettingsModuleResult.BackgroundTransparency
	local BackgroundColor3 = UseInterpolatedClientSettingsModuleResult.BackgroundColor3 or ChatWindowSettings.BackgroundColor3
	local TransparencyValue = Frame.transparencyValue or UseChatWindowSettingsModuleResult.ChatWindowBackgroundTransparency
	local MapResult = nil
	
	if Frame.transparencyValue == nil then
		MapResult = 0
	elseif ReactIsModule.isBinding(TransparencyValue) then
		local A = 0
		MapResult = TransparencyValue:map(function(Alpha): number
			-- upvalues: A (copy)
			return A + Alpha * (1 - A)
		end)
	else
		MapResult = TransparencyValue
	end
	local TextTransparency = Frame.textTransparency or ReactModule.createBinding(0)
	local MergeTransparencyResult = mergeTransparency(UseTokensResult.Color.Content.Default.Transparency, { TextTransparency, MapResult })
	local MergeTransparencyResult1 = mergeTransparency(UseTokensResult.Color.Content.Emphasis.Transparency, { TextTransparency, MapResult })
	local MergeTransparencyResult2 = mergeTransparency(UseTokensResult.Color.Stroke.Default.Transparency, { MapResult })
	local Size1200 = UseTokensResult.Size.Size_1200
	local ConversationRowHeightModule = GetConversationRowHeightModule(UseTokensResult.Size.Size_1400, UseTextSizeOffsetResult or 0, FFlagFriendsChatScaleConversationRowHeightModule)
	local UseChatInputBarSettingsModuleResult = UseChatInputBarSettingsModule()
	local NewInputBarTopPadding = LayoutConstantsModule.InputBarTopPadding + LayoutConstantsModule.InputBarBottomPadding + LayoutConstantsModule.InputBarTextVerticalPadding + ((if Frame.isSpatialUIEnabled and UseChatInputBarSettingsModuleResult and UseChatInputBarSettingsModuleResult.SpatialPanelTextSize then UseChatInputBarSettingsModuleResult.SpatialPanelTextSize elseif UseChatInputBarSettingsModuleResult then UseChatInputBarSettingsModuleResult.TextSize else UseTokensResult.Typography.CaptionMedium.FontSize) or UseTokensResult.Typography.CaptionMedium.FontSize)
	local UseStateResult, UseStateResult2 = ReactModule.useState("")
	local UseCursorResult = if FFlagExpChatTabShortcutNav then FoundationModule.Hooks.useCursor(FoundationModule.Enums.CursorType.RoundedRect) else nil
	local UseRefResult = ReactModule.useRef(nil)
	local IsVisible = Frame.visible ~= false
	local UseConversationListResult = UseConversationListFunction(IsVisible)
	local UseConversationListPaginationModuleResult = UseConversationListPaginationModule(IsVisible, UseConversationListResult.listStatus)
	local ListStatus = UseConversationListResult.listStatus
	local Items = UseConversationListResult.items
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: FFlagFriendsChatServerSideConversationSearchModule (upval), Items (copy), UseStateResult (copy), GetConversationTitleFunction (upval), containsSearchText (upval)
		if FFlagFriendsChatServerSideConversationSearchModule then
			return Items
		end
		local Lowered = string.lower(UseStateResult or "")
		local List = {}
		
		for _, Item in Items do
			local ConversationTitle = GetConversationTitleFunction(Item) or (Item.title or Item.titleForViewer)
			local PreviewContent = Item.previewContent
			
			if containsSearchText(ConversationTitle, Lowered) or containsSearchText(PreviewContent, Lowered) then
				table.insert(List, Item)
			end
		end
		return List
	end, { Items, UseStateResult })
	local v1 = nil
	
	if FFlagFriendsChatServerSideConversationSearchModule then
		local UseConversationSearchModuleResult = UseConversationSearchModule(UseStateResult, IsVisible, if FFlagAppChatSearchSendPlacementModule then ChatPlacementContextModule.Enum.InExperienceFriendsTab else nil)
		v1 = UseConversationSearchModuleResult
		
		if FFlagAppChatSearchSessionTelemetryModule then
			UseChatSearchResultsTelemetryModule(UseConversationSearchModuleResult)
		end
	end
	local v2 = if v1 == nil or not v1.isActive then nil else v1
	local ResolveListStateModuleResult = ResolveListStateModule({
		items = if FFlagFriendsChatServerSideConversationSearchModule then Items else UseMemoResult1,
		totalCount = #Items,
		isFetching = ListStatus.isFetchingConversations == true,
		hasError = ListStatus.error ~= nil,
		hasFetchedInitialPage = ListStatus.hasFetchedInitialPage == true,
		isFetchingNextPage = ListStatus.isFetchingNextPage == true,
		oldestConversationIsFetched = ListStatus.oldestConversationIsFetched == true or ListStatus.isExhausted == true,
		loadNext = UseConversationListPaginationModuleResult.loadNext
	}, v2)
	local Items1 = ResolveListStateModuleResult.items
	local ShouldOfferRetry = ResolveListStateModuleResult.shouldOfferRetry
	local IsNotUseStateResultMatch = UseStateResult ~= ""
	local IsNotUseStateResultMatch1: boolean = if FFlagFriendsChatServerSideConversationSearchModule then v2 ~= nil else IsNotUseStateResultMatch
	local LandingEmptyStateTypeModule = if FFlagFriendsChatLandingTelemetryFieldsModule then GetLandingEmptyStateTypeModule(ResolveListStateModuleResult, IsNotUseStateResultMatch) else nil
	
	if FFlagAppChatSearchSessionTelemetryModule then
		UseChatSearchSessionModule(IsNotUseStateResultMatch1 and Frame.visible ~= false, FFlagFriendsChatServerSideConversationSearchModule)
	end
	local UseFriendsChatLandingTelemetryModuleResult = UseFriendsChatLandingTelemetryModule({
		conversations = Items,
		displayedConversations = Items1,
		isFiltered = IsNotUseStateResultMatch1,
		emptyStateType = LandingEmptyStateTypeModule
	})
	local Data = {
		searchPlaceholder = UseLocalizationResult.SearchPlaceholder,
		loadingConversations = UseLocalizationResult.Loading,
		loadConversationsError = UseLocalizationResult.SomethingWentWrong,
		noLoadedConversationsFound = UseLocalizationResult.NoChatFound,
		noFriends = UseLocalizationResult.NoFriends
	}
	local LoadingConversations = if ResolveListStateModuleResult.isInitialLoading then Data.loadingConversations elseif ResolveListStateModuleResult.shouldShowBlockingError then Data.loadConversationsError elseif ResolveListStateModuleResult.shouldShowEmptyState then if ResolveListStateModuleResult.hasNoFriends then if FFlagFriendsChatSuggestedUsersModule then nil else Data.noFriends else Data.noLoadedConversationsFound else nil
	local UseMemoResult2 = nil
	local HasNewFriend = nil
	local v3 = nil
	
	if FFlagFriendsChatSuggestedUsersModule then
		local UseSuggestedUserItemsModuleResult = UseSuggestedUserItemsModule({
			isSearchActive = IsNotUseStateResultMatch1,
			hasFetchedAllConversations = ResolveListStateModuleResult.oldestConversationIsFetched == true
		})
		local Items2 = UseSuggestedUserItemsModuleResult.items
		HasNewFriend = UseSuggestedUserItemsModuleResult.hasNewFriend
		UseMemoResult2 = ReactModule.useMemo(function()
			-- upvalues: Items2 (copy), ShouldOfferRetry (copy), LoadingConversations (copy), ConversationListTrailingItemsModule (upval)
			if #Items2 == 0 or ShouldOfferRetry then
				return nil
			elseif LoadingConversations == nil then
				return Items2
			else
				local List = {
					ConversationListTrailingItemsModule.statusText("listStatus", LoadingConversations)
				}
				table.move(Items2, 1, #Items2, 2, List)
				
				return List
			end
		end, { Items2, LoadingConversations, ShouldOfferRetry })
		
		if FFlagFriendsChatSuggestedUsersImpressionTelemetryModule then
			v3 = UseSuggestedUsersImpressionTelemetryModule(UseMemoResult2)
		end
	end
	local HasLoadingConversations: boolean = UseMemoResult2 ~= nil and LoadingConversations ~= nil
	local ShouldHideSearchBarModule1 = nil
	local Callback = nil
	
	if FFlagFriendsChatSuggestedUsersModule then
		local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
		Callback = UseStateResult2_1
		ShouldHideSearchBarModule1 = ShouldHideSearchBarModule({
			isUnderFriendCountThreshold = UseIsUnderFriendCountThresholdModule(),
			hasSearchText = IsNotUseStateResultMatch,
			isSearchBoxFocused = UseStateResult1
		})
	end
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: Frame (copy), FFlagFriendsChatServerSideConversationSearchModule (upval), SearchIntroducedConversationIdsModule (upval)
		if Frame.onConversationActivated == nil or p1 == nil or p1.id == nil then return end
		if FFlagFriendsChatServerSideConversationSearchModule then
			SearchIntroducedConversationIdsModule.remove(p1.id)
		end
		Frame.onConversationActivated(p1.id)
	end, { Frame.onConversationActivated })
	local UseResult1 = if FFlagFriendsChatSuggestedUsersModule then ReactModule.useCallback(function(p1)
		-- upvalues: RenderSuggestedUserModule (upval), Frame (copy), v3 (ref)
		return RenderSuggestedUserModule(p1, Frame.onConversationActivated, v3)
	end, { Frame.onConversationActivated, v3 }) else nil
	local UseChatWindowReportModuleResult = UseChatWindowReportModule(Frame.onAbsoluteSizeChanged)
	local UseChatWindowReportModuleResult1 = UseChatWindowReportModule(Frame.onAbsolutePositionChanged)
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: Callback (ref), UseFriendsChatLandingTelemetryModuleResult (copy), GetTransparencyStoreFunction (copy)
		if Callback then
			Callback(true)
		end
		UseFriendsChatLandingTelemetryModuleResult.fireSearchActivatedEvent()
		GetTransparencyStoreFunction(false).setTextboxFocus()
	end, {
		GetTransparencyStoreFunction,
		UseFriendsChatLandingTelemetryModuleResult.fireSearchActivatedEvent,
		Callback
	})
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: Callback (ref), GetTransparencyStoreFunction (copy)
		if Callback then
			Callback(false)
		end
		GetTransparencyStoreFunction(false).clearTextboxFocus()
	end, { GetTransparencyStoreFunction, Callback })
	ReactModule.useEffect(function()
		-- upvalues: GetTransparencyStoreFunction (copy)
		return function()
			-- upvalues: GetTransparencyStoreFunction (upval)
			GetTransparencyStoreFunction(false).clearTextboxFocus()
		end
	end, { GetTransparencyStoreFunction })
	local v4 = nil
	local Callback1 = nil
	
	if NoFFlagFriendsChatUseViewRecyclerConversationListModule then
		local UseRefResult1 = ReactModule.useRef(nil)
		local UseAnimatedBindingResult2 = nil
		v4, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(1)
		Callback1 = ReactModule.useCallback(function()
			-- upvalues: UseRefResult1 (copy), UseAnimatedBindingResult2 (ref), ReactOtterModule (upval), FriendsChatConversationListScrollbarIdleHideMsRatio (upval), Config (upval)
			if UseRefResult1.current ~= nil then
				pcall(task.cancel, UseRefResult1.current)
				UseRefResult1.current = nil
			end
			UseAnimatedBindingResult2(ReactOtterModule.instant(0))
			UseRefResult1.current = task.delay(FriendsChatConversationListScrollbarIdleHideMsRatio, function()
				-- upvalues: UseRefResult1 (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), Config (upval)
				UseRefResult1.current = nil
				UseAnimatedBindingResult2((ReactOtterModule.spring(1, Config)))
			end)
		end, { UseAnimatedBindingResult2 })
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult1 (copy)
			return function()
				-- upvalues: UseRefResult1 (upval)
				if UseRefResult1.current ~= nil then
					pcall(task.cancel, UseRefResult1.current)
					UseRefResult1.current = nil
				end
			end
		end, {})
	end
	local UseResult4 = ReactModule.useCallback(function(_)
		-- upvalues: NoFFlagFriendsChatUseViewRecyclerConversationListModule (upval), Callback1 (ref), GetTransparencyStoreFunction (copy)
		if NoFFlagFriendsChatUseViewRecyclerConversationListModule then
			Callback1()
		end
		GetTransparencyStoreFunction(false).resetAllTransparency()
	end, {
		GetTransparencyStoreFunction,
		if NoFFlagFriendsChatUseViewRecyclerConversationListModule then Callback1 else nil
	})
	local Text1 = if FFlagFriendsChatConversationListFocusNav and Items1[1] ~= nil then tostring(Items1[1].id) else nil
	local UseFocusConversationListModuleResult, UseFocusConversationListModuleResult2, UseFocusConversationListModuleResult3 = UseFocusConversationListModule(GetTransparencyStoreFunction, Text1)
	local UseResult5 = ReactModule.useCallback(function(p1)
		-- upvalues: ReactModule (upval), ConversationRow (upval), ConversationRowHeightModule (copy), UseResult (copy), UseFriendsChatLandingTelemetryModuleResult (copy), Frame (copy), FFlagFriendsChatConversationListFocusNav (upval), Text1 (ref), UseFocusConversationListModuleResult2 (copy)
		local Text = tostring(p1.item.id)
		
		return ReactModule.createElement(ConversationRow, {
			isWideMode = false,
			showBackground = false,
			conversationId = Text,
			entryHeight = ConversationRowHeightModule,
			onActivated = UseResult,
			fireClickEvent = UseFriendsChatLandingTelemetryModuleResult.fireConversationClickedEvent,
			fireImpressionEvent = UseFriendsChatLandingTelemetryModuleResult.fireConversationImpressionEvent,
			localUserId = Frame.localUserId,
			ref = if FFlagFriendsChatConversationListFocusNav and Text == Text1 then UseFocusConversationListModuleResult2 else nil
		})
	end, {
		ConversationRowHeightModule,
		UseFriendsChatLandingTelemetryModuleResult.fireConversationClickedEvent,
		UseFriendsChatLandingTelemetryModuleResult.fireConversationImpressionEvent,
		UseResult, Frame.localUserId, Text1, UseFocusConversationListModuleResult2
	})
	local UseResult6 = ReactModule.useCallback(function(_, Index: number)
		-- upvalues: ConversationRowHeightModule (copy)
		return {
			length = ConversationRowHeightModule,
			offset = ConversationRowHeightModule * (Index - 1),
			index = Index
		}
	end, { ConversationRowHeightModule })
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: ResolveListStateModuleResult (copy)
		ResolveListStateModuleResult.loadNext()
	end, { ResolveListStateModuleResult.loadNext })
	local UseResult8 = ReactModule.useCallback(function(_, p1)
		-- upvalues: UseRefResult (copy), UseResult7 (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil and p1 <= Current.AbsoluteSize.Y then
			UseResult7()
		end
	end, { UseResult7 })
	local UseResult9 = ReactModule.useCallback(function()
		-- upvalues: UseResult7 (copy), PromiseModule (upval)
		UseResult7()
		
		return PromiseModule.resolve()
	end, { UseResult7 })
	local UseResult10 = ReactModule.useCallback(function(p1)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(p1.Text)
	end, {})
	local UseResult11 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2("")
	end, {})
	local IsLoadingNextPage = ResolveListStateModuleResult.isLoadingNextPage
	local OldestConversationIsFetched = ResolveListStateModuleResult.oldestConversationIsFetched
	local ListKey = if FFlagFriendsChatServerSideConversationSearchModule then ResolveListStateModuleResult.listKey else nil
	local Element = if FFlagFriendsChatUseViewRecyclerConversationListModule then ReactModule.createElement(ConversationListViewRecycler, {
		isWideMode = false,
		showScrollbarOnScroll = true,
		showHeaderEntries = false,
		shouldLogHeaderEntryExposures = false,
		shouldLogPerfExposure = false,
		key = ListKey,
		Size = UDim2.fromScale(1, 1),
		entryHeight = ConversationRowHeightModule,
		itemList = Items1,
		loadNext = UseResult7,
		isLoadingNext = IsLoadingNextPage,
		oldestConversationIsFetched = OldestConversationIsFetched,
		scrollbarThickness = FriendsChatConversationListScrollbarThickness,
		onScrollUpdate = UseResult4,
		rowProps = { showBackground = false, localUserId = Frame.localUserId },
		localUserId = Frame.localUserId,
		handleRef = UseFocusConversationListModuleResult3,
		onActivated = UseResult,
		fireConversationClickedEvent = UseFriendsChatLandingTelemetryModuleResult.fireConversationClickedEvent,
		fireConversationImpressionEvent = UseFriendsChatLandingTelemetryModuleResult.fireConversationImpressionEvent,
		trailingItems = UseMemoResult2,
		renderSuggestedUser = UseResult1,
		holdScrollPositionOnChange = HasNewFriend
	}) else ReactModule.createElement(BidirectionalFlatList, {
		enableAutoscrollToTop = true,
		key = ListKey,
		data = Items1,
		renderItem = UseResult5,
		getItemLayout = UseResult6,
		keyExtractor = function(p1): string
			return (tostring(p1.id))
		end,
		compareItemData = function(p1, p2): boolean
			return p1.id == p2.id
		end,
		style = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Selectable = false,
			ScrollBarImageTransparency = if NoFFlagFriendsChatUseViewRecyclerConversationListModule then v4 else nil,
			ScrollBarThickness = FriendsChatConversationListScrollbarThickness
		},
		contentContainerStyle = { BackgroundTransparency = 1, BorderSizePixel = 0 },
		windowSize = FriendsChatConversationListWindowSize,
		initialNumToRender = FriendsChatConversationListInitialNumToRender,
		onScroll = UseResult4,
		onContentSizeChange = UseResult8,
		onEndReached = UseResult9,
		onEndReachedThreshold = ConversationRowHeightModule * FriendsChatConversationListPaginationThresholdRows,
		AutomaticCanvasSize = Enum.AutomaticSize.XY,
		CanvasSize = UDim2.fromScale(0, 0),
		autoscrollToTopThreshold = FriendsChatConversationListAutoscrollToTopThreshold
	})
	local CreateElementFunction2 = ReactModule.createElement
	local Str = "Frame"
	local Map = {
		Name = "chatWindow",
		Active = true,
		BackgroundColor3 = BackgroundColor3,
		BackgroundTransparency = if ReactIsModule.isBinding(TransparencyValue) then TransparencyValue:map(function(Alpha): number
			-- upvalues: BackgroundTransparency (copy)
			return BackgroundTransparency + Alpha * (1 - BackgroundTransparency)
		end) else TransparencyValue,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		LayoutOrder = Frame.LayoutOrder or 1,
		Size = Frame.size or UDim2.new(1, 0, 1, LayoutConstantsModule.PanelTopSpacerHeight + NewInputBarTopPadding + LayoutConstantsModule.PanelBottomCornerRadius),
		Visible = IsVisible,
		ref = UseFocusConversationListModuleResult,
		[ReactModule.Change.AbsoluteSize] = UseChatWindowReportModuleResult,
		[ReactModule.Change.AbsolutePosition] = UseChatWindowReportModuleResult1,
		[ReactModule.Event.MouseEnter] = Frame.onHovered,
		[ReactModule.Event.MouseLeave] = Frame.onUnhovered
	}
	local Data1 = {
		bottomCorner = ReactModule.createElement("UICorner", {
			BottomLeftRadius = UDim.new(0, LayoutConstantsModule.PanelBottomCornerRadius),
			BottomRightRadius = UDim.new(0, LayoutConstantsModule.PanelBottomCornerRadius),
			TopLeftRadius = UDim.new(0, 0),
			TopRightRadius = UDim.new(0, 0)
		}),
		layout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, 0),
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		SearchContainer = ReactModule.createElement(View, {
			Name = "SearchContainer",
			tag = "padding-small",
			BorderSizePixel = 0,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 0, Size1200),
			Visible = not ShouldHideSearchBarModule1
		}, {
			SearchContent = ReactModule.createElement("Frame", {
				Name = "SearchContent",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Position = UDim2.fromOffset(-1, -1),
				Size = UDim2.new(1, 2, 1, 2)
			}, {
				SearchField = ReactModule.createElement(View, {
					Name = "SearchField",
					tag = "row align-y-center items-center gap-small padding-x-medium radius-circle clip",
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(1, 1),
					Size = UDim2.new(1, -2, 0, UseTokensResult.Size.Size_800),
					stroke = {
						Color = UseTokensResult.Color.Stroke.Default.Color3,
						Transparency = MergeTransparencyResult2,
						Thickness = UseTokensResult.Stroke.Standard
					}
				}, {
					SearchIcon = ReactModule.createElement(Icon, {
						LayoutOrder = 1,
						name = IconName.MagnifyingGlass,
						size = IconSize.Small,
						style = {
							Color3 = UseTokensResult.Color.Content.Default.Color3,
							Transparency = MergeTransparencyResult
						}
					}),
					SearchBox = ReactModule.createElement("TextBox", {
						Name = "FriendsChatConversationListSearchBox",
						BackgroundTransparency = 1,
						SelectionImageObject = UseCursorResult,
						ClearTextOnFocus = false,
						ClipsDescendants = true,
						FontFace = NormalizeFontFaceFunction(UseTokensResult.Typography.BodySmall.Font),
						LineHeight = UseTokensResult.Typography.BodySmall.LineHeight,
						LayoutOrder = 2,
						PlaceholderColor3 = UseTokensResult.Color.Content.Muted.Color3,
						PlaceholderText = Data.searchPlaceholder,
						Size = UDim2.new(0, 0, 1, 0),
						Text = UseStateResult,
						TextColor3 = UseTokensResult.Color.Content.Emphasis.Color3,
						TextSize = UseTokensResult.Typography.BodySmall.FontSize,
						TextTransparency = MergeTransparencyResult1,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Center,
						[ReactModule.Event.Focused] = UseResult2,
						[ReactModule.Event.FocusLost] = UseResult3,
						[ReactModule.Change.Text] = UseResult10
					}, {
						Flex = ReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill })
					}),
					ClearButton = if IsNotUseStateResultMatch then ReactModule.createElement(View, {
						Name = "FriendsChatConversationListSearchClear",
						LayoutOrder = 3,
						tag = "auto-xy",
						onActivated = UseResult11
					}, {
						Icon = ReactModule.createElement(Icon, {
							name = IconName.CircleX,
							size = IconSize.Small,
							style = {
								Color3 = UseTokensResult.Color.Content.Default.Color3,
								Transparency = MergeTransparencyResult
							}
						})
					}) else nil
				})
			})
		})
	}
	local CreateElementFunction1 = ReactModule.createElement
	local ListAreaInfo = {
		Name = "ListArea",
		BorderSizePixel = 0,
		LayoutOrder = 2,
		Size = UDim2.new(1, 0, 1, if ShouldHideSearchBarModule1 then 0 else -Size1200)
	}
	local T = {}
	local CreateElementFunction = ReactModule.createElement
	local Str1 = "CanvasGroup"
	local Properties = {
		Name = "ListContent",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		GroupTransparency = MapResult,
		Size = UDim2.fromScale(1, 1)
	}
	local Data2 = {
		ListWrapper = ReactModule.createElement("Frame", {
			Name = "FriendsChatConversationListWrapper",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 1,
			Size = UDim2.fromScale(1, 1),
			ref = UseRefResult
		}, { List = Element })
	}
	local Element1 = nil
	
	if LoadingConversations == nil or HasLoadingConversations then
		Element1 = nil
	else
		local Transparency = UseTokensResult.Color.Content.Default.Transparency
		Element1 = ReactModule.createElement(View, {
			tag = "col align-x-center align-y-center gap-small size-full padding-large",
			BorderSizePixel = 0,
			LayoutOrder = 2
		}, {
			Message = ReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
				Text = LoadingConversations,
				textStyle = {
					Color3 = UseTokensResult.Color.Content.Default.Color3,
					Transparency = if ReactIsModule.isBinding(TextTransparency) then TextTransparency:map(function(Alpha): number
						-- upvalues: Transparency (copy)
						return Transparency + Alpha * (1 - Transparency)
					end) else Transparency
				}
			}),
			Retry = ShouldOfferRetry and ReactModule.createElement(IconButton, {
				icon = IconName.ArrowSpinClockwise,
				onActivated = UseConversationListPaginationModuleResult.retryInitialFetch,
				size = InputSize.Small,
				variant = ButtonVariant.Standard
			}) or nil
		}) or nil
	end
	Data2.Status = Element1
	T.ListContent = CreateElementFunction(Str1, Properties, Data2)
	Data1.ListArea = CreateElementFunction1(View, ListAreaInfo, T)
	
	return (CreateElementFunction2(Str, Map, Data1))
end)