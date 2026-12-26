-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local RoduxCall = script:FindFirstAncestor("RoduxCall")
local Parent = RoduxCall.Parent
local Status = require(RoduxCall.Enums).Status
local TModule = require(Parent.t)
local Module = {}

function Module.new(p1)
	-- upvalues: Module (copy)
	assert(Module.isValid(p1))
	Module.__index = Module
	setmetatable(p1, Module)
	
	return p1
end

function Module.mock(p1)
	-- upvalues: Module (copy), Status (copy)
	local p2 = p1 or {}
	
	return (Module.new({
		status = p2.status or Status.Active,
		callerId = p2.callerId or 123,
		calleeId = p2.calleeId or 456,
		placeId = p2.placeId or 789,
		reservedServerAccessCode = p2.reservedServerAccessCode or nil,
		callId = p2.callId or nil,
		callerCombinedName = p2.callerCombinedName or nil,
		calleeCombinedName = p2.calleeCombinedName or nil,
		instanceId = p2.instanceId or nil,
		createdUtc = p2.createdUtc or 0,
		activeUtc = p2.activeUtc or 0
	}))
end

function Module.format(p1)
	-- upvalues: Module (copy)
	return (Module.new({
		status = p1.status,
		callerId = p1.callerId,
		calleeId = p1.calleeId,
		placeId = p1.placeId,
		reservedServerAccessCode = p1.reservedServerAccessCode,
		callId = p1.callId,
		callerCombinedName = p1.callerCombinedName,
		calleeCombinedName = p1.calleeCombinedName,
		instanceId = p1.instanceId,
		createdUtc = p1.createdUtc,
		activeUtc = p1.activeUtc
	}))
end

Module.isValid = TModule.strictInterface({
	status = TModule.string,
	callerId = TModule.optional(TModule.number),
	calleeId = TModule.optional(TModule.number),
	placeId = TModule.optional(TModule.number),
	reservedServerAccessCode = TModule.optional(TModule.string),
	callId = TModule.optional(TModule.string),
	callerCombinedName = TModule.optional(TModule.string),
	calleeCombinedName = TModule.optional(TModule.string),
	instanceId = TModule.optional(TModule.string),
	createdUtc = TModule.optional(TModule.number),
	activeUtc = TModule.optional(TModule.number)
})

return Module