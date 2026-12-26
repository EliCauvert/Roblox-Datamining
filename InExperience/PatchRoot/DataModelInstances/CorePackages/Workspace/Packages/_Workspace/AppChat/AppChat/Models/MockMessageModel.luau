-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local _DateTime = require(Parent.Time).DateTime
local GenerateStringIdFunction = require(Parent.AppCommonLib).GenerateStringId
local MessageModelModule = require(script.Parent.MessageModel)
local Module = {
	mock = function(List)
		-- upvalues: MessageModelModule (copy), GenerateStringIdFunction (copy), _DateTime (copy)
		local NewMessageModel = MessageModelModule.new()
		NewMessageModel.id = GenerateStringIdFunction()
		NewMessageModel.senderTargetId = GenerateStringIdFunction()
		NewMessageModel.conversationId = GenerateStringIdFunction()
		NewMessageModel.senderType = MessageModelModule.SenderTypes.User
		NewMessageModel.content = "MESSAGE CONTENT"
		NewMessageModel.messageType = MessageModelModule.MessageTypes.PlainText
		NewMessageModel.read = false
		NewMessageModel.sent = _DateTime.now()
		NewMessageModel.previousMessageId = nil
		NewMessageModel.filteredForReceivers = false
		
		if List ~= nil then
			for i, Value in pairs(List) do
				NewMessageModel[i] = Value
			end
		end
		return NewMessageModel
	end
}
setmetatable(Module, { __index = MessageModelModule })

return Module