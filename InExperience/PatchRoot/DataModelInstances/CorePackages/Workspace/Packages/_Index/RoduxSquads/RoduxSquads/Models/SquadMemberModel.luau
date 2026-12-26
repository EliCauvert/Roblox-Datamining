-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local TModule = require(script:FindFirstAncestor("RoduxSquads").Parent.t)
local Module = {}

function Module.new(p1)
	-- upvalues: Module (copy)
	assert(Module.isValid(p1))
	Module.__index = Module
	setmetatable(p1, Module)
	
	return p1
end

function Module.mock(p1)
	-- upvalues: Module (copy)
	local p2 = p1 or {}
	
	return (Module.new({
		userId = p2.userId or 1234,
		partyVoiceEligible = p2.partyVoiceEligible or false
	}))
end

function Module.format(p1)
	-- upvalues: Module (copy)
	return (Module.new({
		userId = p1.userId,
		partyVoiceEligible = p1.partyVoiceEligible
	}))
end

Module.isValid = TModule.interface({
	userId = TModule.number,
	partyVoiceEligible = TModule.optional(TModule.boolean)
})

return Module