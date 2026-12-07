local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatSharedModule = require(Parent.ExpChatShared)
local FriendsChatTabNameModule = require(Parent.FriendsChat.FriendsChatTabName)
local IsMessageForOpenChannelModule = require(ExpChat.isMessageForOpenChannel)
local SelectSelectedTabNameModule = require(ExpChat.selectSelectedTabName)

return function(TextChannel, p1)
	-- upvalues: ExpChatSharedModule (copy), SelectSelectedTabNameModule (copy), FriendsChatTabNameModule (copy), IsMessageForOpenChannelModule (copy)
	local Store = ExpChatSharedModule.context.store
	
	if Store == nil then
		return false
	else
		local State = Store:getState()
		
		return if State.ChatVisibility.isChatWindowEnabled.value then SelectSelectedTabNameModule(State) ~= FriendsChatTabNameModule and IsMessageForOpenChannelModule(State, { TextChannel = TextChannel }, p1) else false
	end
end