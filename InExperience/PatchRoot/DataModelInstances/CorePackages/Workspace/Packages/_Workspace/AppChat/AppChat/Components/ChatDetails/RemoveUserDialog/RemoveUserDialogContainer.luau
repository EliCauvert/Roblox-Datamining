-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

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
local Data = {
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

function RemoveUserDialogContainer(p1)
	-- upvalues: CryoModule (copy), Data (copy), UseStateFunction (copy), UseDispatchFunction (copy), UseCallbackFunction (copy), AppChatNetworkingModule (copy), FFlagAppChatShowRemovedGroupMemberNameModule (copy), UseProfileNameModule (copy), UseSelectorFunction (copy), PopulateUserWithStateModule (copy), UseLocalizationFunction (copy), ReactModule (copy), RemoveUserDialogLayoutModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, p1)
	local UseStateResult, UseStateResult2 = UseStateFunction(true)
	local UseStateResult1, UseStateResult2_1 = UseStateFunction(false)
	local UseStateResult3, UseStateResult2_2 = UseStateFunction(false)
	local UseDispatchResult = UseDispatchFunction()
	local UseCallbackResult = UseCallbackFunction(function(p2, p3)
		-- upvalues: UseDispatchResult (copy), AppChatNetworkingModule (upval)
		return UseDispatchResult(AppChatNetworkingModule.rodux.RemoveUserFromConversation.API(p3, p2))
	end, { UseDispatchResult })
	local CombinedName = if FFlagAppChatShowRemovedGroupMemberNameModule then UseProfileNameModule(JoinResult.participantId).combinedName else nil
	local Data1 = if CombinedName == nil then nil else { names = { combinedName = CombinedName } }
	local UseSelectorResult = UseSelectorFunction(function(p2)
		-- upvalues: JoinResult (copy), PopulateUserWithStateModule (upval), Data1 (copy)
		return {
			conversationTitle = (p2.ChatAppReducer.Conversations[JoinResult.conversationId] or { title = nil }).title,
			targetUser = PopulateUserWithStateModule(p2, p2.Users[JoinResult.participantId], Data1)
		}
	end)
	local FeatureSquadsDescriptionRemoveFromChat = if FFlagAppChatShowRemovedGroupMemberNameModule and UseSelectorResult.targetUser.displayName == "" then "Feature.Squads.Description.RemoveFromChat" else JoinResult.messageKey
	local UseCallbackResult1 = UseCallbackFunction(function(): boolean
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
	end, { JoinResult.participantId, JoinResult.conversationId })
	local UseLocalizationResult = UseLocalizationFunction({
		failureTitleText = "Feature.Chat.Heading.FailedToRemoveUser",
		failureButtonText = "Feature.Chat.Action.Confirm",
		titleText = JoinResult.titleKey,
		bodyText = {
			FeatureSquadsDescriptionRemoveFromChat,
			USERNAME = UseSelectorResult.targetUser.displayName
		},
		cancelText = JoinResult.cancelTitleKey,
		confirmText = JoinResult.confirmationTitleKey,
		failureBodyText = {
			JoinResult.failureBodyKey,
			USERNAME = UseSelectorResult.targetUser.displayName,
			CONVERSATION_TITLE = UseSelectorResult.conversationTitle
		}
	})
	
	return ReactModule.createElement(RemoveUserDialogLayoutModule, CryoModule.Dictionary.join(JoinResult, UseLocalizationResult, UseSelectorResult, {
		onActivated = UseCallbackResult1,
		displayFailed = UseStateResult3,
		isModalVisible = UseStateResult,
		isLoading = UseStateResult1
	}))
end

return MemoFunction(RemoveUserDialogContainer)