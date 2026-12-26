-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagFriendsCallingClientGateDev = require(Parent.SharedFlags).FFlagFriendsCallingClientGate_DEV
local StartCallModule = require(Parent.FriendsCalling.startCall)
local FriendsCallingTelemetrySurfaceModule = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local GetOtherParticipantsModule = require(AppChat.Conversations.getOtherParticipants)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local ConversationRoduxSeedModule = require(AppChat.Utils.ConversationRoduxSeed)

local function toStartCallParams(ConversationId)
	-- upvalues: GetConversationStoreModule (copy), ConversationRoduxSeedModule (copy), Players (copy), GetOtherParticipantsModule (copy)
	local Conversation = GetConversationStoreModule(false).getConversation(ConversationId, false)
	
	return if ConversationRoduxSeedModule.isFriendsPlaceholderConversation(ConversationId, Conversation) then {
		participantIds = {
			(tonumber(GetOtherParticipantsModule(Conversation, Players.LocalPlayer.UserId)[1]))
		}
	} else { conversationId = ConversationId }
end

return function(ConversationId, p1)
	-- upvalues: FFlagFriendsCallingClientGateDev (copy), toStartCallParams (copy), StartCallModule (copy), FriendsCallingTelemetrySurfaceModule (copy)
	if FFlagFriendsCallingClientGateDev then
		StartCallModule(toStartCallParams(ConversationId), p1 or FriendsCallingTelemetrySurfaceModule.Chat, { conversationId = ConversationId })
	end
end