-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local ByteFunction = string.byte
local Module = {}
Module.__index = Module
local Module1 = {}
Module1.__index = Module1

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({ _set = p1._set }, Module))
end

function Module:matches(p1): boolean
	return self._set[p1] == true
end

function Module:newBuilder()
	-- upvalues: Module1 (copy)
	return Module1.new(table.clone(self._set))
end

function Module.builder()
	-- upvalues: Module1 (copy)
	return Module1.new({})
end

function Module:builderMatcher()
	-- upvalues: Module1 (copy)
	return Module1.new(table.clone(self._set))
end

function Module1.new(_set)
	-- upvalues: Module1 (copy)
	return (setmetatable({ _set = _set }, Module1))
end

function Module1:c(p1: number)
	if p1 > 127 then
		error("Can only match ASCII characters")
	end
	self._set[p1] = true
	
	return self
end

function Module1:anyOf(p1)
	-- upvalues: ByteFunction (copy)
	for i = 0, #p1 - 1 do
		self:c(ByteFunction(p1, i + 1))
	end
	return self
end

function Module1:anyOfSet(List)
	for i in List do
		self:c(i)
	end
	return self
end

function Module1:range(p2, p3)
	for i = p2, p3 do
		self:c(i)
	end
	return self
end

function Module1.build(p4)
	-- upvalues: Module (copy)
	return Module.new(p4)
end

Module.Builder = Module1

return Module