-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CommunicationChannelsTypesModule = require(script:FindFirstAncestor("FriendsChat").Parent.AppChat.CommunicationChannelsTypes)
local IgnoreInfo = { kind = "ignore", channelId = nil }
local Config = {
	MessageCreated = "fetchMessage",
	SystemMessageCreated = "fetchMessage",
	ChannelDeleted = "removeConversation",
	RemovedFromChannel = "removeConversation",
	ChannelArchived = "removeConversation",
	ChannelUpdated = "fetchConversationDetails",
	ParticipantsAdded = "fetchConversationDetails",
	ParticipantsRemoved = "fetchConversationDetails",
	ChannelMetadataUpdated = "fetchConversationDetails",
	AddedToChannel = "fetchConversationDetails",
	ChannelCreated = "fetchConversationDetails",
	ChannelUnarchived = "fetchConversationDetails",
	ChannelMarkedRead = "fetchConversationDetails"
}

return function(p1)
	-- upvalues: IgnoreInfo (copy), CommunicationChannelsTypesModule (copy), Config (copy)
	if p1 == nil then
		return IgnoreInfo
	elseif p1.ChannelVertical ~= "PlatformChat" then
		return IgnoreInfo
	elseif table.find(CommunicationChannelsTypesModule.ChannelTypeAllowlist, p1.ChannelType) == nil then
		return IgnoreInfo
	else
		local Setting = Config[p1.Type]
		
		if Setting == nil then
			return IgnoreInfo
		else
			local ChannelId = p1.ChannelId
			
			return if ChannelId == nil or ChannelId == "" then IgnoreInfo else { kind = Setting, channelId = ChannelId }
		end
	end
end