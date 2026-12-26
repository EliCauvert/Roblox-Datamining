-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystemModule.SduiActionType
local RecordModalSequenceResponseFunction = require(Parent.AppChatNetworking).http.RecordModalSequenceResponse
local GetSduiApiStoreFunction = require(Parent.SduiSharedUtilities).getSduiApiStore
local RecordedModalActionsModule = require(SocialServerDrivenUi.Common.recordedModalActions)

local function orNil(ConversationId) --[[ Line: 17 | Recovered 4 calls inlined by the compiler ]]
	return if typeof(ConversationId) == "string" and ConversationId ~= "" then ConversationId else nil
end

return function(p1, _, p2)
	-- upvalues: SduiErrorType (copy), SduiActionType (copy), RecordedModalActionsModule (copy), RecordModalSequenceResponseFunction (copy), GetSduiApiStoreFunction (copy), orNil (copy)
	local ActionParams = p1 and p1.actionParams or nil
	
	if ActionParams == nil then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing actionParams",
			name = SduiActionType.RecordPartyChatConversationUpsellAcknowledgement
		}, p2.appPage)
		
		return
	end
	local ModalAction = ActionParams.modalAction
	local RecordedModalAction = RecordedModalActionsModule.toRecordedModalAction(ModalAction)
	
	if RecordedModalAction == nil then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			propName = "modalAction",
			name = SduiActionType.RecordPartyChatConversationUpsellAcknowledgement,
			message = `Invalid or missing modalAction: {tostring(ModalAction)}`
		}, p2.appPage)
		
		return
	end
	local ModalSequence = ActionParams.modalSequence
	local OrNilResult = orNil(ModalSequence)
	
	if OrNilResult == nil then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing actionParam: modalSequence",
			propName = "modalSequence",
			name = SduiActionType.RecordPartyChatConversationUpsellAcknowledgement
		}, p2.appPage)
		
		return
	end
	local ModalVariant = ActionParams.modalVariant
	local OrNilResult1 = orNil(ModalVariant)
	local ConversationId = ActionParams.conversationId
	local OrNilResult2 = orNil(ConversationId)
	local FriendId = ActionParams.friendId
	local OrNilResult3 = orNil(FriendId)
	
	if OrNilResult2 == nil and OrNilResult3 == nil then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing actionParam: one of conversationId or friendId is required",
			propName = "conversationId",
			name = SduiActionType.RecordPartyChatConversationUpsellAcknowledgement
		}, p2.appPage)
		
		return
	end
	RecordModalSequenceResponseFunction(nil, {
		actionType = RecordedModalAction,
		modalSequence = OrNilResult,
		modalVariant = OrNilResult1,
		conversationId = OrNilResult2,
		friendId = if OrNilResult2 == nil then OrNilResult3 else nil
	}):catch(function(Err)
		-- upvalues: p2 (copy), SduiErrorType (upval), SduiActionType (upval)
		p2.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
			name = SduiActionType.RecordPartyChatConversationUpsellAcknowledgement,
			message = `RecordModalSequenceResponse failed: {tostring(Err)}`
		}, p2.appPage)
	end)
	
	if ModalAction == RecordedModalActionsModule.ModalAction.Close and p2.configKey ~= nil then
		local ClearConfigEntriesFunction: (any) -> () = GetSduiApiStoreFunction().clearConfigEntries
		
		if ClearConfigEntriesFunction then
			ClearConfigEntriesFunction(p2.configKey)
		end
	end
end