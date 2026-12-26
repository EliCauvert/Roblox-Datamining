-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local TModule = require(script:FindFirstAncestor("CurrencyTransfers").Parent.t)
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
	return (Module.new({ success = (p1 or {}).success or true }))
end

function Module.format(p1)
	-- upvalues: Module (copy)
	return (Module.new({ success = p1.success }))
end

Module.isValid = TModule.strictInterface({ success = TModule.boolean })

return Module