-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local _ = require(script:FindFirstAncestor("FriendsChat").Parent.AppChat.GetConversationListStore)
local SerializeParticipantIdsForTelemetryModule = require(script.Parent.Parent.App.serializeParticipantIdsForTelemetry)

local function indexOfConversation(List, Id)
	for i, Value in List do
		if Value.id == Id then
			return i
		end
	end
	return 0
end

return function(p1, List, IsFiltered)
	-- upvalues: SerializeParticipantIdsForTelemetryModule (copy)
	local Data = {
		isFiltered = IsFiltered,
		conversationListCount = #List,
		selectedConversationId = p1.id
	}
	local Id = p1.id
	local SelectedIndex = 0
	
	for i, Value in List do
		if Value.id == Id then
			SelectedIndex = i
			break
		end
	end
	Data.selectedIndex = SelectedIndex
	Data.hasUnreadMessages = p1.hasUnreadMessages
	Data.selectedConversationModerationType = p1.moderationType
	Data.selectedConversationUserPendingStatus = p1.userPendingStatus
	Data.participantUserIds = SerializeParticipantIdsForTelemetryModule(p1.participants)
	Data.osaAcknowledgementStatus = p1.osaAcknowledgementStatus
	
	return Data
end