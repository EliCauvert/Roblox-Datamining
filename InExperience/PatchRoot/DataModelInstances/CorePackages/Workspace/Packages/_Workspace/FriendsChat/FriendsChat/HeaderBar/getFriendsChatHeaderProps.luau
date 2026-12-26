-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ExpChatConversationListAdapterModule = require(script.Parent.Parent.ConversationList.ExpChatConversationListAdapter)

local function getParticipantUserIds(p1)
	local Numbers = {}
	local Participants = p1.participants
	
	if Participants == nil then
		return Numbers
	end
	for _, Participant in Participants do
		local Number: number? = tonumber(Participant)
		
		if Number ~= nil then
			table.insert(Numbers, Number)
		end
	end
	return Numbers
end

return function(p2, _)
	-- upvalues: getParticipantUserIds (copy), ExpChatConversationListAdapterModule (copy)
	return {
		participantUserIds = getParticipantUserIds(p2),
		titleText = ExpChatConversationListAdapterModule.getConversationTitle(p2)
	}
end