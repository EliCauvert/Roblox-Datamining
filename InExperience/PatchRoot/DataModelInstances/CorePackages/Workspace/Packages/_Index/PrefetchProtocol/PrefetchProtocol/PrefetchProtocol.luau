-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local TModule = require(Parent.t)
local _ = require(script.Parent.PrefetchProtocolTypes)
local Module = {
	POP_GUID_DESCRIPTOR = {
		fid = MessageBus.getMessageId("Prefetch", "popPendingPrefetchGuid"),
		validateParams = TModule.table
	}
}
Module.__index = Module

function Module.new(p1)
	-- upvalues: MessageBus (copy), Module (copy)
	local Data = { messageBus = p1 or MessageBus }
	setmetatable(Data, Module)
	
	return Data
end

function Module:popPendingPrefetchGuid()
	return self.messageBus.call(self.POP_GUID_DESCRIPTOR, {})
end

Module.default = Module.new()

return Module