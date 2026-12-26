-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.networkingChatTypes)
local ChatUrlModule = require(Parent.CHAT_URL)

return function(p1)
	-- upvalues: ChatUrlModule (copy)
	return p1.roduxNetworking.POST({ Name = "MarkAsSeen" }, function(Callback, ConversationsToMarkSeen)
		-- upvalues: ChatUrlModule (upval)
		return Callback(ChatUrlModule):path("v2"):path("mark-as-seen"):body({ conversationsToMarkSeen = ConversationsToMarkSeen }):setStatusIds(ConversationsToMarkSeen)
	end)
end