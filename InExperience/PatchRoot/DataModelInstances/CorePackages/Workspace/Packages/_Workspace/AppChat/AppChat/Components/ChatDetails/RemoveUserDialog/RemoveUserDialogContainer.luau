local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local PopulateUserWithStateModule = require(AppChat.Users.populateUserWithState)
local _ = require(AppChat.types)
local UseProfileNameModule = require(AppChat.Hooks.useProfileName)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local MemoFunction = ReactModule.memo
local UseCallbackFunction = ReactModule.useCallback
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseStateFunction = ReactModule.useState
local RemoveUserDialogLayoutModule = require(script.Parent.RemoveUserDialogLayout)
local GetFFlagIsSquadEnabledFunction = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagAppChatShowRemovedGroupMemberNameModule = require(AppChat.Flags.FFlagAppChatShowRemovedGroupMemberName)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local UseConversationSelectorModule = if FFlagAppChatUseSignalsForConversationsModule then require(AppChat.Hooks.useConversationSelector) else nil
local config = {
	participantId = nil,
	titleKey = "Feature.Chat.Action.RemoveUser",
	cancelTitleKey = "Feature.Chat.Action.Cancel",
	confirmationTitleKey = "Feature.Chat.Action.Remove",
	failureTitleKey = "Feature.Chat.Heading.FailedToRemoveUser",
	failureButtonKey = "Feature.Chat.Action.Confirm",
	onModalClose = function() end,
	messageKey = if GetFFlagIsSquadEnabledFunction() then "Feature.Chat.Message.RemoveUser.V2" else "Feature.Chat.Message.RemoveUser",
	failureBodyKey = if GetFFlagIsSquadEnabledFunction() then "Feature.Chat.Message.FailedToRemoveUser.V2" else "Feature.Chat.Message.FailedToRemoveUser"
}

local function selectConversationTitle(p1)
	return if p1 then p1.title else nil
end

function RemoveUserDialogContainer(p1)
	-- upvalues: CryoModule (copy), config (copy), UseStateFunction (copy), UseDispatchFunction (copy), UseCallbackFunction (copy), AppChatNetworkingModule (copy), FFlagAppChatShowRemovedGroupMemberNameModule (copy), UseProfileNameModule (copy), FFlagAppChatUseSignalsForConversationsModule (copy), UseConversationSelectorModule (copy), selectConversationTitle (copy), UseSelectorFunction (copy), PopulateUserWithStateModule (copy), UseLocalizationFunction (copy), ReactModule (copy), RemoveUserDialogLayoutModule (copy)
	local JoinResult = CryoModule.Dictionary.join(config, p1)
	local UseStateResult, UseStateResult2 = UseStateFunction(true)
	local UseStateResult1, UseStateResult2_1 = UseStateFunction(false)
	local UseStateResult3, UseStateResult2_2 = UseStateFunction(false)
	local UseDispatchResult = UseDispatchFunction()
	local UseCallbackResult = UseCallbackFunction(function(p2, p3)
		-- upvalues: UseDispatchResult (copy), AppChatNetworkingModule (upval)
		return UseDispatchResult(AppChatNetworkingModule.rodux.RemoveUserFromConversation.API(p3, p2))
	end, { UseDispatchResult })
	local CombinedName = if FFlagAppChatShowRemovedGroupMemberNameModule then UseProfileNameModule(JoinResult.participantId).combinedName else nil
	local Config = if CombinedName == nil then nil else { names = { combinedName = CombinedName } }
	local Config1 = if FFlagAppChatUseSignalsForConversationsModule then {
		conversationTitle = UseConversationSelectorModule(JoinResult.conversationId, selectConversationTitle),
		targetUser = UseSelectorFunction(function(p2)
			-- upvalues: JoinResult (copy), PopulateUserWithStateModule (upval), Config (copy)
			return PopulateUserWithStateModule(p2, p2.Users[JoinResult.participantId], Config)
		end)
	} else UseSelectorFunction(function(p2)
		-- upvalues: JoinResult (copy), PopulateUserWithStateModule (upval), Config (copy)
		return {
			conversationTitle = (p2.ChatAppReducer.Conversations[JoinResult.conversationId] or { title = nil }).title,
			targetUser = PopulateUserWithStateModule(p2, p2.Users[JoinResult.participantId], Config)
		}
	end)
	
	return ReactModule.createElement(RemoveUserDialogLayoutModule, CryoModule.Dictionary.join(JoinResult, UseLocalizationFunction({
		failureTitleText = "Feature.Chat.Heading.FailedToRemoveUser",
		failureButtonText = "Feature.Chat.Action.Confirm",
		titleText = JoinResult.titleKey,
		bodyText = {
			if FFlagAppChatShowRemovedGroupMemberNameModule and Config1.targetUser.displayName == "" then "Feature.Squads.Description.RemoveFromChat" else JoinResult.messageKey,
			USERNAME = Config1.targetUser.displayName
		},
		cancelText = JoinResult.cancelTitleKey,
		confirmText = JoinResult.confirmationTitleKey,
		failureBodyText = {
			JoinResult.failureBodyKey,
			USERNAME = Config1.targetUser.displayName,
			CONVERSATION_TITLE = Config1.conversationTitle
		}
	}), Config1, {
		onActivated = UseCallbackFunction(function(): boolean
			-- upvalues: UseStateResult2_1 (copy), UseStateResult2 (copy), JoinResult (copy), UseCallbackResult (copy), UseStateResult2_2 (copy)
			UseStateResult2_1(true)
			UseStateResult2(false)
			local ConversationId = JoinResult.conversationId
			
			if ConversationId then
				UseCallbackResult(JoinResult.participantId, ConversationId):andThen(function()
					-- upvalues: JoinResult (upval)
					JoinResult.onModalClose()
				end):catch(function()
					-- upvalues: UseStateResult2_1 (upval), UseStateResult2 (upval), UseStateResult2_2 (upval)
					UseStateResult2_1(false)
					UseStateResult2(true)
					UseStateResult2_2(true)
				end)
			end
			return true
		end, { JoinResult.participantId, JoinResult.conversationId }),
		displayFailed = UseStateResult3,
		isModalVisible = UseStateResult,
		isLoading = UseStateResult1
	}))
end

return MemoFunction(RemoveUserDialogContainer)