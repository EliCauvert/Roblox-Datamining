local Parent = script.Parent
local ForEachModule = require(Parent.Array.forEach)
local MapModule1 = require(Parent.Array.map)
local _ = require(Parent.types)
local MapModule = {}

function MapModule.new(Entry)
	-- upvalues: MapModule (copy)
	local _map = {}
	local _array = nil
	
	if Entry == nil then
		_array = {}
	else
		if _G.__DEV__ then
			local ValueType = typeof(Entry)
			
			if ValueType == "table" then
				if #Entry > 0 and typeof(Entry[1]) ~= "table" then
					error("cannot create Map from {K, V} form, it must be { {K, V}... }")
				end
			else
				error(("cannot create array from value of type `%s`"):format(ValueType))
			end
		end
		local Copy = table.clone(Entry)
		_array = table.create(#Copy)
		
		for _, value in Copy do
			local v1 = value[1]
			
			if _G.__DEV__ and v1 == nil then
				error("cannot create Map from a table that isn't an array.")
			end
			local Entry1 = value[2]
			
			if _map[v1] == nil then
				table.insert(_array, v1)
			end
			_map[v1] = Entry1
		end
	end
	return (setmetatable({ size = #_array, _map = _map, _array = _array }, MapModule))
end

function MapModule:set(p1, p2)
	if self._map[p1] == nil then
		self.size += 1
		table.insert(self._array, p1)
	end
	self._map[p1] = p2
	
	return self
end

function MapModule:get(p1)
	return self._map[p1]
end

function MapModule:clear()
	local v2 = table
	self.size = 0
	v2.clear(self._map)
	v2.clear(self._array)
end

function MapModule:delete(Value): boolean
	if self._map[Value] == nil then
		return false
	end
	self.size -= 1
	self._map[Value] = nil
	local FoundIndex: number? = table.find(self._array, Value)
	
	if FoundIndex then
		table.remove(self._array, FoundIndex)
	end
	return true
end

function MapModule:forEach(Callback, p1)
	-- upvalues: ForEachModule (copy)
	if _G.__DEV__ and typeof(Callback) ~= "function" then
		error("callback is not a function")
	end
	ForEachModule(self._array, function(p2)
		-- upvalues: self (copy), p1 (copy), Callback (copy)
		local MapEntry = self._map[p2]
		
		if p1 == nil then
			Callback(MapEntry, p2, self)
			
			return
		else
			Callback(p1, MapEntry, p2, self)
		end
	end)
end

function MapModule:has(p1): boolean
	return self._map[p1] ~= nil
end

function MapModule:keys()
	return self._array
end

function MapModule:values()
	-- upvalues: MapModule1 (copy)
	return MapModule1(self._array, function(p1)
		-- upvalues: self (copy)
		return self._map[p1]
	end)
end

function MapModule:entries()
	-- upvalues: MapModule1 (copy)
	return MapModule1(self._array, function(p1)
		-- upvalues: self (copy)
		return { p1, self._map[p1] }
	end)
end

function MapModule:ipairs()
	if _G.__DEV__ then
		warn(debug.traceback("`for _,_ in myMap:ipairs() do` is deprecated and will be removed in a future release, please use `for _,_ in myMap do` instead\n", 2))
	end
	return ipairs(self:entries())
end

function MapModule:__iter()
	return next, self:entries()
end

function MapModule.__index(p1, p2)
	-- upvalues: MapModule (copy)
	local RawValue = rawget(MapModule, p2)
	
	return if RawValue == nil then MapModule.get(p1, p2) else RawValue
end

function MapModule:__newindex(p1, p2)
	self:set(p1, p2)
end

return MapModule