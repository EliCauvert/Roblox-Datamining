-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Chat = game:GetService("Chat")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local MessageCreatorModules = ClientChatModules:WaitForChild("MessageCreatorModules")
local UtilModule = require(MessageCreatorModules:WaitForChild("Util"))
local Parent = script.Parent
local _ = require(ClientChatModules:WaitForChild("ChatSettings"))
local ObjectPoolModule = require(Parent:WaitForChild("ObjectPool"))
local _ = require(Parent:WaitForChild("MessageSender"))
local Module = {}
Module.__index = Module

function mergeProps(List, p1)
	if not List then return end
	for i, Value in pairs(List) do
		p1[i] = Value
	end
end

function ReturnToObjectPoolRecursive(Object, p2)
	local Children = Object:GetChildren()
	
	for i = 1, #Children do
		ReturnToObjectPoolRecursive(Children[i], p2)
	end
	Object.Parent = nil
	p2:ReturnInstance(Object)
end

function GetMessageCreators()
	-- upvalues: MessageCreatorModules (copy), UtilModule (copy)
	local T = {}
	local Children = MessageCreatorModules:GetChildren()
	
	for i = 1, #Children do
		if Children[i]:IsA("ModuleScript") and Children[i].Name ~= "Util" then
			local Module = require(Children[i])
			T[Module[UtilModule.KEY_MESSAGE_TYPE]] = Module[UtilModule.KEY_CREATOR_FUNCTION]
		end
	end
	return T
end

function Module.WrapIntoMessageObject(p3, p4, p5)
	-- upvalues: UtilModule (copy)
	return {
		ID = p4.ID,
		BaseFrame = p5[UtilModule.KEY_BASE_FRAME],
		BaseMessage = if UtilModule.KEY_BASE_MESSAGE then p5[UtilModule.KEY_BASE_MESSAGE] else nil,
		UpdateTextFunction = p5[UtilModule.KEY_UPDATE_TEXT_FUNC] or function()
			warn("NO MESSAGE RESIZE FUNCTION")
		end,
		GetHeightFunction = p5[UtilModule.KEY_GET_HEIGHT],
		FadeInFunction = p5[UtilModule.KEY_FADE_IN],
		FadeOutFunction = p5[UtilModule.KEY_FADE_OUT],
		UpdateAnimFunction = p5[UtilModule.KEY_UPDATE_ANIMATION],
		ObjectPool = p3.ObjectPool,
		Destroyed = false,
		Destroy = function(p6)
			ReturnToObjectPoolRecursive(p6.BaseFrame, p6.ObjectPool)
			p6.Destroyed = true
		end
	}
end

function Module.CreateMessageLabel_Chat(p3, p4, Channel, p5)
	-- upvalues: Chat (copy)
	p4.Channel = Channel
	local InvokeChatResult = nil
	pcall(function()
		-- upvalues: InvokeChatResult (ref), Chat (upval), p4 (copy)
		InvokeChatResult = Chat:InvokeChatCallback(Enum.ChatCallbackType.OnClientFormattingMessage, p4)
	end)
	p4.ExtraData = p4.ExtraData or {}
	mergeProps(InvokeChatResult, p4.ExtraData)
	local MessageType = p4.MessageType
	
	if p3.MessageCreators[MessageType] then
		local v1 = p3.MessageCreators[MessageType](p4, Channel, p5)
		
		if v1 then
			return p3:WrapIntoMessageObject(p4, v1)
		end
	elseif p3.DefaultCreatorType then
		local v2 = p3.MessageCreators[p3.DefaultCreatorType](p4, Channel, p5)
		
		if v2 then
			return p3:WrapIntoMessageObject(p4, v2)
		end
	else
		error("No message creator available for message type: " .. MessageType)
	end
end

function Module.CreateMessageLabel(p3, p4, Channel)
	-- upvalues: Chat (copy)
	p4.Channel = Channel
	local InvokeChatResult = nil
	pcall(function()
		-- upvalues: InvokeChatResult (ref), Chat (upval), p4 (copy)
		InvokeChatResult = Chat:InvokeChatCallback(Enum.ChatCallbackType.OnClientFormattingMessage, p4)
	end)
	p4.ExtraData = p4.ExtraData or {}
	mergeProps(InvokeChatResult, p4.ExtraData)
	local MessageType = p4.MessageType
	
	if p3.MessageCreators[MessageType] then
		local v1 = p3.MessageCreators[MessageType](p4, Channel)
		
		if v1 then
			return p3:WrapIntoMessageObject(p4, v1)
		end
	elseif p3.DefaultCreatorType then
		local v2 = p3.MessageCreators[p3.DefaultCreatorType](p4, Channel)
		
		if v2 then
			return p3:WrapIntoMessageObject(p4, v2)
		end
	else
		error("No message creator available for message type: " .. MessageType)
	end
end

return {
	new = function()
		-- upvalues: Module (copy), ObjectPoolModule (copy), UtilModule (copy)
		local Meta = setmetatable({}, Module)
		Meta.ObjectPool = ObjectPoolModule.new(50)
		Meta.MessageCreators = GetMessageCreators()
		Meta.DefaultCreatorType = UtilModule.DEFAULT_MESSAGE_CREATOR
		UtilModule:RegisterObjectPool(Meta.ObjectPool)
		
		return Meta
	end,
	GetStringTextBounds = function(_, p3, p4, p5, p6)
		-- upvalues: UtilModule (copy)
		return UtilModule:GetStringTextBounds(p3, p4, p5, p6)
	end
}