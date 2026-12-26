-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.5ms ]]

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local Dictionary = require(Parent.llama).Dictionary
local List = require(Parent.llama).List
local ExpChatSharedModule = require(Parent.ExpChatShared)
local ConfigModule = require(ExpChat.Config)
local UseInterpolatedClientSettingsModule = require(ExpChat.ClientSettings.useInterpolatedClientSettings)
local GetChatStatusStoreModule = require(ExpChat.Stores.GetChatStatusStore)
local GetMessagesStoreModule = require(ExpChat.Stores.GetMessagesStore)
local GetGlobalChatTooltipStoreModule = require(ExpChat.Stores.GetGlobalChatTooltipStore)
local GetChatTooltipStoreModule = require(ExpChat.Stores.GetChatTooltipStore)
local Ui = script:FindFirstAncestor("UI")
local ScrollingViewModule = require(Ui.ScrollingView)
local TopBannerModule = require(Ui.TopBanner)
local GlobalChatTooltipModule = require(Ui.GlobalChatTooltip)
local IsChatRegionLockedModule = require(ExpChat.isChatRegionLocked)
local ShowChatEnabledUIModule = require(ExpChat.showChatEnabledUI)
local UseUserExperimentFunction = require(Parent.RoactAppExperiment).useUserExperiment
local FStringReportingIXPLayer = require(Parent.SharedFlags).FStringReportingIXPLayer
local GetFFlagEnableChatLineReportingFunction = require(Parent.SharedFlags).GetFFlagEnableChatLineReporting
local GetFFlagMemoizeChatReportingMenuFunction = require(Parent.SharedFlags).GetFFlagMemoizeChatReportingMenu
local GetFFlagChatWindowUseCallbackOptimizationsModule = require(ExpChat.Flags.getFFlagChatWindowUseCallbackOptimizations)
local FFlagExpChatEnableV2ChatWindowModule = require(ExpChat.Flags.FFlagExpChatEnableV2ChatWindow)
local FFlagExpChatPresetChatEnabled = ExpChatSharedModule.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatTopBannerForPresetChatAccessModule = require(ExpChat.Flags.FFlagExpChatTopBannerForPresetChatAccess)
local UseIsARButtonVisibleModule = require(ExpChat.useIsARButtonVisible)
local ExpChatPerfTracker = require(Parent.ChatUIPrimitives).Telemetry.ExpChatPerfTracker
local FFlagExpChatPerfTrackerTabName = require(Parent.ChatUIPrimitives).Flags.FFlagExpChatPerfTrackerTabName
local FFlagExpChatRewriteInlineModule = require(ExpChat.Flags.FFlagExpChatRewriteInline)
local GetFFlagTextChatEnableUniverseChatTabsFunction = ExpChatSharedModule.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatUseUnifiedTooltipStore = ExpChatSharedModule.Flags.FFlagExpChatUseUnifiedTooltipStore
local FFlagExpChatRenderHistoricalMessagesModule = require(ExpChat.Flags.FFlagExpChatRenderHistoricalMessages)
local Data = {
	LayoutOrder = 1,
	showTranslationButton = false,
	size = UDim2.fromScale(1, 1),
	messages = if FFlagExpChatEnableV2ChatWindowModule then nil else {},
	transparencyValue = if GetFFlagMemoizeChatReportingMenuFunction() then ReactModule.createBinding(ConfigModule.ChatWindowBackgroundTransparency) else ConfigModule.ChatWindowBackgroundTransparency,
	textTransparency = ReactModule.createBinding(0),
	mutedUserIds = {},
	verifiedUserIds = {}
}

