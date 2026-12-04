local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagFriendsCallingClientGateDEV = require(Parent.SharedFlags).FFlagFriendsCallingClientGate_DEV
local FFlagFriendsCallingDebugTraceLuaModule = require(Parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local LogFriendsCallingTelemetryModule = require(Parent.FriendsCalling.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(Parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(Parent.FriendsCalling.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurfaceModule = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local GetOtherParticipantsModule = require(AppChat.Conversations.getOtherParticipants)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local ConversationRoduxSeedModule = require(AppChat.Utils.ConversationRoduxSeed)
local LoggerModule = require(AppChat.Logger)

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
	-- upvalues: FFlagFriendsCallingClientGateDEV (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy), toStartCallParams (copy), LoggerModule (copy)
	if not FFlagFriendsCallingClientGateDEV then return end
	if FFlagFriendsCallingDebugTraceLuaModule then
		LogFriendsCallingTelemetryModule(p1 or FriendsCallingTelemetrySurfaceModule.Chat, FriendsCallingTelemetryEventModule.UserStartCall, FriendsCallingTelemetryEventTypeModule.UserAction, nil, { conversationId = ConversationId })
	end
	local FriendsCallingService = game:GetService("FriendsCallingService")
	local StartCallParams = toStartCallParams(ConversationId)
	local Success, Result = pcall(function()
		-- upvalues: FriendsCallingService (copy), StartCallParams (copy)
		FriendsCallingService:StartCall(StartCallParams)
	end)
	
	if not Success then
		if FFlagFriendsCallingDebugTraceLuaModule then
			LogFriendsCallingTelemetryModule(p1 or FriendsCallingTelemetrySurfaceModule.Chat, FriendsCallingTelemetryEventModule.UserStartCallFailed, FriendsCallingTelemetryEventTypeModule.Error, nil, {
				conversationId = ConversationId,
				error = tostring(Result)
			})
		end
		LoggerModule:debug(`FriendsCallingService:StartCall failed: {tostring(Result)}`)
	end
end