-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local PromiseModule = require(Parent.Promise)
local TModule = require(Parent.t)
local GetFFlagLuaIdentityProtocolModule = require(script.Parent.Flags.getFFlagLuaIdentityProtocol)
local GetFFlagLuaIdentityGetSMSOTPFunction = require(Parent.SharedFlags).GetFFlagLuaIdentityGetSMSOTP
local GetFFlagLuaIdentityGetPhoneNumberFunction = require(Parent.SharedFlags).GetFFlagLuaIdentityGetPhoneNumber
local GetFFlagLuaIdentityVerifySNAFunction = require(Parent.SharedFlags).GetFFlagLuaIdentityVerifySNA
local _ = require(script.Parent.IdentityProtocolTypes)
local StrictInterfaceResult = TModule.strictInterface({ result = TModule.optional(TModule.string) })
local Module = {
	GET_PHONE_NUMBER_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "IdentityProtocol",
		methodName = "getPhoneNumber",
		validateParams = TModule.table
	},
	GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "IdentityProtocol",
		methodName = "getPhoneNumber",
		validateParams = StrictInterfaceResult
	},
	SUPPORTS_GET_PHONE_NUMBER_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "IdentityProtocol",
		methodName = "supportsGetPhoneNumber",
		validateParams = TModule.table
	},
	SUPPORTS_GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "IdentityProtocol",
		methodName = "supportsGetPhoneNumber",
		validateParams = TModule.table
	},
	GET_SMS_OTP_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "IdentityProtocol",
		methodName = "getSMSOTP",
		validateParams = TModule.table
	},
	GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "IdentityProtocol",
		methodName = "getSMSOTP",
		validateParams = StrictInterfaceResult
	},
	SUPPORTS_GET_SMS_OTP_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "IdentityProtocol",
		methodName = "supportsGetSMSOTP",
		validateParams = TModule.table
	},
	SUPPORTS_GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "IdentityProtocol",
		methodName = "supportsGetSMSOTP",
		validateParams = TModule.table
	},
	SUPPORTS_VERIFY_SNA_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "IdentityProtocol",
		methodName = "supportsVerifySNA",
		validateParams = TModule.table
	},
	SUPPORTS_VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "IdentityProtocol",
		methodName = "supportsVerifySNA",
		validateParams = TModule.table
	},
	VERIFY_SNA_METHOD_REQUEST_DESCRIPTOR = {
		protocolName = "IdentityProtocol",
		methodName = "verifySNA",
		validateParams = TModule.table
	},
	VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR = {
		protocolName = "IdentityProtocol",
		methodName = "verifySNA",
		validateParams = TModule.table
	}
}
Module.__index = Module

function Module.new()
	-- upvalues: MessageBus (copy), Module (copy)
	return (setmetatable({ subscriber = MessageBus.Subscriber.new() }, Module))
end

function Module:supportsVerifySNA()
	-- upvalues: GetFFlagLuaIdentityProtocolModule (copy), GetFFlagLuaIdentityVerifySNAFunction (copy), PromiseModule (copy), MessageBus (copy)
	if GetFFlagLuaIdentityProtocolModule() and GetFFlagLuaIdentityVerifySNAFunction() then
		local NewPromise = PromiseModule.new(function(Callback, _)
			-- upvalues: self (copy)
			local SupportsVerifySnaMethodResponseDescriptor = self.SUPPORTS_VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR
			self.subscriber:subscribeProtocolMethodResponse(SupportsVerifySnaMethodResponseDescriptor, function(p1)
				-- upvalues: self (upval), SupportsVerifySnaMethodResponseDescriptor (copy), Callback (copy)
				self.subscriber:unsubscribeToProtocolMethodResponse(SupportsVerifySnaMethodResponseDescriptor)
				Callback(p1.support)
			end)
		end)
		MessageBus.publishProtocolMethodRequest(self.SUPPORTS_VERIFY_SNA_METHOD_REQUEST_DESCRIPTOR, {}, {})
		
		return NewPromise
	else
		return PromiseModule.resolve(false)
	end
end

function Module:verifySNA(p1)
	-- upvalues: GetFFlagLuaIdentityProtocolModule (copy), GetFFlagLuaIdentityVerifySNAFunction (copy), PromiseModule (copy), MessageBus (copy)
	if GetFFlagLuaIdentityProtocolModule() and GetFFlagLuaIdentityVerifySNAFunction() then
		local NewPromise = PromiseModule.new(function(Callback, _)
			-- upvalues: self (copy)
			local VerifySnaMethodResponseDescriptor = self.VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR
			self.subscriber:subscribeProtocolMethodResponse(VerifySnaMethodResponseDescriptor, function(p2)
				-- upvalues: self (upval), VerifySnaMethodResponseDescriptor (copy), Callback (copy)
				self.subscriber:unsubscribeToProtocolMethodResponse(VerifySnaMethodResponseDescriptor)
				Callback(p2.result)
			end)
		end)
		MessageBus.publishProtocolMethodRequest(self.VERIFY_SNA_METHOD_REQUEST_DESCRIPTOR, p1, {})
		
		return NewPromise
	else
		return PromiseModule.resolve(false)
	end
