-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local PromiseModule = require(Parent.Promise)
local TModule = require(Parent.t)
local _ = require(script.Parent.SMSProtocolTypes)
local Module = {
	SEND_SMS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "SMSProtocol",
		methodName = "sendSMS",
		validateParams = TModule.strictInterface({ address = TModule.string, message = TModule.string })
	},
	SEND_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "SMSProtocol",
		methodName = "sendSMS",
		validateParams = TModule.strictInterface({ sent = TModule.optional(TModule.boolean) })
	},
	SUPPORTS_SMS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "SMSProtocol",
		methodName = "supportsSMS",
		validateParams = TModule.table
	},
	SUPPORTS_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "SMSProtocol",
		methodName = "supportsSMS",
		validateParams = TModule.table
	}
}
Module.__index = Module

function Module.new()
	-- upvalues: MessageBus (copy), Module (copy)
	return (setmetatable({ subscriber = MessageBus.Subscriber.new() }, Module))
end

function Module:sendSMS(p1)
	-- upvalues: PromiseModule (copy), MessageBus (copy)
	local NewPromise = PromiseModule.new(function(Callback, _)
		-- upvalues: self (copy)
		local SendSmsProtocolMethodResponseDescriptor = self.SEND_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
		self.subscriber:subscribeProtocolMethodResponse(SendSmsProtocolMethodResponseDescriptor, function(p2)
			-- upvalues: self (upval), SendSmsProtocolMethodResponseDescriptor (copy), Callback (copy)
			self.subscriber:unsubscribeToProtocolMethodResponse(SendSmsProtocolMethodResponseDescriptor)
			Callback(p2)
		end)
	end)
	MessageBus.publishProtocolMethodRequest(self.SEND_SMS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, p1, {})
	
	return NewPromise
end

function Module:supportsSMS()
	-- upvalues: PromiseModule (copy), MessageBus (copy)
	local NewPromise = PromiseModule.new(function(Callback, _)
		-- upvalues: self (copy)
		local SupportsSmsProtocolMethodResponseDescriptor = self.SUPPORTS_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
		self.subscriber:subscribeProtocolMethodResponse(SupportsSmsProtocolMethodResponseDescriptor, function(p1)
			-- upvalues: self (upval), SupportsSmsProtocolMethodResponseDescriptor (copy), Callback (copy)
			self.subscriber:unsubscribeToProtocolMethodResponse(SupportsSmsProtocolMethodResponseDescriptor)
			Callback(p1.support)
		end)
	end)
	MessageBus.publishProtocolMethodRequest(self.SUPPORTS_SMS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, { includeStatus = false }, {})
	
	return NewPromise
end

Module.default = Module.new()

return Module