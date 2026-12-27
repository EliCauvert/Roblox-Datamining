local Parent = script:FindFirstAncestor("AppChat").Parent
local _ = require(Parent.AppChatNetworking)

return require(Parent.Rodux).makeActionCreator(script.Name, function(ConversationId, List, NewerBoundaryId)
	local Messages = {}
	local t = {}
	
	for _, value in List do
		if value.id and not t[value.id] then
			t[value.id] = true
			table.insert(Messages, value)
		end
	end
	return {
		conversationId = ConversationId,
		messages = Messages,
		newerBoundaryId = NewerBoundaryId
	}
end)