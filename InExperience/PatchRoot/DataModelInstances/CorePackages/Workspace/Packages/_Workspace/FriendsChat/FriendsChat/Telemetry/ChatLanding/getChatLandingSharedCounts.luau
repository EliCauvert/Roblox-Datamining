-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ConversationChannelsModule = require(Parent.AppChat.ConversationChannels)
local _ = require(Parent.AppChat.GetConversationListStore)
local IsUserPendingModule = require(Parent.AppChat.isUserPending)

return function(p1)
	-- upvalues: IsUserPendingModule (copy), ConversationChannelsModule (copy)
	local p2 = p1 or {}
	local PendingConversationCount = 0
	local UnfilteredConversationCount = 0
	
	for _, Value in p2 do
		if IsUserPendingModule(Value) then
			PendingConversationCount += 1
		end
		if Value.moderationType == ConversationChannelsModule.ModerationType.TrustedComms then
			UnfilteredConversationCount += 1
		end
	end
	return {
		chatLandingListCount = #p2,
		pendingConversationCount = PendingConversationCount,
		unfilteredConversationCount = UnfilteredConversationCount
	}
end