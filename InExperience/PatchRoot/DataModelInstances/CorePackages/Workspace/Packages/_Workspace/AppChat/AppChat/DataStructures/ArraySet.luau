-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Module = {}

function Module:__index(p1)
	-- upvalues: Module (copy)
	if type(p1) == "number" then
		return self:at(p1)
	else
		return Module[p1]
	end
end

function Module:__len()
	return self:size()
end

function Module:__newindex(p1, p2)
	self._indexToValue[p1] = p2
end

function Module.__iter(p1)
	local Index = 0
	
	return function()
		-- upvalues: Index (ref), p1 (copy)
		Index += 1
		
		return if Index <= p1._size then p1._indexToValue[Index] else nil
	end
end

function Module:add(p1): boolean
	if self._valueToIndex[p1] then
		return false
	else
		local NewSize = self._size + 1
		self._valueToIndex[p1] = NewSize
		self._indexToValue[NewSize] = p1
		self._size = NewSize
		
		return true
	end
end

function Module:prependAll(List): boolean
	local List1 = {}
	local T = {}
	
	for _, Value in List do
		if not self._valueToIndex[Value] and not T[Value] then
			T[Value] = true
			table.insert(List1, Value)
		end
	end
	if #List1 == 0 then
		return false
	end
	local CountList1 = #List1
	
	for i = self._size, 1, -1 do
		local IndexToValueEntry = self._indexToValue[i]
		self._indexToValue[i + CountList1] = IndexToValueEntry
		self._valueToIndex[IndexToValueEntry] = i + CountList1
	end
	for i, Value in List1 do
		self._indexToValue[i] = Value
		self._valueToIndex[Value] = i
	end
	self._size += CountList1
	
	return true
end

function Module:remove(p1): boolean
	if not self._valueToIndex[p1] then
		return false
	end
	local ValueToIndexEntry: number = self._valueToIndex[p1]
	self._valueToIndex[p1] = nil
	
	for i = ValueToIndexEntry + 1, self._size do
		local IndexToValueEntry = self._indexToValue[i]
		self._indexToValue[i - 1] = IndexToValueEntry
		self._valueToIndex[IndexToValueEntry] = i - 1
	end
	self._indexToValue[self._size] = nil
	self._size -= 1
	
	return true
end

function Module:has(p2): boolean
	return self._valueToIndex[p2] ~= nil
end

function Module:clear()
	self._valueToIndex = {}
	self._indexToValue = {}
	self._size = 0
end

function Module:size()
	return self._size
end

function Module.at(p2, p3: number)
	return if p3 < 1 or p2._size < p3 then nil else p2._indexToValue[p3]
end

function Module:indexOf(p2)
	return self._valueToIndex[p2]
end

function Module:toArray()
	return table.clone(self._indexToValue)
end

function Module:values()
	return self._indexToValue
end

function Module:clone()
	-- upvalues: Module (copy)
	return Module.new(self._indexToValue)
end

function Module.new(IndexToValue)
	-- upvalues: Module (copy)
	local Meta = setmetatable({ _size = 0, _valueToIndex = {}, _indexToValue = {} }, Module)
	
	if IndexToValue then
		for _, Value in IndexToValue do
			Meta:add(Value)
		end
	end
	return Meta
end

return Module