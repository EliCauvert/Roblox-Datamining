local AppChat = script:FindFirstAncestor("AppChat")
local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)
local UseIsUserPendingModule = require(AppChat.Hooks.useIsUserPending)

return function(p1): boolean
	-- upvalues: ConversationChannelsModule (copy), UseIsUserPendingModule (copy)
	if p1.source == "friends" then
		return true
	else
		local IsParticipantPendingStatusMatch = p1.participantPendingStatus == ConversationChannelsModule.UserPendingStatus.Pending
		
		return not UseIsUserPendingModule(p1) and not IsParticipantPendingStatusMatch
	end
end