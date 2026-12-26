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
		canSeeRegroupPromptToast = p2.canSeeRegroupPromptToast or false,
		canSeeRegroupJoinButton = p2.canSeeRegroupJoinButton or false
	}))
end

function Module.format(p1)
	-- upvalues: Module (copy)
	return (Module.new({
		canSeeRegroupPromptToast = p1.canSeeRegroupPromptToast,
		canSeeRegroupJoinButton = p1.canSeeRegroupJoinButton
	}))
end

Module.isValid = TModule.interface({
	canSeeRegroupPromptToast = TModule.boolean,
	canSeeRegroupJoinButton = TModule.boolean
})

return Module