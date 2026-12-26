-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script.Parent.Parent.ES7Types)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ _weakMap = setmetatable({}, { __mode = "k" }) }, Module))
end

function Module:get(p1)
	return self._weakMap[p1]
end

function Module:set(p1, p2)
	self._weakMap[p1] = p2
	
	return self
end

function Module:has(p1): boolean
	return self._weakMap[p1] ~= nil
end

return Module