return (ReactModule.memo(function(p1)
	-- upvalues: Dictionary (copy), Data (copy), UseInterpolatedClientSettingsModule (copy), FFlagExpChatPresetChatEnabled (copy), FFlagExpChatTopBannerForPresetChatAccessModule (copy), UseIsARButtonVisibleModule (copy), GetChatStatusStoreModule (copy), SignalsReactModule (copy), ShowChatEnabledUIModule (copy), FFlagExpChatUseUnifiedTooltipStore (copy), GetChatTooltipStoreModule (copy), GetGlobalChatTooltipStoreModule (copy), ReactModule (copy), GetFFlagMemoizeChatReportingMenuFunction (copy), FFlagExpChatEnableV2ChatWindowModule (copy), GetMessagesStoreModule (copy), List (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), GetFFlagEnableChatLineReportingFunction (copy), UseUserExperimentFunction (copy), FStringReportingIXPLayer (copy), GetFFlagChatWindowUseCallbackOptimizationsModule (copy), FFlagExpChatPerfTrackerTabName (copy), ExpChatPerfTracker (copy), FFlagExpChatRewriteInlineModule (copy), FFlagExpChatRenderHistoricalMessagesModule (copy), ConfigModule (copy), IsChatRegionLockedModule (copy), TopBannerModule (copy), ScrollingViewModule (copy), TextChatService (copy), GlobalChatTooltipModule (copy)
	local JoinResult = Dictionary.join(Data, p1)
	local ChatWindowSettings = JoinResult.chatWindowSettings
	local BackgroundTransparency = UseInterpolatedClientSettingsModule(ChatWindowSettings).BackgroundTransparency
	local BackgroundColor3 = UseInterpolatedClientSettingsModule(ChatWindowSettings).BackgroundColor3
	local UseSignalStateResult = nil
	local ShowChatEnabledUIModuleResult = nil
	
	if FFlagExpChatPresetChatEnabled and FFlagExpChatTopBannerForPresetChatAccessModule then
		ShowChatEnabledUIModuleResult = UseIsARButtonVisibleModule()
	else
		UseSignalStateResult = SignalsReactModule.useSignalState(GetChatStatusStoreModule(false).getChatStatus)
		ShowChatEnabledUIModuleResult = ShowChatEnabledUIModule(UseSignalStateResult)
	end
	local UseSignalStateResult1 = nil
	if FFlagExpChatUseUnifiedTooltipStore then
		local ChatTooltipStoreModule = GetChatTooltipStoreModule(false)
		UseSignalStateResult1 = SignalsReactModule.useSignalState(ChatTooltipStoreModule.getIsEligible("GlobalChatTooltip"))
	else
		local GlobalChatTooltipStoreModule = GetGlobalChatTooltipStoreModule(false)
		UseSignalStateResult1 = SignalsReactModule.useSignalState(GlobalChatTooltipStoreModule.getIsGlobalChatTooltipEligible)
	end
	if FFlagExpChatUseUnifiedTooltipStore then
		local SetIsChatWindowOpenFunction = GetChatTooltipStoreModule(false).setIsChatWindowOpen
		ReactModule.useEffect(function()
			-- upvalues: SetIsChatWindowOpenFunction (copy), JoinResult (copy)
			SetIsChatWindowOpenFunction(JoinResult.visible)
			
			return function()
				-- upvalues: SetIsChatWindowOpenFunction (upval)
				SetIsChatWindowOpenFunction(false)
			end
		end, { JoinResult.visible, SetIsChatWindowOpenFunction })
	end
	local UseResult = nil
	local UseRefResult = nil
	
	if GetFFlagMemoizeChatReportingMenuFunction() and not FFlagExpChatEnableV2ChatWindowModule then
		UseRefResult = ReactModule.useRef(if FFlagExpChatEnableV2ChatWindowModule then nil else JoinResult.messages)
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult (ref), FFlagExpChatEnableV2ChatWindowModule (upval), JoinResult (copy)
			UseRefResult.current = if FFlagExpChatEnableV2ChatWindowModule then nil else JoinResult.messages
		end, {
			if FFlagExpChatEnableV2ChatWindowModule then nil else JoinResult.messages
		})
		UseResult = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (ref)
			return UseRefResult.current
		end, {})
	end
	if FFlagExpChatEnableV2ChatWindowModule then
		UseResult = ReactModule.useCallback(function()
			-- upvalues: GetMessagesStoreModule (upval), JoinResult (copy), List (upval), GetFFlagTextChatEnableUniverseChatTabsFunction (upval)
			local MessagesStoreModule = GetMessagesStoreModule(false)
			local Config = {
				windowMessagesInOrderByTabId = MessagesStoreModule.getWindowMessagesInOrderByTabId(false),
				byMessageId = MessagesStoreModule.getByMessageId(false),
				windowMessagesInOrder = MessagesStoreModule.getWindowMessagesInOrder(false)
			}
			
			if not JoinResult.isChannelBarVisible then
				return List.map(Config.windowMessagesInOrder, function(p2)
					-- upvalues: Config (copy)
					return Config.byMessageId[p2]
				end)
			elseif GetFFlagTextChatEnableUniverseChatTabsFunction() then
				local Name = if JoinResult.targetTextChannel and Config.windowMessagesInOrderByTabId[JoinResult.targetTextChannel.Name] then JoinResult.targetTextChannel.Name else JoinResult.selectedChannelName
				
				if Name then
					return List.map(Config.windowMessagesInOrderByTabId[Name] or {}, function(p2)
						-- upvalues: Config (copy)
						return Config.byMessageId[p2]
					end)
				else
					return {}
				end
			elseif JoinResult.targetTextChannel then
				return List.map(Config.windowMessagesInOrderByTabId[JoinResult.targetTextChannel.Name] or {}, function(p2)
					-- upvalues: Config (copy)
					return Config.byMessageId[p2]
				end)
			else
				return {}
			end
		end, {
			JoinResult.isChannelBarVisible,
			JoinResult.targetTextChannel,
			if GetFFlagTextChatEnableUniverseChatTabsFunction() then JoinResult.selectedChannelName else nil
		})
	end
	local UseUserExperimentResult = if GetFFlagEnableChatLineReportingFunction() then UseUserExperimentFunction({ FStringReportingIXPLayer }, function(p2)
		-- upvalues: FStringReportingIXPLayer (upval)
		return (p2[FStringReportingIXPLayer] or {}).EnableChatLineReporting
	end) else false
	local UseResult1 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: JoinResult (copy)
		if type(p3) == "number" then
			return JoinResult.transparencyValue
		else
			return p3:map(function(Alpha): number
				-- upvalues: p2 (copy)
				return p2 + Alpha * (1 - p2)
			end)
		end
	end, if GetFFlagChatWindowUseCallbackOptimizationsModule() then { JoinResult.transparencyValue } else nil)
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: JoinResult (copy)
		JoinResult.resetTargetChannel()
		local Number: number? = tonumber(p2.userId)
		
		if Number then
			JoinResult.activateWhisperMode(Number)
		end
	end, if GetFFlagChatWindowUseCallbackOptimizationsModule() then {
		JoinResult.resetTargetChannel,
		JoinResult.activateWhisperMode
	} else nil)
	local SelectedChannelName = JoinResult.selectedChannelName or "UNKNOWN_TAB"
	local Data1 = if FFlagExpChatPerfTrackerTabName then { tabName = SelectedChannelName } else nil
	ReactModule.useEffect(function()
		-- upvalues: ExpChatPerfTracker (upval), Data1 (copy)
		ExpChatPerfTracker.finish(ExpChatPerfTracker.Events.ChatWindowMountTTI, {}, Data1)
		
		return function()
			-- upvalues: ExpChatPerfTracker (upval)
			ExpChatPerfTracker.cancelAll()
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: ExpChatPerfTracker (upval), SelectedChannelName (copy), Data1 (copy)
		ExpChatPerfTracker.finish(ExpChatPerfTracker.Events.ChatWindowTabSwitchTTI, { tabId = SelectedChannelName }, Data1)
	end, { SelectedChannelName })
	local Data2 = if FFlagExpChatEnableV2ChatWindowModule then {
		showTranslationButton = JoinResult.showTranslationButton,
		chatWindowSettings = JoinResult.chatWindowSettings,
		textTransparency = JoinResult.textTransparency,
		onTextMessageLabelButtonActivated = UseResult2,
		isSpatialUIEnabled = JoinResult.isSpatialUIEnabled,
		chatWindowTransparencyBindable = if FFlagExpChatRewriteInlineModule then JoinResult.transparencyValue else nil,
		visible = JoinResult.visible,
		selectedChannelName = if GetFFlagTextChatEnableUniverseChatTabsFunction() then JoinResult.selectedChannelName else nil,
		historicalMessageCountSignal = if FFlagExpChatRenderHistoricalMessagesModule then GetMessagesStoreModule(false).getHistoricalWindowMessageCount else nil
	} else {}
	Data2.messageComponentsSignal = JoinResult.messageComponentsSignal
	local MapResult = JoinResult.textTransparency:map(function(p2): boolean
		-- upvalues: ConfigModule (upval)
		return p2 < ConfigModule.ChatWindowMessageHideRootFadeThreshold
	end)
	local Element = if JoinResult.disableLineReporting or IsChatRegionLockedModule() or not ShowChatEnabledUIModuleResult or not UseUserExperimentResult then nil else ReactModule.createElement(TopBannerModule, {
		backgroundColor3 = BackgroundColor3,
		backgroundTransparency = BackgroundTransparency,
		iconTransparency = if GetFFlagMemoizeChatReportingMenuFunction() then JoinResult.transparencyValue else UseResult1(BackgroundTransparency, JoinResult.transparencyValue),
		onFocus = JoinResult.onFocus,
		onUnfocus = JoinResult.onUnfocus,
		getMessages = if GetFFlagMemoizeChatReportingMenuFunction() then UseResult else nil,
		messages = if GetFFlagMemoizeChatReportingMenuFunction() then nil else JoinResult.messages
	})
	local Element1 = ReactModule.createElement(ScrollingViewModule, Dictionary.join({
		size = JoinResult.size,
		isChannelBarVisible = JoinResult.isChannelBarVisible,
		scrollResetKey = JoinResult.scrollResetKey,
		scrollToTopOnReset = JoinResult.scrollToTopOnReset,
		onCanvasPositionChanged = JoinResult.onCanvasPositionChanged,
		contentTopPadding = JoinResult.contentTopPadding
	}, Data2))
	
	return ReactModule.createElement("Frame", {
		BackgroundColor3 = BackgroundColor3,
		BorderSizePixel = 0,
		LayoutOrder = JoinResult.LayoutOrder,
		Size = JoinResult.size,
		Visible = JoinResult.visible,
		BackgroundTransparency = if JoinResult.suppressBackground then 1 else UseResult1(BackgroundTransparency, JoinResult.transparencyValue),
		[ReactModule.Change.AbsoluteSize] = if GetFFlagChatWindowUseCallbackOptimizationsModule() then ReactModule.useCallback(function(p2)
			-- upvalues: TextChatService (upval), JoinResult (copy)
			local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
			
			if ChatWindowConfiguration and JoinResult.onAbsoluteSizeChanged then
				JoinResult.onAbsoluteSizeChanged(p2, ChatWindowConfiguration)
			end
		end, { TextChatService, JoinResult.onAbsoluteSizeChanged }) else function(p2)
			-- upvalues: TextChatService (upval), JoinResult (copy)
			local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
			
			if ChatWindowConfiguration and JoinResult.onAbsoluteSizeChanged then
				JoinResult.onAbsoluteSizeChanged(p2, ChatWindowConfiguration)
			end
		end,
		[ReactModule.Change.AbsolutePosition] = if GetFFlagChatWindowUseCallbackOptimizationsModule() then ReactModule.useCallback(function(p2)
			-- upvalues: TextChatService (upval), JoinResult (copy)
			local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
			
			if ChatWindowConfiguration and JoinResult.onAbsoluteSizeChanged then
				JoinResult.onAbsolutePositionChanged(p2, ChatWindowConfiguration)
			end
		end, { TextChatService, JoinResult.onAbsolutePositionChanged }) else function(p2)
			-- upvalues: TextChatService (upval), JoinResult (copy)
			local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
			
			if ChatWindowConfiguration and JoinResult.onAbsoluteSizeChanged then
				JoinResult.onAbsolutePositionChanged(p2, ChatWindowConfiguration)
			end
		end
	}, {
		hoverLayer = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			[ReactModule.Event.MouseEnter] = JoinResult.onHovered,
			[ReactModule.Event.MouseLeave] = JoinResult.onUnhovered
		}),
		uiSizeConstraint = ReactModule.createElement("UISizeConstraint", {
			MaxSize = if JoinResult.isSpatialUIEnabled then Vector2.new(math.huge, 400) else Vector2.new(ConfigModule.ChatWindowMaxWidth, ConfigModule.ChatWindowMaxHeight)
		}),
		contentFrame = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			Visible = MapResult
		}, { TopBanner = Element, scrollingView = Element1 }),
		GlobalChatTooltip = if UseSignalStateResult1 then ReactModule.createElement(GlobalChatTooltipModule, {
			visible = JoinResult.visible,
			targetTextChannel = JoinResult.targetTextChannel,
			chatStatus = UseSignalStateResult
		}) else nil
	})
end))