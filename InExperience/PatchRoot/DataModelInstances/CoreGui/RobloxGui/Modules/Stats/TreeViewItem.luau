-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Module = {}
Module.__index = Module

function Module.new(_id, _parent)
	-- upvalues: Module (copy)
	local T = {}
	setmetatable(T, Module)
	T._id = _id
	T._parent = _parent
	T._children = {}
	
	return T
end

function Module:getValue()
	return self._value
end

function Module:getLabel()
	return self._label
end

function Module:getChildren()
	return self._children
end

function Module:getId()
	return self._id
end

function Module.getStackDepth(p1): number
	return if p1._parent == nil then 0 else 1 + p1._parent:getStackDepth()
end

function Module:setLabelAndValue(_label, _value)
	self._label = _label
	self._value = _value
end

function Module:getOrMakeChildById(Id)
	-- upvalues: Module (copy)
	for _, Child in ipairs(self._children) do
		if Child:getId() == Id then
			return Child
		end
	end
	local NewModule = Module.new(Id, self)
	table.insert(self._children, NewModule)
	
	return NewModule
end

function Module:removeChildren()
	if not self._children then return end
	for _, Child in ipairs(self._children) do
		Child:removeChildren()
	end
	self._id = nil
	self._parent = nil
	self._children = nil
end

function Module.removeChild(p1, Id)
	for _, Child in ipairs(p1._children) do
		if Child:getId() == Id then
			Child:removeChildren()
			break
		end
	end
end

return Module