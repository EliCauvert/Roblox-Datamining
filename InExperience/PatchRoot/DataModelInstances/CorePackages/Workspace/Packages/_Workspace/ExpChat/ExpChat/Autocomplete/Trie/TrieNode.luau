-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Module = {}
Module.__index = Module

function Module.new(Data)
	-- upvalues: Module (copy)
	local T = {}
	setmetatable(T, Module)
	T.children = {}
	T.isEndOfWord = false
	T.data = Data
	
	return T
end

return Module