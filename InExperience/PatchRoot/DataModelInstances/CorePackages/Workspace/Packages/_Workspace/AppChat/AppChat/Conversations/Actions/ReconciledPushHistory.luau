-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local _ = require(Parent.AppChatNetworking)

return require(Parent.Rodux).makeActionCreator(script.Name, function(ConversationId, List, NewerBoundaryId)
	local Messages = {}
	local T = {}
	
	for _, Value in List do
		if Value.id and not T[Value.id] then
			T[Value.id] = true
			table.insert(Messages, Value)
		end
	end
	return {
		conversationId = ConversationId,
		messages = Messages,
		newerBoundaryId = NewerBoundaryId
	}
end)