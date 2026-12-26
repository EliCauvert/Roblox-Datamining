-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local AppChatNetworkingModule = require(AppChat.Parent.AppChatNetworking)
local NewResult = require(AppChat.Logger):new(script.Name)
local MessageModelModule = require(AppChat.Models.MessageModel)
local SendChatMessagePolicyModule = require(script.Parent.SendChatMessagePolicy)
local Meta = setmetatable({}, SendChatMessagePolicyModule)
Meta.__index = Meta

function Meta.new(p1, p2, MessageText, MessageText1, Decorators)
	-- upvalues: NewResult (copy), SendChatMessagePolicyModule (copy)
	NewResult:info("New policy constructed for conversationId: {} messageText: {}, replyingToId: {}", p2, MessageText, if MessageText1 then MessageText1.id else nil)
	local NewResult1 = SendChatMessagePolicyModule:new(p2, MessageText1)
	setmetatable(NewResult1, p1)
	NewResult1.messageText = MessageText
	NewResult1.decorators = Decorators
	
	return NewResult1
end

function Meta:sendMessage(_)
	-- upvalues: NewResult (copy), AppChatNetworkingModule (copy)
	NewResult:info("sendMessage - conversationId: {} messageText: {}, replyingToId: {}", self.conversationId, self.messageText, if self.replyingToMessage then self.replyingToMessage.id else nil)
	
	return AppChatNetworkingModule.http.SendChatTextMessage(nil, self.conversationId, self.messageText, if self.replyingToMessage then self.replyingToMessage.id else nil)
end

function Meta:sendingMessagePayload()
	-- upvalues: MessageModelModule (copy)
	return {
		messageType = MessageModelModule.MessageTypes.PlainText,
		content = self.messageText
	}
end

return Meta