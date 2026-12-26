-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local HttpService = game:GetService("HttpService")
local ReactModule = require(Parent.React)
local ChatConversationTelemetryEventsModule = require(script.Parent.Parent.ChatConversationTelemetryEvents)
local ChatConversationTelemetryLayerModule = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local EnumsModule = require(AppChat.MessageData.Enums)
local GetConversationMessageStoreModule = require(AppChat.Stores.GetConversationMessageStore)
local _ = require(script.Parent.ReactionTelemetryConstants)
local UseGetConversationFromIdModule = require(AppChat.Hooks.useGetConversationFromId)
local UseRecipientIdsModule = require(AppChat.Hooks.useRecipientIds)
local CreateTelemetryEmitterModule = require(AppChat.Telemetry.createTelemetryEmitter)

local function encodeJson(p1)
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(HttpService.JSONEncode, HttpService, p1)
	
	return if Success then Result else nil
end

return function(p1, Message_id)
	-- upvalues: ReactModule (copy), ChatConversationTelemetryLayerModule (copy), UseRecipientIdsModule (copy), UseGetConversationFromIdModule (copy), HttpService (copy), GetConversationMessageStoreModule (copy), EnumsModule (copy), CreateTelemetryEmitterModule (copy), ChatConversationTelemetryEventsModule (copy)
	local UseContextResult = ReactModule.useContext(ChatConversationTelemetryLayerModule.Context)
	local Success, Result = pcall(HttpService.JSONEncode, HttpService, (UseRecipientIdsModule(UseGetConversationFromIdModule(p1))))
	local Result1 = (if Success then Result else nil) or "[]"
	
	return ReactModule.useCallback(function(Event_type, Component, Emoji_id, p2)
		-- upvalues: GetConversationMessageStoreModule (upval), Message_id (copy), HttpService (upval), EnumsModule (upval), Result1 (copy), CreateTelemetryEmitterModule (upval), UseContextResult (copy), ChatConversationTelemetryEventsModule (upval)
		local Message = GetConversationMessageStoreModule(false).getMessage(Message_id, false)
		local SenderUserId = if Message then Message.sender_user_id else nil
		local Data = {
			event_id = HttpService:GenerateGUID(false),
			event_type = Event_type,
			component = Component,
			emoji_id = Emoji_id,
			message_id = Message_id,
			message_sender_user_id = if SenderUserId then tostring(SenderUserId) else nil,
			is_locked = Message ~= nil and Message.visibility == EnumsModule.MessageVisibility.Hidden,
			recipient_ids = Result1
		}
		local Result2 = nil
		
		if p2 then
			local Success, Result = pcall(HttpService.JSONEncode, HttpService, p2)
			Result2 = if Success then Result else nil
		else
			Result2 = nil
		end
		Data.extra_json = Result2
		CreateTelemetryEmitterModule(UseContextResult).emit(ChatConversationTelemetryEventsModule.FriendsChatReaction, Data)
	end, { UseContextResult, Message_id, Result1 })
end