end

function Module:getPhoneNumber()
	-- upvalues: GetFFlagLuaIdentityProtocolModule (copy), GetFFlagLuaIdentityGetPhoneNumberFunction (copy), PromiseModule (copy), MessageBus (copy)
	if GetFFlagLuaIdentityProtocolModule() and GetFFlagLuaIdentityGetPhoneNumberFunction() then
		local NewPromise = PromiseModule.new(function(Callback, _)
			-- upvalues: self (copy)
			local GetPhoneNumberMethodResponseDescriptor = self.GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR
			self.subscriber:subscribeProtocolMethodResponse(GetPhoneNumberMethodResponseDescriptor, function(p1)
				-- upvalues: self (upval), GetPhoneNumberMethodResponseDescriptor (copy), Callback (copy)
				self.subscriber:unsubscribeToProtocolMethodResponse(GetPhoneNumberMethodResponseDescriptor)
				Callback(p1.result)
			end)
		end)
		MessageBus.publishProtocolMethodRequest(self.GET_PHONE_NUMBER_METHOD_REQUEST_DESCRIPTOR, { includeStatus = false }, {})
		
		return NewPromise
	else
		return PromiseModule.resolve()
	end
end

function Module:supportsGetPhoneNumber()
	-- upvalues: GetFFlagLuaIdentityProtocolModule (copy), GetFFlagLuaIdentityGetPhoneNumberFunction (copy), PromiseModule (copy), MessageBus (copy)
	if GetFFlagLuaIdentityProtocolModule() and GetFFlagLuaIdentityGetPhoneNumberFunction() then
		local NewPromise = PromiseModule.new(function(Callback, _)
			-- upvalues: self (copy)
			local SupportsGetPhoneNumberMethodResponseDescriptor = self.SUPPORTS_GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR
			self.subscriber:subscribeProtocolMethodResponse(SupportsGetPhoneNumberMethodResponseDescriptor, function(p1)
				-- upvalues: self (upval), SupportsGetPhoneNumberMethodResponseDescriptor (copy), Callback (copy)
				self.subscriber:unsubscribeToProtocolMethodResponse(SupportsGetPhoneNumberMethodResponseDescriptor)
				Callback(p1.support)
			end)
		end)
		MessageBus.publishProtocolMethodRequest(self.SUPPORTS_GET_PHONE_NUMBER_METHOD_REQUEST_DESCRIPTOR, { includeStatus = false }, {})
		
		return NewPromise
	else
		return PromiseModule.resolve()
	end
end

function Module:getSMSOTP()
	-- upvalues: GetFFlagLuaIdentityProtocolModule (copy), GetFFlagLuaIdentityGetSMSOTPFunction (copy), PromiseModule (copy), MessageBus (copy)
	if GetFFlagLuaIdentityProtocolModule() and GetFFlagLuaIdentityGetSMSOTPFunction() then
		local NewPromise = PromiseModule.new(function(Callback, _)
			-- upvalues: self (copy)
			local GetSmsOtpMethodResponseDescriptor = self.GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR
			self.subscriber:subscribeProtocolMethodResponse(GetSmsOtpMethodResponseDescriptor, function(p1)
				-- upvalues: self (upval), GetSmsOtpMethodResponseDescriptor (copy), Callback (copy)
				self.subscriber:unsubscribeToProtocolMethodResponse(GetSmsOtpMethodResponseDescriptor)
				Callback(p1.result)
			end)
		end)
		MessageBus.publishProtocolMethodRequest(self.GET_SMS_OTP_METHOD_REQUEST_DESCRIPTOR, { includeStatus = false }, {})
		
		return NewPromise
	else
		return PromiseModule.resolve()
	end
end

function Module:supportsGetSMSOTP()
	-- upvalues: GetFFlagLuaIdentityProtocolModule (copy), GetFFlagLuaIdentityGetSMSOTPFunction (copy), PromiseModule (copy), MessageBus (copy)
	if GetFFlagLuaIdentityProtocolModule() and GetFFlagLuaIdentityGetSMSOTPFunction() then
		local NewPromise = PromiseModule.new(function(Callback, _)
			-- upvalues: self (copy)
			local SupportsGetSmsOtpMethodResponseDescriptor = self.SUPPORTS_GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR
			self.subscriber:subscribeProtocolMethodResponse(SupportsGetSmsOtpMethodResponseDescriptor, function(p1)
				-- upvalues: self (upval), SupportsGetSmsOtpMethodResponseDescriptor (copy), Callback (copy)
				self.subscriber:unsubscribeToProtocolMethodResponse(SupportsGetSmsOtpMethodResponseDescriptor)
				Callback(p1.support)
			end)
		end)
		MessageBus.publishProtocolMethodRequest(self.SUPPORTS_GET_SMS_OTP_METHOD_REQUEST_DESCRIPTOR, { includeStatus = false }, {})
		
		return NewPromise
	else
		return PromiseModule.resolve()
	end
end

Module.default = Module.new()

return Module