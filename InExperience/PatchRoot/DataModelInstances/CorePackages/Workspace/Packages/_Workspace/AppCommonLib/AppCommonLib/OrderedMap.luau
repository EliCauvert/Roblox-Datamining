-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Module = {}
Module.__index = Module

function Module.new(GetId, SortPredicate, ...)
	-- upvalues: Module (copy)
	local Data = {
		keys = {},
		values = {},
		getId = GetId,
		sortPredicate = SortPredicate
	}
	setmetatable(Data, Module)
	Module._InsertInPlace(Data, ...)
	
	return Data
end

function Module:Get(Key)
	return self.values[Key]
end

function Module:GetByIndex(p1)
	local Key = self.keys[p1]
	
	return if Key == nil then nil else self.values[Key]
end

function Module:GetIds()
	return self.keys
end

function Module:Length(): number
	return #self.keys
end

function Module:Delete(...)
	-- upvalues: Module (copy)
	local NewModule = Module.new(self.getId, self.sortPredicate)
	local Selected = select("#", ...)
	
	for i, Value in pairs(self.values) do
		NewModule.values[i] = Value
	end
	for i1 = 1, Selected do
		NewModule.values[select(i1, ...)] = nil
	end
	for _, Key in ipairs(self.keys) do
		if NewModule.values[Key] ~= nil then
			NewModule.keys[#NewModule.keys + 1] = Key
		end
	end
	return NewModule
end

function Module:Insert(...)
	-- upvalues: Module (copy)
	local CopyResult = self:_Copy()
	Module._InsertInPlace(CopyResult, ...)
	
	return CopyResult
end

function Module:First()
	if self.keys[1] then
		return self:Get(self.keys[1])
	else
		return nil
	end
end

function Module:Last()
	local CountKeys = #self.keys
	
	if self.keys[CountKeys] then
		return self:Get(self.keys[CountKeys])
	else
		return nil
	end
end

function Module:CreateIterator()
	local Index = 0
	local CountKeys = #self.keys
	
	return function()
		-- upvalues: Index (ref), CountKeys (copy), self (copy)
		Index += 1
		
		if Index <= CountKeys then
			local Key = self.keys[Index]
			
			return Key, self.values[Key], Index
		else
			return nil, nil, nil
		end
	end
end

function Module:CreateReverseIterator()
	local A = #self.keys + 1
	
	return function()
		-- upvalues: A (ref), self (copy)
		A -= 1
		
		if A > 0 then
			local Key = self.keys[A]
			
			return Key, self.values[Key], A
		else
			return nil, nil, nil
		end
	end
end

function Module:Map(Callback)
	-- upvalues: Module (copy)
	local NewModule = Module.new(self.getId, self.sortPredicate)
	
	for i, Value in self:CreateIterator() do
		NewModule:_InsertInPlaceUnsorted(Callback(Value, i))
	end
	NewModule:_Sort()
	
	return NewModule
end

function Module:Merge(...)
	local CopyResult = nil
	
	for i = 1, select("#", ...) do
		local Selected = select(i, ...)
		
		if Selected:Length() > 0 then
			if not CopyResult then
				CopyResult = self:_Copy()
			end
			for _, Value in Selected:CreateIterator() do
				CopyResult:_InsertInPlaceUnsorted(Value)
			end
		end
	end
	if CopyResult then
		CopyResult:_Sort()
		
		return CopyResult
	else
		return self
	end
end

function Module:_Copy()
	-- upvalues: Module (copy)
	local NewModule = Module.new(self.getId, self.sortPredicate)
	
	for i, Key in ipairs(self.keys) do
		NewModule.keys[i] = Key
	end
	for i1, Value in pairs(self.values) do
		NewModule.values[i1] = Value
	end
	return NewModule
end

function Module:_InsertInPlaceUnsorted(...)
	for i = 1, select("#", ...) do
		local Selected = select(i, ...)
		local Id = self.getId(Selected)
		
		if not self.values[Id] then
			table.insert(self.keys, Id)
		end
		self.values[Id] = Selected
	end
end

function Module:_Sort()
	table.sort(self.keys, function(A, B)
		-- upvalues: self (copy)
		return self.sortPredicate(self.values[A], self.values[B])
	end)
end

function Module:_InsertInPlace(...)
	self:_InsertInPlaceUnsorted(...)
	self:_Sort()
end

return Module