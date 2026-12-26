-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local PromiseModule = require(Parent.Promise)
local TModule = require(Parent.t)
local _ = require(script.Parent.ContactsProtocolTypes)
local Module = {
	GET_CONTACTS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "ContactsProtocol",
		methodName = "getContacts",
		validateParams = TModule.table
	},
	GET_CONTACTS_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "ContactsProtocol",
		methodName = "getContacts",
		validateParams = TModule.strictInterface({
			firstName = TModule.optional(TModule.string),
			lastName = TModule.optional(TModule.string),
			phoneNumbers = TModule.optional(TModule.table)
		})
	},
	SUPPORTS_CONTACTS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "ContactsProtocol",
		methodName = "SupportsContacts",
		validateParams = TModule.table
	},
	SUPPORTS_CONTACTS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "ContactsProtocol",
		methodName = "SupportsContacts",
		validateParams = TModule.table
	}
}
Module.__index = Module

function Module.new()
	-- upvalues: MessageBus (copy), Module (copy)
	return (setmetatable({ subscriber = MessageBus.Subscriber.new() }, Module))
end

function Module:getContacts()
	-- upvalues: PromiseModule (copy), MessageBus (copy)
	local NewPromise = PromiseModule.new(function(Callback, _)
		-- upvalues: self (copy)
		local GetContactsRequestProtocolMethodResponseDescriptor = self.GET_CONTACTS_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
		self.subscriber:subscribeProtocolMethodResponse(GetContactsRequestProtocolMethodResponseDescriptor, function(p1)
			-- upvalues: self (upval), GetContactsRequestProtocolMethodResponseDescriptor (copy), Callback (copy)
			self.subscriber:unsubscribeToProtocolMethodResponse(GetContactsRequestProtocolMethodResponseDescriptor)
			Callback(p1)
		end)
	end)
	MessageBus.publishProtocolMethodRequest(self.GET_CONTACTS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, { includeVariable = false }, {})
	
	return NewPromise
end

function Module:supportsContacts()
	-- upvalues: PromiseModule (copy), MessageBus (copy)
	local NewPromise = PromiseModule.new(function(Callback, _)
		-- upvalues: self (copy)
		local SupportsContactsProtocolMethodResponseDescriptor = self.SUPPORTS_CONTACTS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
		self.subscriber:subscribeProtocolMethodResponse(SupportsContactsProtocolMethodResponseDescriptor, function(p1)
			-- upvalues: self (upval), SupportsContactsProtocolMethodResponseDescriptor (copy), Callback (copy)
			self.subscriber:unsubscribeToProtocolMethodResponse(SupportsContactsProtocolMethodResponseDescriptor)
			Callback(p1.support)
		end)
	end)
	MessageBus.publishProtocolMethodRequest(self.SUPPORTS_CONTACTS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, { includeStatus = false }, {})
	
	return NewPromise
end

Module.default = Module.new()

return Module