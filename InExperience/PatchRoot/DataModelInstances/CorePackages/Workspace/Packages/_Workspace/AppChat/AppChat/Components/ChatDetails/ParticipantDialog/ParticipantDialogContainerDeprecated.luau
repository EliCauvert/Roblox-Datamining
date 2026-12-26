-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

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
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigableSurfaceWrapper = FocusNavigationUtilsModule.FocusNavigableSurfaceWrapper
local AppFocusRoot = FocusNavigationUtilsModule.AppFocusRoot
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local UseGetFriendshipStatusFunction = require(Parent.FriendsHydrationReact).useGetFriendshipStatus
local MemoFunction = ReactModule.memo
local ParticipantDialogDeprecatedModule = require(script.Parent.ParticipantDialogDeprecated)
local PlayerContextualMenuWrapperModule = require(script.Parent.PlayerContextualMenuWrapper)
local Data = {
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
local Flags = { skipFetch = true }

function ParticipantDialogContainerDeprecated(p1)
	-- upvalues: CryoModule (copy), Data (copy), UseAppPolicyModule (copy), UseSelectorFunction (copy), ConversationModule (copy), UseGetFriendshipStatusFunction (copy), Flags (copy), UseLocalizationFunction (copy), UseIsExternalNavigationAvailableModule (copy), EnumScreensModule (copy), ReactModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), AppFocusRoot (copy), FocusNavigableSurfaceIdentifierEnum (copy), PlayerContextualMenuWrapperModule (copy), FocusNavigableSurfaceWrapper (copy), ParticipantDialogDeprecatedModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, p1)
	local UseAppPolicyModuleResult = UseAppPolicyModule(function(p2)
		return p2.getChatViewProfileOption()
	end)
	local UseSelectorResult = UseSelectorFunction(function(p2): boolean
		-- upvalues: JoinResult (copy), ConversationModule (upval)
		local Conversations = p2.ChatAppReducer and p2.ChatAppReducer.Conversations
		local Conversation = Conversations and Conversations[JoinResult.conversationId]
		
		return Conversation and Conversation.conversationType == ConversationModule.Type.MULTI_USER_CONVERSATION
	end)
	local IsUseGetFriendshipStatusResultMatch = UseGetFriendshipStatusFunction(JoinResult.participantId, if UseSelectorResult then nil else Flags) == Enum.FriendStatus.Friend
	local ShowChatButton: boolean = if UseSelectorResult and IsUseGetFriendshipStatusResultMatch then true else false
	local UseLocalizationResult = UseLocalizationFunction({
		viewProfileText = JoinResult.viewProfileText,
		chatText = JoinResult.chatText,
		reportUserText = JoinResult.reportUserText,
		removeFromGroupText = JoinResult.removeFromGroupText,
		cancelText = JoinResult.cancelText
	})
	local UseIsExternalNavigationAvailableModuleResult = UseIsExternalNavigationAvailableModule({ EnumScreensModule.ViewUserProfile })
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
	
	if UseIsExternalNavigationAvailableModuleResult[EnumScreensModule.ViewUserProfile] then
		return ReactModule.createElement(FocusNavigableSurfaceWrapper, {
			isAutoFocusRoot = true,
			isFocusable = true,
			isIsolated = true,
			customEventHandlers = UseMemoResult,
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp
		}, {
			ReactModule.createElement(ParticipantDialogDeprecatedModule, JoinResult1)
		})
	else
		return ReactModule.createElement(AppFocusRoot, {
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
end

return MemoFunction(ParticipantDialogContainerDeprecated)