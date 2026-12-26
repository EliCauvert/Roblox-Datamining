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
		invitedAtTimestampMs = p2.invitedAtTimestampMs or 333333,
		userId = p2.userId or 11111111
	}))
end

function Module.format(p1)
	-- upvalues: Module (copy)
	return (Module.new({
		invitedAtTimestampMs = p1.invitedAtTimestampMs,
		userId = p1.userId
	}))
end

Module.isValid = TModule.interface({
	invitedAtTimestampMs = TModule.number,
	userId = TModule.number
})

return Module