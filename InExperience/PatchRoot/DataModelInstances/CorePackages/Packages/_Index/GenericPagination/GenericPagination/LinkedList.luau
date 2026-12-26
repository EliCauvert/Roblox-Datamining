-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Module = {}
Module.__index = Module

function Module.createNode(Value)
	-- upvalues: Module (copy)
	local Data = { previous = nil, next = nil, value = Value }
	setmetatable(Data, Module)
	
	return Data
end

function Module.CreateNext(Previous, p1)
	-- upvalues: Module (copy)
	local Previous1 = {
		previous = Previous,
		next = Previous.next,
		value = p1 or {}
	}
	
	if Previous.next then
		Previous.next.previous = Previous1
	end
	setmetatable(Previous1, Module)
	Previous.next = Previous1
	
	return Previous1
end

function Module.CreatePrevious(p1, p2)
	-- upvalues: Module (copy)
	local Previous = { previous = p1.previous, next = p1, value = p2 or {} }
	
	if p1.previous then
		p1.previous.next = Previous
	end
	setmetatable(Previous, Module)
	p1.previous = Previous
	
	return Previous
end

return Module