local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreensModule = require(AppChat.EnumScreens)
local _ = require(AppChat.types)
local UseAppPolicyModule = require(AppChat.Hooks.useAppPolicy)
local UseIsExternalNavigationAvailableModule = require(AppChat.Hooks.useIsExternalNavigationAvailable)
local ConversationModule = require(AppChat.Models.Conversation)
local CryoModule = require(Parent.Cryo)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local InputHandlersModule = require(Parent.InputHandlers)
local ReactModule = require(Parent.React)
local _ = require(Parent.ReactFocusNavigation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local UseConversationSelectorModule = if FFlagAppChatUseSignalsForConversationsModule then require(AppChat.Hooks.useConversationSelector) else nil
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigableSurfaceWrapper = FocusNavigationUtilsModule.FocusNavigableSurfaceWrapper
local AppFocusRoot = FocusNavigationUtilsModule.AppFocusRoot
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local UseGetFriendshipStatusFunction = require(Parent.FriendsHydrationReact).useGetFriendshipStatus
local MemoFunction = ReactModule.memo
local ParticipantDialogDeprecatedModule = require(script.Parent.ParticipantDialogDeprecated)
local PlayerContextualMenuWrapperModule = require(script.Parent.PlayerContextualMenuWrapper)
local config = {
	conversationId = nil,
	participantId = nil,
	showRemoveUserButton = false,
	isWideMode = false,
	viewProfileText = "Feature.Chat.Label.ViewProfile",
	chatText = "CommonUI.Features.Label.Chat",
	reportUserText = "Feature.Chat.Action.ReportUser",
	removeFromGroupText = "Feature.Chat.Action.RemoveFromGroup",
	cancelText = "Feature.Chat.Action.Cancel",
	openViewProfile = nil,
	openChat = nil,
	openReportUser = nil,
	openRemoveUserDialog = nil,
	onDismiss = function() end
}
local config1 = { skipFetch = true }

local function selectIsGroupConversation(p1): boolean
	-- upvalues: ConversationModule (copy)
	return p1 ~= nil and p1.conversationType == ConversationModule.Type.MULTI_USER_CONVERSATION
end

function ParticipantDialogContainerDeprecated(p1)
	-- upvalues: CryoModule (copy), config (copy), UseAppPolicyModule (copy), FFlagAppChatUseSignalsForConversationsModule (copy), UseConversationSelectorModule (copy), selectIsGroupConversation (copy), UseSelectorFunction (copy), ConversationModule (copy), UseGetFriendshipStatusFunction (copy), config1 (copy), UseLocalizationFunction (copy), UseIsExternalNavigationAvailableModule (copy), EnumScreensModule (copy), ReactModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), AppFocusRoot (copy), FocusNavigableSurfaceIdentifierEnum (copy), PlayerContextualMenuWrapperModule (copy), FocusNavigableSurfaceWrapper (copy), ParticipantDialogDeprecatedModule (copy)
	local JoinResult = CryoModule.Dictionary.join(config, p1)
	local UseAppPolicyModuleResult = UseAppPolicyModule(function(p2)
		return p2.getChatViewProfileOption()
	end)
	local UseConversationSelectorModuleResult = if FFlagAppChatUseSignalsForConversationsModule then UseConversationSelectorModule(JoinResult.conversationId, selectIsGroupConversation) else UseSelectorFunction(function(p2): boolean
		-- upvalues: JoinResult (copy), ConversationModule (upval)
		local Conversations = p2.ChatAppReducer and p2.ChatAppReducer.Conversations
		local Conversation = Conversations and Conversations[JoinResult.conversationId]
		
		return Conversation and Conversation.conversationType == ConversationModule.Type.MULTI_USER_CONVERSATION
	end)
	local IsUseGetFriendshipStatusResultMatch = UseGetFriendshipStatusFunction(JoinResult.participantId, if UseConversationSelectorModuleResult then nil else config1) == Enum.FriendStatus.Friend
	local ShowChatButton: boolean = if UseConversationSelectorModuleResult and IsUseGetFriendshipStatusResultMatch then true else false
	local UseLocalizationResult = UseLocalizationFunction({
		viewProfileText = JoinResult.viewProfileText,
		chatText = JoinResult.chatText,
		reportUserText = JoinResult.reportUserText,
		removeFromGroupText = JoinResult.removeFromGroupText,
		cancelText = JoinResult.cancelText
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), JoinResult (copy)
		return {
			[FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlersModule.onRelease(function(p2)
					-- upvalues: JoinResult (upval)
					JoinResult.onDismiss()
					p2:cancel()
				end)
			}
		}
	end, { JoinResult.onDismiss })
	local JoinResult1 = CryoModule.Dictionary.join(JoinResult, UseLocalizationResult, {
		showViewProfileButton = UseAppPolicyModuleResult,
		showChatButton = ShowChatButton,
		isWideMode = JoinResult.isWideMode
	})
	
	return if UseIsExternalNavigationAvailableModule({ EnumScreensModule.ViewUserProfile })[EnumScreensModule.ViewUserProfile] then ReactModule.createElement(FocusNavigableSurfaceWrapper, {
		isAutoFocusRoot = true,
		isFocusable = true,
		isIsolated = true,
		customEventHandlers = UseMemoResult,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp
	}, {
		ReactModule.createElement(ParticipantDialogDeprecatedModule, JoinResult1)
	}) else ReactModule.createElement(AppFocusRoot, {
		isAutoFocusRoot = true,
		isFocusable = true,
		isIsolated = true,
		shouldRestoreFocus = false,
		customEventHandlers = UseMemoResult,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp
	}, {
		ReactModule.createElement(PlayerContextualMenuWrapperModule, {
			conversationId = JoinResult.conversationId,
			participantId = JoinResult.participantId,
			onDismiss = JoinResult.onDismiss,
			openRemoveUserDialog = JoinResult.openRemoveUserDialog,
			removeFromGroupText = UseLocalizationResult.removeFromGroupText,
			openReportUser = JoinResult.openReportUser,
			showRemoveUserButton = JoinResult.showRemoveUserButton,
			openBlockingModal = JoinResult.openBlockingModal
		})
	})
end

return MemoFunction(ParticipantDialogContainerDeprecated)