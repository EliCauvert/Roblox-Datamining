local IXPService = game:GetService("IXPService")
local UserInputService = game:GetService("UserInputService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SetTimeoutFunction = require(Parent.LuauPolyfill).setTimeout
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local UseStyleFunction = require(Parent.UIBlox).Core.Style.useStyle
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UseGetConversationFromIdModule = require(AppChat.Hooks.useGetConversationFromId)
local OptionsModule = require(AppChat.Components.ChatConversation.MessageInteraction.Options)
local OptionsEnumModule = require(AppChat.Components.ChatConversation.MessageInteraction.OptionsEnum)
local ChatMessageContainerConstantsModule = require(script.Parent.ChatMessageContainerConstants)
local EnumScreensModule = require(AppChat.EnumScreens)
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local Skeleton = FoundationModule.Skeleton
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local ConversationModule = require(AppChat.Models.Conversation)
local GetReplyLabelDescriptorModule = require(AppChat.Utils.getReplyLabelDescriptor)
local _ = require(AppChat.Analytics.EventNames)
local UseChatPagePaddingModule = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local LoggerModule = require(script.Parent.Logger)
local NoticeTextModule = require(script.Parent.NoticeText)
local SystemMessageModule = require(script.Parent.SystemMessage)
local UserProfilesModule = require(Parent.UserProfiles)
local DataStatus = require(Parent.DataHydration).DataStatus
local UseProfileNamesModule = require(AppChat.Hooks.useProfileNames)
local GetCombinedNameFromProfileNamesModule = require(AppChat.Users.getCombinedNameFromProfileNames)
local FFlagAppChatUseUserProfileHydrationModule = require(AppChat.Flags.FFlagAppChatUseUserProfileHydration)
local ChatConversationTelemetryEventsModule = require(AppChat.Components.ChatConversation.ChatConversationTelemetryEvents)
local ChatConversationTelemetryLayerModule = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local GlobalLongPressSignalModule = require(AppChat.Components.ChatConversation.Utils.GlobalLongPressSignal)
local MessageFtuxTooltipModule = require(script.Parent.MessageFtuxTooltip)
local MessageFtuxTooltip = MessageFtuxTooltipModule.MessageFtuxTooltip
local MessageFtuxTooltipVariant = MessageFtuxTooltipModule.MessageFtuxTooltipVariant
local MessageFtuxTooltipDismissSignal = MessageFtuxTooltipModule.MessageFtuxTooltipDismissSignal
local SwipeDirectionModule = require(AppChat.Enums.SwipeDirection)
local GetFFlagDebugAppChatModule = require(AppChat.Flags.getFFlagDebugAppChat)
local GetReplyingToStoreModule = require(AppChat.Stores.GetReplyingToStore)
local UseReplyingToMessageDispatchModule = require(AppChat.Components.ChatConversation.MessageInteraction.ReplyingContext.useReplyingToMessageDispatch)
local FFlagAppChatSignalsReplyStoreModule = require(AppChat.Flags.FFlagAppChatSignalsReplyStore)
local FFlagAppChatMessageModelOnDemandModule = require(AppChat.Flags.FFlagAppChatMessageModelOnDemand)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseTelemetryModule = require(AppChat.Telemetry.useTelemetry)
local CreateTelemetryEmitterModule = require(AppChat.Telemetry.createTelemetryEmitter)
local UseTriggerFeedbackFunction = require(Parent.InteractionFeedback).useTriggerFeedback
local HapticFeedbackContext = require(AppChat.Utils.HapticFeedback).HapticFeedbackContext
local HapticFeedbackType = require(AppChat.Utils.HapticFeedback).HapticFeedbackType
local UseSwipeGestureModule = require(AppChat.Hooks.useSwipeGesture)
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local UserPresence = require(Parent.Foundation).Enums.UserPresence
local FFlagAppChatEnableMessageContextMenuModule = require(AppChat.Flags.FFlagAppChatEnableMessageContextMenu)
local FFlagAppChatConsoleFocusFixesModule = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatAlignAvatarToMessageGroupBottomModule = require(AppChat.Flags.FFlagAppChatAlignAvatarToMessageGroupBottom)
local UseDescendantSelectedFunction = require(script.Parent.Hooks.useDescendantSelected).useDescendantSelected
local FFlagAppChatDisableLandingPadWhileDescendantSelectedModule = require(AppChat.Flags.FFlagAppChatDisableLandingPadWhileDescendantSelected)
local UseSubtreeSelectionModule = if FFlagAppChatDisableLandingPadWhileDescendantSelectedModule then require(script.Parent.Hooks.useSubtreeSelection) else nil
local MessageReactionChipModule = require(script.Parent.MessageReactions.MessageReactionChip)
local UseMessageHasReactionsModule = require(script.Parent.MessageReactions.useMessageHasReactions)
local GetMessageReactionPickerStoreModule = require(AppChat.Stores.GetMessageReactionPickerStore)
local ReactionTelemetryConstantsModule = require(script.Parent.MessageReactions.ReactionTelemetryConstants)
local UseIsInExperienceModule = require(AppChat.Hooks.useIsInExperience)
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local AppChatEnableRepliesUIIxpEnabled2 = game:DefineFastFlag("AppChatEnableRepliesUIIxpEnabled2", false)
local AppChatEnableRepliesUIIxpLayer1 = game:DefineFastString("AppChatEnableRepliesUIIxpLayer1", "Party.ConversationPage")
local AppChatMessageLongPressDistanceThreshold = game:DefineFastInt("AppChatMessageLongPressDistanceThreshold", 25)
local MessageModelModule = require(AppChat.Models.MessageModel)
local AppChatUseSymmetricSwipe = game:DefineFastFlag("AppChatUseSymmetricSwipe", false)
local AppChatReplyIconSwipeOffset = game:DefineFastInt("AppChatReplyIconSwipeOffset", 25)
local ShouldReadMessageListFromSignalsStore = require(AppChat.Flags.SignalsMigrationConfig).shouldReadMessageListFromSignalsStore or FFlagAppChatSignalsReplyStoreModule
local GetConversationMessageViewModelStoreModule = if ShouldReadMessageListFromSignalsStore then require(AppChat.Stores.GetConversationMessageViewModelStore) else nil
local _UDim2 = UDim2.new(0, 0, 0.5, 0)
local _UDim2_1 = UDim2.new(1, 0, 0.5, 0)
local _Vector2 = Vector2.new(0, 0.5)
local _Vector2_1 = Vector2.new(1, 0.5)
local config = {
	failed = false,
	filteredForReceivers = false,
	isIncoming = false,
	isNewSender = false,
	parentWidth = 0,
	messageId = "",
	conversationId = "",
	messageType = nil,
	messageTypePaddingOffset = 0,
	moderated = false,
	messageMaxWidth = 0,
	inputBoxRef = nil,
	viewProfileOnAvatarPressed = true,
	messageDefaultNoticeText = "PLACEHOLDER Not everyone in this chat can see your message.",
	messageModeratedNoticeText = "PLACEHOLDER Your message was moderated and not sent.",
	messageHiddenNoticeText = "PLACEHOLDER This message is not available",
	unknownUserKey = "Feature.Chat.Label.UnknownUser",
	isPending = false,
	visibility = nil,
	unitTestTouchEnabled = false,
	Font = Enum.Font.Gotham,
	openViewProfile = function()
		-- upvalues: LoggerModule (copy)
		LoggerModule:warning("openViewProfile was not passed to ChatMessage")
	end,
	renderMessage = function()
		-- upvalues: LoggerModule (copy)
		LoggerModule:warning("renderMessage was not passed to ChatMessage")
	end,
	closeKeyboard = function() end
}
local TextButton: string = if GetFFlagDebugAppChatModule() then "TextButton" else "Frame"

function ChatMessageContainer(p1)
	-- upvalues: CryoModule (copy), config (copy), MessageModelModule (copy), FFlagAppChatEnableReactions (copy), UseIsInExperienceModule (copy), UseMessageHasReactionsModule (copy), ReactModule (copy), FFlagAppChatConsoleFocusFixesModule (copy), UseStyleFunction (copy), UseChatPagePaddingModule (copy), FoundationModule (copy), AppChatUseSymmetricSwipe (copy), SwipeDirectionModule (copy), _UDim2 (copy), _UDim2_1 (copy), AppChatReplyIconSwipeOffset (copy), _Vector2 (copy), _Vector2_1 (copy), FFlagAppChatMessageModelOnDemandModule (copy), ChatConversationTelemetryLayerModule (copy), CreateTelemetryEmitterModule (copy), UseTelemetryModule (copy), UseTriggerFeedbackFunction (copy), HapticFeedbackContext (copy), HapticFeedbackType (copy), GetMessageReactionPickerStoreModule (copy), FFlagAppChatDisableLandingPadWhileDescendantSelectedModule (copy), UseSubtreeSelectionModule (copy), UseDescendantSelectedFunction (copy), ReactFocusNavigationModule (copy), GlobalLongPressSignalModule (copy), MessageFtuxTooltipDismissSignal (copy), MessageFtuxTooltipVariant (copy), ChatConversationTelemetryEventsModule (copy), UseNavigationFunction (copy), UseGetConversationFromIdModule (copy), FFlagAppChatSignalsReplyStoreModule (copy), GetReplyingToStoreModule (copy), ShouldReadMessageListFromSignalsStore (copy), GetConversationMessageViewModelStoreModule (copy), UseReplyingToMessageDispatchModule (copy), UseLocalUserIdFunction (copy), UseSwipeGestureModule (copy), EnumScreensModule (copy), SetTimeoutFunction (copy), AppChatMessageLongPressDistanceThreshold (copy), UserInputService (copy), FFlagAppChatEnableMessageContextMenuModule (copy), ReactionTelemetryConstantsModule (copy), ChatMessageContainerConstantsModule (copy), OptionsEnumModule (copy), ConversationModule (copy), GetReplyLabelDescriptorModule (copy), FFlagAppChatUseUserProfileHydrationModule (copy), UseProfileNamesModule (copy), UserProfilesModule (copy), GetCombinedNameFromProfileNamesModule (copy), DataStatus (copy), UseLocalizationFunction (copy), GetTextSizeFunction (copy), GetFFlagDebugAppChatModule (copy), OptionsModule (copy), FFlagAppChatAlignAvatarToMessageGroupBottomModule (copy), UserTile (copy), LayoutMode (copy), UserPresence (copy), NormalizeFontFaceFunction (copy), Skeleton (copy), MessageFtuxTooltip (copy), MessageReactionChipModule (copy), AppChatEnableRepliesUIIxpEnabled2 (copy), IXPService (copy), AppChatEnableRepliesUIIxpLayer1 (copy), TextButton (copy), SystemMessageModule (copy), NoticeTextModule (copy)
	local JoinResult = CryoModule.Dictionary.join(config, p1)
	local IsVisibilityMatch: boolean = if JoinResult.visibility then JoinResult.visibility == MessageModelModule.VisibilityTypes.Hidden else false
	local Inverted: boolean = if FFlagAppChatEnableReactions then not UseIsInExperienceModule() else false
	local UseMessageHasReactionsModuleResult = if FFlagAppChatEnableReactions then UseMessageHasReactionsModule(JoinResult.messageId) else false
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: JoinResult (copy)
		if JoinResult.viewProfileOnAvatarPressed then
			JoinResult.openViewProfile(JoinResult.senderUserId)
		end
	end, {
		JoinResult.senderUserId,
		if FFlagAppChatConsoleFocusFixesModule then JoinResult.openViewProfile else nil,
		if FFlagAppChatConsoleFocusFixesModule then JoinResult.viewProfileOnAvatarPressed else nil
	})
	local UseStyleResult = UseStyleFunction()
	local ShouldShowName = JoinResult.shouldShowName
	local UseChatPagePaddingModuleResult = UseChatPagePaddingModule()
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseMemoResult5 = nil
	local UseStateResult3 = nil
	local UseNavigationResult = nil
	local UseGetConversationFromIdModuleResult = nil
	local UseLocalUserIdResult = nil
	local UseSwipeGestureModuleResult = nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: AppChatUseSymmetricSwipe (upval), JoinResult (copy), SwipeDirectionModule (upval), FoundationModule (upval), _UDim2 (upval), _UDim2_1 (upval), AppChatReplyIconSwipeOffset (upval), _Vector2 (upval), _Vector2_1 (upval)
		return if AppChatUseSymmetricSwipe then {
			direction = if JoinResult.isIncoming then SwipeDirectionModule.Right else SwipeDirectionModule.Left,
			iconName = if JoinResult.isIncoming then FoundationModule.Enums.IconName.ArrowThickToRight else FoundationModule.Enums.IconName.ArrowThickToLeft,
			messagePosition = if JoinResult.isIncoming then _UDim2 else _UDim2_1,
			iconOffset = if JoinResult.isIncoming then AppChatReplyIconSwipeOffset else -AppChatReplyIconSwipeOffset,
			iconAnchorPoint = if JoinResult.isIncoming then _Vector2 else _Vector2_1
		} else {
			direction = SwipeDirectionModule.Right,
			iconName = FoundationModule.Enums.IconName.ArrowThickToRight,
			messagePosition = _UDim2,
			iconOffset = AppChatReplyIconSwipeOffset,
			iconAnchorPoint = _Vector2
		}
	end, { JoinResult.isIncoming })
	local UseResult11 = nil
	local UseResult12 = nil
	local UseResult9 = nil
	local UseResult10 = nil
	local UseResult13 = nil
	local UseResult14 = nil
	local UseResult1 = nil
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(Vector2.zero)
	local UseMemoResult3 = nil
	
	if FFlagAppChatMessageModelOnDemandModule then
		local UseContextResult = ReactModule.useContext(ChatConversationTelemetryLayerModule.Context)
		UseMemoResult3 = ReactModule.useMemo(function()
			-- upvalues: CreateTelemetryEmitterModule (upval), UseContextResult (copy)
			return CreateTelemetryEmitterModule(UseContextResult)
		end, { UseContextResult })
	else
		UseMemoResult3 = UseTelemetryModule(ChatConversationTelemetryLayerModule.Context)
	end
	local UseTriggerFeedbackResult = UseTriggerFeedbackFunction()
	local UseRefResult3 = nil
	local Callback = nil
	local Y = nil
	local UseRefResult4 = nil
	local UseRefResult5 = nil
	
	if FFlagAppChatEnableReactions then
		UseRefResult5 = ReactModule.useRef(false)
		UseRefResult4 = ReactModule.useRef(nil)
		UseRefResult3 = ReactModule.useRef(nil)
		local UseStateResult2_1
		Y, UseStateResult2_1 = ReactModule.useState(nil)
		local UseRefResult6 = ReactModule.useRef(JoinResult.renderMessage)
		UseRefResult6.current = JoinResult.renderMessage
		Callback = ReactModule.useCallback(function(OpenSource)
			-- upvalues: UseRefResult3 (ref), UseTriggerFeedbackResult (copy), HapticFeedbackContext (upval), HapticFeedbackType (upval), GetMessageReactionPickerStoreModule (upval), JoinResult (copy), UseRefResult6 (copy), UseStateResult2_1 (copy)
			local Current = if UseRefResult3 then UseRefResult3.current else nil
			
			if Current ~= nil then
				UseTriggerFeedbackResult(HapticFeedbackContext.Default, HapticFeedbackType.Press)
				GetMessageReactionPickerStoreModule(false).openPicker({
					conversationId = JoinResult.conversationId,
					messageId = JoinResult.messageId,
					isIncoming = JoinResult.isIncoming,
					openSource = OpenSource,
					bubble = Current,
					renderBubble = function()
						-- upvalues: UseRefResult6 (upval)
						return UseRefResult6.current(nil, nil)
					end,
					onShownEnded = function()
						-- upvalues: UseStateResult2_1 (upval)
						UseStateResult2_1(nil)
					end
				})
				UseStateResult2_1(Current.AbsoluteSize.Y)
				
				return
			end
		end, {
			JoinResult.conversationId,
			JoinResult.messageId,
			JoinResult.isIncoming,
			UseTriggerFeedbackResult
		})
		ReactModule.useEffect(function()
			-- upvalues: JoinResult (copy), GetMessageReactionPickerStoreModule (upval)
			local MessageId = JoinResult.messageId
			
			return function()
				-- upvalues: GetMessageReactionPickerStoreModule (upval), MessageId (copy)
				GetMessageReactionPickerStoreModule(false).closePickerForMessage(MessageId)
			end
		end, { JoinResult.messageId })
		ReactModule.useEffect(function()
			-- upvalues: IsVisibilityMatch (copy), GetMessageReactionPickerStoreModule (upval), JoinResult (copy)
			if IsVisibilityMatch then
				GetMessageReactionPickerStoreModule(false).closePickerForMessage(JoinResult.messageId)
			end
		end, { IsVisibilityMatch, JoinResult.messageId })
	end
	local HasY = Y ~= nil
	
	if UseRefResult5 then
		UseRefResult5.current = HasY
	end
	local UseStateResult2_2
	UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(false)
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState(false)
	local IsNotNone: boolean? = nil
	local IsDescendant = false
	local v1 = nil
	
	if FFlagAppChatConsoleFocusFixesModule then
		if FFlagAppChatDisableLandingPadWhileDescendantSelectedModule then
			local UseSubtreeSelectionModuleResult
			UseSubtreeSelectionModuleResult, v135 = UseSubtreeSelectionModule()
			IsNotNone = UseSubtreeSelectionModuleResult ~= "none"
			IsDescendant = UseSubtreeSelectionModuleResult == "descendant"
		else
			IsNotNone, v135 = UseDescendantSelectedFunction()
		end
	end
	local UseResult4 = nil
	
	if FFlagAppChatConsoleFocusFixesModule then
		local UseFocusGuiObjectResult = ReactFocusNavigationModule.useFocusGuiObject()
		UseResult4 = ReactModule.useCallback(function()
			-- upvalues: UseRefResult1 (copy), UseFocusGuiObjectResult (copy)
			local Current = UseRefResult1.current
			
			if Current then
				UseFocusGuiObjectResult(Current)
			end
		end, { UseRefResult1, UseFocusGuiObjectResult })
	end
	ReactModule.useEffect(function()
		-- upvalues: GlobalLongPressSignalModule (upval), UseStateResult2_4 (copy)
		local DismissedConnection = GlobalLongPressSignalModule.dismissed:connect(function()
			-- upvalues: UseStateResult2_4 (upval)
			UseStateResult2_4(false)
		end)
		
		return function()
			-- upvalues: DismissedConnection (copy)
			DismissedConnection:disconnect()
		end
	end)
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: JoinResult (copy)
		return {
			conversationId = JoinResult.conversationId,
			targetMessageSenderId = JoinResult.senderUserId,
			targetMessageId = JoinResult.messageId,
			targetMessageSentAt = if JoinResult.sent then JoinResult.sent.dateTime else nil,
			targetMessageLength = if JoinResult.content then #JoinResult.content else nil,
			targetMessageVisibility = JoinResult.visibility
		}
	end, {
		JoinResult.conversationId, JoinResult.senderUserId, JoinResult.messageId,
		JoinResult.sent, JoinResult.content, JoinResult.visibility
	})
	UseMemoResult5 = if FFlagAppChatConsoleFocusFixesModule then ReactModule.useMemo(function()
		-- upvalues: IsVisibilityMatch (copy), UseStateResult4 (copy), IsNotNone (ref)
		return not IsVisibilityMatch and (UseStateResult4 or IsNotNone)
	end, { UseStateResult4, IsVisibilityMatch, IsNotNone }) else ReactModule.useMemo(function()
		-- upvalues: IsVisibilityMatch (copy), UseStateResult4 (copy)
		return not IsVisibilityMatch and UseStateResult4
	end, { UseStateResult4, IsVisibilityMatch })
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult5 (ref), JoinResult (copy), MessageFtuxTooltipDismissSignal (upval), MessageFtuxTooltipVariant (upval)
		if UseMemoResult5 and JoinResult.isLastIncomingChatMessage then
			MessageFtuxTooltipDismissSignal.dismiss(MessageFtuxTooltipVariant.Replies)
		end
	end, { UseMemoResult5, JoinResult.isLastIncomingChatMessage })
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult3 (ref), ChatConversationTelemetryEventsModule (upval), UseMemoResult4 (copy)
		UseMemoResult3.emit(ChatConversationTelemetryEventsModule.ConversationMessageReplyIconImpression, UseMemoResult4)
	end, { UseMemoResult3, UseMemoResult4 })
	UseNavigationResult = UseNavigationFunction()
	UseGetConversationFromIdModuleResult = UseGetConversationFromIdModule(JoinResult.conversationId)
	local ReplyingToStoreModule = if FFlagAppChatSignalsReplyStoreModule then GetReplyingToStoreModule(false) else nil
	local FromChannelsApiResult = nil
	local Message = nil
	
	if FFlagAppChatMessageModelOnDemandModule and ShouldReadMessageListFromSignalsStore and GetConversationMessageViewModelStoreModule then
		Message = GetConversationMessageViewModelStoreModule(false).conversationMessageStore.messages[JoinResult.messageId]
	elseif ShouldReadMessageListFromSignalsStore and GetConversationMessageViewModelStoreModule then
		local Message1 = GetConversationMessageViewModelStoreModule(false).conversationMessageStore.messages[JoinResult.messageId]
		FromChannelsApiResult = if Message1 then MessageModelModule.fromChannelsApi(Message1, JoinResult.conversationId) else nil
	elseif UseGetConversationFromIdModuleResult and UseGetConversationFromIdModuleResult.messages then
		FromChannelsApiResult = UseGetConversationFromIdModuleResult.messages:Get(JoinResult.messageId)
	end
	local UseResult6 = if FFlagAppChatMessageModelOnDemandModule then ReactModule.useCallback(function()
		-- upvalues: Message (ref), MessageModelModule (upval), JoinResult (copy), FromChannelsApiResult (ref)
		return if Message then MessageModelModule.fromChannelsApi(Message, JoinResult.conversationId) else FromChannelsApiResult
	end, {
		Message,
		FromChannelsApiResult,
		JoinResult.conversationId
	}) else nil
	local UseReplyingToMessageDispatchModuleResult = UseReplyingToMessageDispatchModule()
	UseLocalUserIdResult = UseLocalUserIdFunction()
	UseSwipeGestureModuleResult = UseSwipeGestureModule({
		onSwipeThresholdReached = ReactModule.useCallback(function()
			-- upvalues: IsVisibilityMatch (copy), UseTriggerFeedbackResult (copy), HapticFeedbackContext (upval), HapticFeedbackType (upval)
			if not IsVisibilityMatch then
				UseTriggerFeedbackResult(HapticFeedbackContext.Default, HapticFeedbackType.Press)
			end
		end, { IsVisibilityMatch, UseTriggerFeedbackResult }),
		onSwipeComplete = ReactModule.useCallback(function()
			-- upvalues: UseRefResult5 (ref), UseMemoResult3 (ref), ChatConversationTelemetryEventsModule (upval), UseMemoResult4 (copy), IsVisibilityMatch (copy), FFlagAppChatSignalsReplyStoreModule (upval), ReplyingToStoreModule (copy), JoinResult (copy), UseReplyingToMessageDispatchModuleResult (copy), FFlagAppChatMessageModelOnDemandModule (upval), UseResult6 (ref), FromChannelsApiResult (ref)
			if UseRefResult5 and UseRefResult5.current then return end
			UseMemoResult3.emit(ChatConversationTelemetryEventsModule.ConversationMessageSwiped, UseMemoResult4)
			
			if not IsVisibilityMatch then
				if FFlagAppChatSignalsReplyStoreModule and ReplyingToStoreModule then
					ReplyingToStoreModule.setReplyingTo(JoinResult.messageId)
					
					return
				end
				UseReplyingToMessageDispatchModuleResult(if FFlagAppChatMessageModelOnDemandModule then UseResult6() else FromChannelsApiResult)
			end
		end, {
			UseReplyingToMessageDispatchModuleResult, FromChannelsApiResult,
			UseMemoResult3, UseMemoResult4, IsVisibilityMatch,
			if FFlagAppChatSignalsReplyStoreModule then ReplyingToStoreModule else nil,
			if FFlagAppChatSignalsReplyStoreModule then JoinResult.messageId else nil,
			if FFlagAppChatMessageModelOnDemandModule then UseResult6 else nil
		}),
		direction = UseMemoResult.direction
	})
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: UseNavigationResult (ref), EnumScreensModule (upval), JoinResult (copy)
		UseNavigationResult.navigate(EnumScreensModule.MessageContextMenu, {
			messageId = JoinResult.messageId,
			conversationId = JoinResult.conversationId,
			inputBoxRef = JoinResult.inputBoxRef
		})
	end, {
		UseNavigationResult.navigate,
		JoinResult.messageId,
		JoinResult.conversationId,
		JoinResult.inputBoxRef
	})
	local UseResult8 = ReactModule.useCallback(function(p2, Input, p3)
		-- upvalues: UseRefResult2 (copy), SetTimeoutFunction (upval), AppChatMessageLongPressDistanceThreshold (upval), UseRefResult4 (ref), UseResult1 (ref)
		if Input then
			UseRefResult2.current = Vector2.new(Input.Position.X, Input.Position.Y)
		end
		SetTimeoutFunction(function()
			-- upvalues: Input (copy), UseRefResult2 (upval), AppChatMessageLongPressDistanceThreshold (upval), UseRefResult4 (upval), UseResult1 (upval), p2 (copy)
			local Distance = if Input then (Vector2.new(Input.Position.X, Input.Position.Y) - UseRefResult2.current).Magnitude else 0
			
			if Input and (Input.UserInputState == Enum.UserInputState.Begin or Input.UserInputState == Enum.UserInputState.Change) and Distance < AppChatMessageLongPressDistanceThreshold then
				(if UseRefResult4 and UseRefResult4.current then UseRefResult4.current else UseResult1)(p2, Input)
			end
		end, p3)
	end, { UseResult1 })
	UseResult1 = ReactModule.useCallback(function(Activated, Input, MessageContextMenu)
		-- upvalues: JoinResult (copy), UserInputService (upval), ReactModule (upval), UseStateResult2_3 (copy), UseMemoResult3 (ref), ChatConversationTelemetryEventsModule (upval), UseMemoResult4 (copy), IsVisibilityMatch (copy), UseStateResult2_4 (copy), FFlagAppChatEnableReactions (upval), Inverted (copy), FFlagAppChatEnableMessageContextMenuModule (upval), UseResult7 (copy), Callback (ref), ReactionTelemetryConstantsModule (upval), UseResult8 (copy), ChatMessageContainerConstantsModule (upval), UseStateResult5 (copy), GlobalLongPressSignalModule (upval), OptionsEnumModule (upval), UseTriggerFeedbackResult (copy), HapticFeedbackContext (upval), HapticFeedbackType (upval), FFlagAppChatSignalsReplyStoreModule (upval), ReplyingToStoreModule (copy), UseReplyingToMessageDispatchModuleResult (copy), FFlagAppChatMessageModelOnDemandModule (upval), UseResult6 (ref), FromChannelsApiResult (ref)
		if JoinResult.isPending then return end
		if UserInputService.MouseEnabled then
			if Activated == ReactModule.Event.MouseEnter then
				UseStateResult2_3(true)
			end
			if Activated == ReactModule.Event.MouseLeave then
				UseStateResult2_3(false)
			end
			if Activated == ReactModule.Event.MouseButton1Down then
				JoinResult.closeKeyboard()
			end
		end
		if UserInputService.GamepadEnabled or UserInputService.TouchEnabled or JoinResult.unitTestTouchEnabled then
			if Activated == ReactModule.Event.TouchLongPress then
				UseMemoResult3.emit(ChatConversationTelemetryEventsModule.ConversationMessageLongPressed, UseMemoResult4)
				
				if not IsVisibilityMatch then
					UseStateResult2_4(true)
					local IsUserInputTypeMatch: boolean = FFlagAppChatEnableReactions and (Inverted and (Input ~= nil and Input.UserInputType == Enum.UserInputType.Touch))
					
					if FFlagAppChatEnableMessageContextMenuModule and not IsUserInputTypeMatch then
						UseResult7()
					end
					if IsUserInputTypeMatch and Callback then
						Callback(ReactionTelemetryConstantsModule.OpenSource.LongPress)
					end
					UseResult8(ReactModule.Event.InputEnded, Input, ChatMessageContainerConstantsModule.PEEK_VIEW_ANIMATION_MILLISEC)
				end
			end
			if Activated == ReactModule.Event.InputBegan and Input then
				UseMemoResult3.emit(ChatConversationTelemetryEventsModule.ConversationMessagePressed, UseMemoResult4)
				
				if not IsVisibilityMatch and not UseStateResult5 then
					GlobalLongPressSignalModule.dismiss()
				end
				UseResult8(ReactModule.Event.TouchLongPress, Input, ChatMessageContainerConstantsModule.LONG_PRESS_DELAY_MILLISEC)
			end
			if Activated == ReactModule.Event.TouchTap then
				JoinResult.closeKeyboard()
			end
		end
		if Activated == ReactModule.Event.Activated then
			GlobalLongPressSignalModule.dismiss()
			
			if MessageContextMenu == OptionsEnumModule.MessageContextMenu then
				if ChatConversationTelemetryEventsModule.ConversationMessageOpenMenuIconClicked then
					UseMemoResult3.emit(ChatConversationTelemetryEventsModule.ConversationMessageOpenMenuIconClicked, UseMemoResult4)
				end
				UseResult7()
			end
			if MessageContextMenu == OptionsEnumModule.Reaction and Callback then
				Callback(ReactionTelemetryConstantsModule.OpenSource.ReactionButton)
			end
			if MessageContextMenu == OptionsEnumModule.Reply then
				UseMemoResult3.emit(ChatConversationTelemetryEventsModule.ConversationMessageReplyIconClicked, UseMemoResult4)
				UseTriggerFeedbackResult(HapticFeedbackContext.Default, HapticFeedbackType.Press)
				
				if FFlagAppChatSignalsReplyStoreModule and ReplyingToStoreModule then
					ReplyingToStoreModule.setReplyingTo(JoinResult.messageId)
					
					return
				end
				UseReplyingToMessageDispatchModuleResult(if FFlagAppChatMessageModelOnDemandModule then UseResult6() else FromChannelsApiResult)
			end
		end
	end, {
		JoinResult.isPending, JoinResult.unitTestTouchEnabled,
		UserInputService.MouseEnabled, UserInputService.TouchEnabled, UseResult8,
		UseStateResult2_3, UseStateResult2_4, UseStateResult2_2, UseMemoResult3,
		UseResult7, UseReplyingToMessageDispatchModuleResult, UseTriggerFeedbackResult,
		IsVisibilityMatch,
		if FFlagAppChatSignalsReplyStoreModule then ReplyingToStoreModule else nil,
		if FFlagAppChatSignalsReplyStoreModule then nil else FromChannelsApiResult,
		if FFlagAppChatSignalsReplyStoreModule then JoinResult.messageId else nil,
		if FFlagAppChatMessageModelOnDemandModule and not FFlagAppChatSignalsReplyStoreModule then UseResult6 else nil,
		if FFlagAppChatMessageModelOnDemandModule then UseMemoResult4 else nil,
		if FFlagAppChatMessageModelOnDemandModule then JoinResult.closeKeyboard else nil,
		if FFlagAppChatEnableReactions then Callback else nil,
		if FFlagAppChatEnableReactions then Inverted else nil
	})
	
	if UseRefResult4 then
		UseRefResult4.current = UseResult1
	end
	UseResult9 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: UserInputService (upval), UseSwipeGestureModuleResult (ref), MessageFtuxTooltipDismissSignal (upval), MessageFtuxTooltipVariant (upval), UseResult8 (copy), ReactModule (upval), ChatMessageContainerConstantsModule (upval)
		if UserInputService.TouchEnabled and UseSwipeGestureModuleResult then
			UseSwipeGestureModuleResult.onInputBegan(p2, p3)
			MessageFtuxTooltipDismissSignal.dismiss(MessageFtuxTooltipVariant.Replies)
		end
		UseResult8(ReactModule.Event.InputBegan, p3, ChatMessageContainerConstantsModule.INPUT_BEGAN_DELAY_MILLISEC)
	end, { UseResult8, UseSwipeGestureModuleResult })
	UseResult10 = ReactModule.useCallback(function(_)
		-- upvalues: UseResult1 (ref), ReactModule (upval)
		UseResult1(ReactModule.Event.InputEnded)
	end, { UseResult1 })
	UseResult11 = ReactModule.useCallback(function(_)
		-- upvalues: UseResult1 (ref), ReactModule (upval)
		UseResult1(ReactModule.Event.MouseEnter)
	end, { UseResult1 })
	UseResult12 = ReactModule.useCallback(function(_)
		-- upvalues: UseResult1 (ref), ReactModule (upval)
		UseResult1(ReactModule.Event.MouseLeave)
	end, { UseResult1 })
	UseResult13 = ReactModule.useCallback(function(_)
		-- upvalues: UseResult1 (ref), ReactModule (upval)
		UseResult1(ReactModule.Event.TouchTap)
	end, { UseResult1 })
	UseResult14 = ReactModule.useCallback(function(_)
		-- upvalues: UseResult1 (ref), ReactModule (upval)
		UseResult1(ReactModule.Event.MouseButton1Down)
	end, { UseResult1 })
	local SenderTargetId = JoinResult.repliesTo and JoinResult.repliesTo.senderTargetId
	
	local function getDisplayNameText(SenderName, RepliedToName)
		-- upvalues: UseLocalUserIdResult (ref), JoinResult (copy), SenderTargetId (copy), UseGetConversationFromIdModuleResult (ref), ConversationModule (upval), GetReplyLabelDescriptorModule (upval)
		local IsUseLocalUserIdResultMatch = UseLocalUserIdResult == JoinResult.senderUserId
		local IsSenderUserIdMatch = JoinResult.senderUserId == JoinResult.repliesTo.senderTargetId
		local IsUseLocalUserIdResultMatch1 = UseLocalUserIdResult == JoinResult.repliesTo.senderTargetId
		
		if SenderTargetId then
			local ConversationType = UseGetConversationFromIdModuleResult and UseGetConversationFromIdModuleResult.conversationType
			
			return if ConversationType == ConversationModule.Type.ONE_TO_ONE_CONVERSATION or ConversationType == ConversationModule.Type.MULTI_USER_CONVERSATION then GetReplyLabelDescriptorModule({
				senderIsLocalUser = IsUseLocalUserIdResultMatch,
				senderRepliedToSelf = IsSenderUserIdMatch,
				senderRepliedToLocalUser = IsUseLocalUserIdResultMatch1,
				isGroup = ConversationType == ConversationModule.Type.MULTI_USER_CONVERSATION,
				senderName = SenderName,
				repliedToName = RepliedToName
			}) else JoinResult.unknownUserKey
		else
			return SenderName
		end
	end
	
	local UserIds = { JoinResult.senderUserId }
	
	if SenderTargetId then
		table.insert(UserIds, JoinResult.repliesTo.senderTargetId)
	end
	local UseUserProfilesFetchResult = nil
	local v2 = nil
	
	if FFlagAppChatUseUserProfileHydrationModule then
		v2 = UseProfileNamesModule(UserIds)
	else
		UseUserProfilesFetchResult = UserProfilesModule.Hooks.useUserProfilesFetch({
			userIds = UserIds,
			query = UserProfilesModule.Queries.userProfilesCombinedNameAndUsernameByUserIds
		})
	end
	local Flag = nil
	local DisplayName1 = nil
	
	if FFlagAppChatUseUserProfileHydrationModule then
		local CombinedNameFromProfileNamesModule = GetCombinedNameFromProfileNamesModule(v2, JoinResult.senderUserId)
		local CombinedNameFromProfileNamesModule1 = if SenderTargetId then GetCombinedNameFromProfileNamesModule(v2, JoinResult.repliesTo.senderTargetId) else nil
		Flag = v2 ~= nil and (v2.status ~= DataStatus.Ready and (CombinedNameFromProfileNamesModule == nil or SenderTargetId and CombinedNameFromProfileNamesModule1 == nil))
		DisplayName1 = if Flag then nil elseif SenderTargetId then getDisplayNameText(CombinedNameFromProfileNamesModule or JoinResult.unknownUserKey, CombinedNameFromProfileNamesModule1 or JoinResult.unknownUserKey) else CombinedNameFromProfileNamesModule or JoinResult.unknownUserKey
	elseif UseUserProfilesFetchResult.data then
		Flag = false
		local CombinedNameFromId = UserProfilesModule.Selectors.getCombinedNameFromId(UseUserProfilesFetchResult.data, JoinResult.senderUserId) or JoinResult.unknownUserKey
		DisplayName1 = if SenderTargetId then getDisplayNameText(CombinedNameFromId, UserProfilesModule.Selectors.getCombinedNameFromId(UseUserProfilesFetchResult.data, JoinResult.repliesTo.senderTargetId) or JoinResult.unknownUserKey) else CombinedNameFromId
	else
		Flag = true
		DisplayName1 = nil
	end
	local DisplayName = UseLocalizationFunction(if SenderTargetId then { displayName = DisplayName1 } else {}).displayName or DisplayName1
	local UseResult2 = ReactModule.useCallback(function(): UDim2
		-- upvalues: JoinResult (copy), ChatMessageContainerConstantsModule (upval), GetTextSizeFunction (upval), DisplayName (ref), UseStyleResult (copy), UseTokensResult (copy)
		local TextSize = GetTextSizeFunction(DisplayName, UseStyleResult.Font.BaseSize * UseStyleResult.Font.Footer.RelativeSize, UseTokensResult.Typography.CaptionSmall.Font, Vector2.new(math.max(1, JoinResult.messageMaxWidth - ChatMessageContainerConstantsModule.TAIL_WIDTH), 1e999), { addTemporaryPadding = false })
		
		return UDim2.new(0, TextSize.X, 0, TextSize.Y)
	end, {
		UseStyleResult.Font.BaseSize * UseStyleResult.Font.Footer.RelativeSize,
		UseStyleResult.Font.Footer.Font,
		JoinResult.messageMaxWidth - ChatMessageContainerConstantsModule.TAIL_WIDTH,
		DisplayName,
		UseTokensResult.Typography.CaptionSmall.Font
	})
	local NewMessageTypePaddingOffset = if JoinResult.showDateTime then 0 else (if JoinResult.isNewSender or SenderTargetId then ChatMessageContainerConstantsModule.CHAT_MESSAGE_MAX_SPACE else ChatMessageContainerConstantsModule.CHAT_MESSAGE_MIN_SPACE) + JoinResult.messageTypePaddingOffset
	local Left = UseChatPagePaddingModuleResult.left
	local NewLeft = Left + UseTokensResult.Size.Size_700
	local Left1 = JoinResult.isIncoming and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: GetFFlagDebugAppChatModule (upval), UseStateResult2 (copy)
		if GetFFlagDebugAppChatModule() then
			UseStateResult2(function(p2): boolean
				return not p2
			end)
		end
	end, { UseStateResult2 })
	local UseStateResult1 = UseStateResult or (JoinResult.moderated or (JoinResult.filteredForReceivers or IsVisibilityMatch))
	local MessageId = if UseStateResult then JoinResult.messageId elseif IsVisibilityMatch then JoinResult.messageHiddenNoticeText else JoinResult.moderated and JoinResult.messageModeratedNoticeText or JoinResult.messageDefaultNoticeText
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), FoundationModule (upval), UseTokensResult (copy), JoinResult (copy)
		return ReactModule.createElement(FoundationModule.Icon, {
			name = FoundationModule.Enums.IconName.TriangleExclamation,
			size = FoundationModule.Enums.IconSize.Large,
			style = UseTokensResult.Color.System.Alert,
			LayoutOrder = if JoinResult.isIncoming then 0 else 3
		})
	end, { UseTokensResult, UseStyleResult, JoinResult.isIncoming })
	local UseMemoResult2 = nil
	UseMemoResult2 = if JoinResult.failed or JoinResult.moderated then UseMemoResult1 elseif UseMemoResult5 then ReactModule.createElement(OptionsModule, {
		LayoutOrder = if JoinResult.isIncoming then 2 else 1,
		isIncoming = JoinResult.isIncoming,
		handleEvent = UseResult1,
		emitImpressionTelemetryEvent = UseResult5,
		showReactionButton = if FFlagAppChatEnableReactions then Inverted else nil
	}) else nil
	local IsIncoming = JoinResult.isIncoming
	local MapResult = if UseSwipeGestureModuleResult and UseSwipeGestureModuleResult.swipeProgress then UseSwipeGestureModuleResult.swipeProgress:map(function(p2: number)
		-- upvalues: UseTokensResult (copy)
		return {
			Color3 = UseTokensResult.Color.Content.Default.Color3,
			Transparency = 1 - math.pow(p2, 3)
		}
	end) else nil
	local MapResult1 = if UseSwipeGestureModuleResult and UseSwipeGestureModuleResult.swipeOffset then UseSwipeGestureModuleResult.swipeOffset:map(function(p2): UDim2
		-- upvalues: UseMemoResult (copy), SwipeDirectionModule (upval)
		return UDim2.new(0, if UseMemoResult.direction == SwipeDirectionModule.Right then p2 else -p2, 0, 0)
	end) else nil
	local MapResult2 = if UseSwipeGestureModuleResult and UseSwipeGestureModuleResult.swipeProgress then UseSwipeGestureModuleResult.swipeProgress:map(function(p2): UDim2
		-- upvalues: UseMemoResult (copy)
		return UseMemoResult.messagePosition + UDim2.new(0, p2 * UseMemoResult.iconOffset, 0, 0)
	end) else nil
	
	local function renderMessage()
		-- upvalues: ReactModule (upval), MapResult1 (copy), UseResult11 (ref), UseResult12 (ref), NewMessageTypePaddingOffset (ref), JoinResult (copy), Left (copy), NewLeft (copy), UseChatPagePaddingModuleResult (copy), Left1 (copy), FoundationModule (upval), FFlagAppChatAlignAvatarToMessageGroupBottomModule (upval), Inverted (copy), UseMessageHasReactionsModuleResult (copy), UseTokensResult (copy), UserTile (upval), LayoutMode (upval), UserPresence (upval), UseResult (copy), FFlagAppChatEnableReactions (upval), ShouldShowName (copy), ChatMessageContainerConstantsModule (upval), IsIncoming (copy), SenderTargetId (copy), Flag (ref), NormalizeFontFaceFunction (upval), UseResult2 (copy), DisplayName (ref), UseStyleResult (copy), Skeleton (upval), FFlagAppChatConsoleFocusFixesModule (upval), IsVisibilityMatch (copy), IsDescendant (ref), v1 (ref), UseResult4 (ref), Y (ref), UseResult9 (ref), UseResult10 (ref), UseResult13 (ref), UseResult14 (ref), UseRefResult3 (ref), HasY (copy), UseStateResult3 (ref), UseMemoResult2 (ref), UseRefResult1 (copy), UseRefResult (copy), MessageFtuxTooltip (upval), MessageFtuxTooltipVariant (upval), MessageReactionChipModule (upval), UseMemoResult (copy), MapResult2 (copy), MapResult (copy)
		local Frame = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = 2,
			Size = UDim2.new(1, 0, 0, 0),
			Position = MapResult1,
			[ReactModule.Event.MouseEnter] = UseResult11,
			[ReactModule.Event.MouseLeave] = UseResult12
		}, {
			Padding = ReactModule.createElement("UIPadding", {
				PaddingTop = UDim.new(0, NewMessageTypePaddingOffset),
				PaddingLeft = UDim.new(0, JoinResult.thumbnail and Left or NewLeft),
				PaddingRight = UDim.new(0, UseChatPagePaddingModuleResult.right - 0)
			}),
			Layout = ReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Left1
			}),
			AvatarContainer = if JoinResult.thumbnail then ReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 1,
				tag = {
					["col auto-x size-0-full"] = true,
					["align-y-top"] = false,
					["align-y-bottom"] = FFlagAppChatAlignAvatarToMessageGroupBottomModule
				},
				padding = if Inverted and UseMessageHasReactionsModuleResult then { bottom = UDim.new(0, UseTokensResult.Size.Size_600) } else nil
			}, {
				Avatar = ReactModule.createElement(FoundationModule.View, { tag = "size-700-700" }, {
					AvatarCircle = ReactModule.createElement(UserTile, {
						layoutOrder = 1,
						userId = JoinResult.senderUserId,
						layoutMode = LayoutMode.compact,
						userPresenceType = UserPresence.None,
						onActivated = UseResult
					})
				})
			}) else nil,
			MessageWithDisplayName = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = 2,
				AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1, JoinResult.isIncoming and -NewLeft or 0, 0, 0)
			}, {
				Layout = ReactModule.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					HorizontalAlignment = Left1,
					SortOrder = if FFlagAppChatEnableReactions then Enum.SortOrder.LayoutOrder else nil
				}),
				Padding = ReactModule.createElement("UIPadding", {
					PaddingLeft = UDim.new(0, JoinResult.isIncoming and UseTokensResult.Size.Size_200 or 0)
				}),
				DisplayNameContainer = ShouldShowName and ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = 1,
					Size = UDim2.new(0, JoinResult.messageMaxWidth - ChatMessageContainerConstantsModule.TAIL_WIDTH, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}, {
					Padding = ReactModule.createElement("UIPadding", {
						PaddingLeft = UDim.new(0, ChatMessageContainerConstantsModule.GROUPED_MESSAGE_DISPLAY_NAME_LEFT_PADDING),
						PaddingRight = if IsIncoming then UDim.new(0, 0) else UDim.new(0, ChatMessageContainerConstantsModule.TAIL_WIDTH),
						PaddingBottom = if SenderTargetId then UDim.new(0, ChatMessageContainerConstantsModule.REPLIED_DISPLAY_NAME_BOTTOM_PADDING) else UDim.new(0, ChatMessageContainerConstantsModule.GROUPED_MESSAGE_DISPLAY_NAME_BOTTOM_PADDING)
					}),
					DisplayName = if Flag then nil else ReactModule.createElement("TextLabel", {
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						FontFace = NormalizeFontFaceFunction(UseTokensResult.Typography.CaptionSmall.Font),
						Size = UseResult2(),
						AnchorPoint = if IsIncoming then Vector2.new(0, 0) else Vector2.new(1, 0),
						Position = if IsIncoming then UDim2.fromScale(0, 0) else UDim2.fromScale(1, 0),
						Text = DisplayName,
						TextColor3 = UseStyleResult.Theme.TextDefault.Color,
						TextSize = UseStyleResult.Font.BaseSize * UseStyleResult.Font.Footer.RelativeSize,
						TextTransparency = UseStyleResult.Theme.TextDefault.Transparency,
						TextXAlignment = if IsIncoming then Enum.TextXAlignment.Left else Enum.TextXAlignment.Right,
						TextYAlignment = Enum.TextYAlignment.Top
					}),
					ShimmerName = if Flag then ReactModule.createElement(Skeleton, {
						LayoutOrder = 2,
						AnchorPoint = if IsIncoming then Vector2.new(0, 0) else Vector2.new(1, 0),
						Position = if IsIncoming then UDim2.fromScale(0, 0) else UDim2.fromScale(1, 0),
						Size = UDim2.new(0, ChatMessageContainerConstantsModule.SHIMMER_WIDTH, 0, ChatMessageContainerConstantsModule.SHIMMER_HEIGHT)
					}) else nil
				}),
				MessageWithIcons = ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = 2,
					AutomaticSize = Enum.AutomaticSize.Y,
					Size = if FFlagAppChatConsoleFocusFixesModule then UDim2.new(1, 0, 0, 0) else UDim2.new(1, JoinResult.isIncoming and -NewLeft or 0, 0, 0),
					Selectable = if FFlagAppChatConsoleFocusFixesModule then not IsVisibilityMatch and not IsDescendant else nil,
					ref = if FFlagAppChatConsoleFocusFixesModule then v1 else nil,
					[ReactModule.Event.SelectionGained] = if FFlagAppChatConsoleFocusFixesModule then UseResult4 else nil
				}, {
					Layout = ReactModule.createElement("UIListLayout", {
						SortOrder = Enum.SortOrder.LayoutOrder,
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Left1,
						VerticalAlignment = Enum.VerticalAlignment.Center,
						Padding = UDim.new(0, 10),
						ItemLineAlignment = Enum.ItemLineAlignment.Center
					}),
					PickerBubbleSpace = if Y then ReactModule.createElement("UISizeConstraint", { MinSize = Vector2.new(0, Y) }) else nil,
					Message = JoinResult.renderMessage({
						LayoutOrder = if JoinResult.isIncoming then 1 else 2,
						[ReactModule.Event.InputBegan] = UseResult9,
						[ReactModule.Event.InputEnded] = UseResult10,
						[ReactModule.Event.TouchTap] = UseResult13,
						[ReactModule.Event.MouseButton1Down] = UseResult14,
						ref = if FFlagAppChatEnableReactions then UseRefResult3 else nil,
						Visible = if FFlagAppChatEnableReactions then not HasY else nil
					}, {
						isPressed = UseStateResult3,
						Icons = UseMemoResult2,
						bubbleRef = if FFlagAppChatConsoleFocusFixesModule then UseRefResult1 else nil,
						ref = UseRefResult
					}),
					MessageFtuxTooltip = if JoinResult.isLastIncomingChatMessage and not IsVisibilityMatch then ReactModule.createElement(MessageFtuxTooltip, {
						variant = MessageFtuxTooltipVariant.Replies,
						messageRef = UseRefResult,
						isReversed = JoinResult.isIncoming
					}) else nil
				}),
				MessageReactionChip = if Inverted then ReactModule.createElement(MessageReactionChipModule, {
					layoutOrder = 3,
					conversationId = JoinResult.conversationId,
					messageId = JoinResult.messageId,
					isIncoming = JoinResult.isIncoming,
					isHidden = HasY
				}) else nil
			})
		})
		
		return if IsVisibilityMatch then Frame else ReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y",
			ClipsDescendants = false,
			LayoutOrder = 2,
			ZIndex = 2
		}, {
			ReplyIconFilled = ReactModule.createElement(FoundationModule.Icon, {
				ZIndex = 1,
				name = UseMemoResult.iconName,
				size = FoundationModule.Enums.IconSize.Medium,
				variant = FoundationModule.Enums.IconVariant.Filled,
				AnchorPoint = UseMemoResult.iconAnchorPoint,
				Position = MapResult2,
				style = MapResult
			}),
			Content = Frame
		})
	end
	
	ReactModule.useEffect(function()
		-- upvalues: AppChatEnableRepliesUIIxpEnabled2 (upval), JoinResult (copy), IXPService (upval), AppChatEnableRepliesUIIxpLayer1 (upval)
		if AppChatEnableRepliesUIIxpEnabled2 and JoinResult.isLastIncomingChatMessage then
			IXPService:LogFlagLinkedUserLayerExposure(AppChatEnableRepliesUIIxpLayer1)
		end
	end, { JoinResult.isLastIncomingChatMessage })
	
	return ReactModule.createElement(TextButton, {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		Text = if GetFFlagDebugAppChatModule() then "" else nil,
		[ReactModule.Event.Activated] = if GetFFlagDebugAppChatModule() then UseResult3 else nil
	}, {
		Layout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Left1,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		DateTime = JoinResult.showDateTime and ReactModule.createElement(SystemMessageModule, {
			LayoutOrder = 1,
			Text = JoinResult.sent:GetLongRelativeTime(),
			maxWidth = ChatMessageContainerConstantsModule.DATETIME_MAX_WIDTH
		}),
		MessageWithAvatar = renderMessage(),
		Notice = UseStateResult1 and ReactModule.createElement(NoticeTextModule, {
			LayoutOrder = 3,
			Font = JoinResult.Font,
			HorizontalAlignment = Left1,
			Text = MessageId,
			TextColor3 = if IsVisibilityMatch then UseTokensResult.Color.Content.Muted.Color3 else JoinResult.moderated and UseStyleResult.Theme.Alert.Color or UseStyleResult.Theme.UIDefault.Color,
			TextTransparency = if IsVisibilityMatch then UseTokensResult.Color.Content.Muted.Transparency else JoinResult.moderated and UseStyleResult.Theme.Alert.Transparency or UseStyleResult.Theme.UIDefault.Transparency,
			TextXAlignment = JoinResult.isIncoming and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right,
			TextSize = UseTokensResult.Typography.CaptionSmall.FontSize,
			margin = {
				bottom = 0,
				top = UseTokensResult.Padding.Small,
				left = JoinResult.isIncoming and NewLeft + ChatMessageContainerConstantsModule.NOTICE_HORIZONTAL_PADDING or 0,
				right = if JoinResult.isIncoming then 0 else UseChatPagePaddingModuleResult.right or 0
			},
			maxWidth = JoinResult.parentWidth,
			width = UDim.new(1, JoinResult.isIncoming and -NewLeft or 0)
		}),
		debug = JoinResult.debugElement or nil
	})
end

return ChatMessageContainer