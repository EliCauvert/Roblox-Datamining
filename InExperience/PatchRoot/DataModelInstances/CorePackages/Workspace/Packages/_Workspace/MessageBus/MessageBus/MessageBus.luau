-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local MessageBusService = game:GetService("MessageBusService")
local _ = require(script.Parent.MessageBusTypes)
local DisableMessageBusUnSubscribeError = game:DefineFastFlag("DisableMessageBusUnSubscribeError", false)
local EnableMessageBusUnSubscribeErrorTelemetry = game:DefineFastFlag("EnableMessageBusUnSubscribeErrorTelemetry", false)
local Module = {}
Module.__index = Module

function Module.publish(p1, p2)
	-- upvalues: MessageBusService (copy)
	assert(p1.validateParams(p2))
	MessageBusService:Publish(p1.mid, p2)
end

function Module.publishProtocolMethodRequest(p1, Message, CustomTelemetryData)
	-- upvalues: MessageBusService (copy)
	assert(p1.validateParams(Message))
	MessageBusService:PublishProtocolMethodRequest(p1.protocolName, p1.methodName, Message, CustomTelemetryData)
end

function Module.publishProtocolMethodResponse(p1, Message, ResponseCode, CustomTelemetryData)
	-- upvalues: MessageBusService (copy)
	assert(p1.validateParams(Message))
	MessageBusService:PublishProtocolMethodResponse(p1.protocolName, p1.methodName, Message, ResponseCode, CustomTelemetryData)
end

function Module.getLast(p1)
	-- upvalues: MessageBusService (copy)
	local Last = MessageBusService:GetLast(p1.mid)
	
	if Last == nil then
		return nil
	else
		assert(p1.validateParams(Last))
		
		return Last
	end
end

function Module.getMessageId(DomainName, MessageName)
	-- upvalues: MessageBusService (copy)
	return MessageBusService:GetMessageId(DomainName, MessageName)
end

function Module.getProtocolMethodRequestMessageId(ProtocolName, MethodName)
	-- upvalues: MessageBusService (copy)
	return MessageBusService:GetProtocolMethodRequestMessageId(ProtocolName, MethodName)
end

function Module.getProtocolMethodResponseMessageId(ProtocolName, MethodName)
	-- upvalues: MessageBusService (copy)
	return MessageBusService:GetProtocolMethodResponseMessageId(ProtocolName, MethodName)
end

function Module.call(p1, Input)
	-- upvalues: MessageBusService (copy)
	assert(p1.validateParams(Input))
	
	return MessageBusService:Call(p1.fid, Input)
end

local Module1 = {}
Module1.__index = Module1

function Module1.new()
	-- upvalues: Module1 (copy)
	return (setmetatable({ connections = {} }, Module1))
end

function Module1.getSubscriptionCount(p1): number
	local Count = 0
	
	for _ in pairs(p1.connections) do
		Count += 1
	end
	return Count
end

function Module1:subscribe(p2, Callback, p3, p4)
	-- upvalues: MessageBusService (copy)
	local Sticky = p3 == nil or p3
	local p5 = p4 ~= nil and p4
	local Mid = p2.mid
	
	if self.connections[Mid] ~= nil then
		self:unsubscribe(p2)
	end
	self.connections[Mid] = MessageBusService:Subscribe(Mid, Callback, p5, Sticky)
end

function Module1:subscribeProtocolMethodRequest(p2, Callback, p3, p4)
	-- upvalues: Module (copy), MessageBusService (copy)
	local Sticky = p3 == nil or p3
	local p5 = p4 ~= nil and p4
	local ProtocolName = p2.protocolName
	local MethodName = p2.methodName
	local ProtocolMethodRequestMessageId = Module.getProtocolMethodRequestMessageId(ProtocolName, MethodName)
	
	if self.connections[ProtocolMethodRequestMessageId] ~= nil then
		self:unsubscribeWithMsgId(ProtocolMethodRequestMessageId)
	end
	self.connections[ProtocolMethodRequestMessageId] = MessageBusService:SubscribeToProtocolMethodRequest(ProtocolName, MethodName, Callback, p5, Sticky)
end

function Module1:subscribeProtocolMethodResponse(p2, Callback, p3, p4)
	-- upvalues: Module (copy), MessageBusService (copy)
	local Sticky = p3 == nil or p3
	local p5 = p4 ~= nil and p4
	local ProtocolName = p2.protocolName
	local MethodName = p2.methodName
	local ProtocolMethodResponseMessageId = Module.getProtocolMethodResponseMessageId(ProtocolName, MethodName)
	
	if self.connections[ProtocolMethodResponseMessageId] ~= nil then
		self:unsubscribeWithMsgId(ProtocolMethodResponseMessageId)
	end
	self.connections[ProtocolMethodResponseMessageId] = MessageBusService:SubscribeToProtocolMethodResponse(ProtocolName, MethodName, Callback, p5, Sticky)
end

function Module1:unsubscribeToProtocolMethodRequest(p2)
	-- upvalues: MessageBusService (copy)
	self:unsubscribeWithMsgId(MessageBusService:GetProtocolMethodRequestMessageId(p2.protocolName, p2.methodName))
end

function Module1:unsubscribeToProtocolMethodResponse(p2)
	-- upvalues: MessageBusService (copy)
	self:unsubscribeWithMsgId(MessageBusService:GetProtocolMethodResponseMessageId(p2.protocolName, p2.methodName))
end

function Module1:unsubscribe(p2)
	self:unsubscribeWithMsgId(p2.mid)
end

function Module1:unsubscribeWithMsgId(ProtocolMethodRequestMessageId)
	-- upvalues: DisableMessageBusUnSubscribeError (copy), EnableMessageBusUnSubscribeErrorTelemetry (copy), MessageBusService (copy)
	local Connection = self.connections[ProtocolMethodRequestMessageId]
	
	if Connection == nil then
		if not DisableMessageBusUnSubscribeError then
			error("unsubscribing from a message id not subscribed to: " .. ProtocolMethodRequestMessageId)
		else
			if EnableMessageBusUnSubscribeErrorTelemetry then
				MessageBusService:Call("Telemetry.logEventFromLua", {
					eventType = "RobloxTelemetry",
					config = {
						eventName = "MessageBusErrorEvent",
						throttlingPercentage = 10000,
						description = "Report MessageBus errors to Points\"",
						links = "",
						backends = { "Points" },
						lastUpdated = { 24, 11, 20 }
					},
					data = {
						standardizedFields = nil,
						eventContext = nil,
						customFields = {
							err = "unsubscribing from a message id not subscribed to: " .. ProtocolMethodRequestMessageId
						}
					}
				})
			end
			return
		end
	end
	self.connections[ProtocolMethodRequestMessageId] = nil
	Connection:Disconnect()
end

function Module1:unsubscribeFromAllMessages()
	for i, Connection in pairs(self.connections) do
		self.connections[i] = nil
		Connection:Disconnect()
	end
end

Module.Subscriber = Module1

return Module