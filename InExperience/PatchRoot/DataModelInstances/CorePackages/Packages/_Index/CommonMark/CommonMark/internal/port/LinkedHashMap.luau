-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ _keys = {}, _present = {}, _values = {} }, Module))
end

function Module.newMap(p1)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	
	for i, Value in p1:entrySet() do
		NewModule:put(i, Value)
	end
	return NewModule
end

local Frozen = table.freeze((setmetatable({
	_keys = table.freeze({}),
	_present = table.freeze({}),
	_values = table.freeze({})
}, Module)))

function Module.of()
	-- upvalues: Frozen (copy)
	return Frozen
end

function Module:put(p2, p3)
	local Value = self._values[p2]
	
	if self._present[p2] == nil then
		table.insert(self._keys, p2)
		self._present[p2] = true
	end
	self._values[p2] = p3
	
	return Value
end

function Module:remove(Value)
	if self._present[Value] == nil then
		return nil
	else
		local Value1 = self._values[Value]
		table.remove(self._keys, table.find(self._keys, Value))
		self._present[Value] = nil
		self._values[Value] = nil
		
		return Value1
	end
end

function Module:get(p2)
	return self._values[p2]
end

function Module:containsKey(p2): boolean
	return self._present[p2] ~= nil
end

function Module:size(): number
	return #self._keys
end

function Module:isEmpty(): boolean
	return #self._keys == 0
end

function Module:entrySet()
	local Keys = self._keys
	local Values = self._values
	local Index = 0
	
	return function()
		-- upvalues: Index (ref), Keys (copy), Values (copy)
		Index += 1
		local Key = Keys[Index]
		
		if Key == nil then
			return nil, nil
		else
			return Key, Values[Key]
		end
	end
end

return Module