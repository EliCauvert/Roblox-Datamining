-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	local p2 = p1 or {}
	setmetatable(p2, { __index = Module })
	
	return p2
end

function Module:GetItem(p1)
	return self[p1]
end

function Module:SetItem(Key, p1)
	self[Key] = tostring(p1)
end

function Module:flush() end

return Module