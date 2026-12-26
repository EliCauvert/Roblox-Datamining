-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Dev = _G.__DEV__
local Parent = script.Parent
local Parent1 = Parent.Parent
local InspectModule = require(Parent.inspect)
local IsArrayModule = require(Parent.Array.isArray)
local ForEachModule = require(Parent.Array.forEach)
local FromStringModule = require(Parent.Array.from.fromString)
local _ = require(Parent1.ES7Types)
local Module = {
	__iter = function(p1)
		return next, p1._array
	end,
	__tostring = function(p1): string
		-- upvalues: InspectModule (copy)
		local Text = "Set "
		
		if #p1._array > 0 then
			Text ..= "(" .. tostring(#p1._array) .. ") "
		end
		return Text .. InspectModule(p1._array)
	end
}
Module.__index = Module

function Module.new(Tbl)
	-- upvalues: IsArrayModule (copy), Dev (copy), FromStringModule (copy), Module (copy)
	local _map = {}
	local _array = nil
	
	if Tbl == nil then
		_array = {}
	else
		local v1 = nil
		
		if typeof(Tbl) == "table" then
			if IsArrayModule(Tbl) then
				v1 = table.clone(Tbl)
			else
				local Meta = getmetatable(Tbl)
				
				if Meta and rawget(Meta, "__iter") then
					v1 = Tbl
				elseif Dev then
					error("cannot create array from an object-like table")
				end
			end
		elseif typeof(Tbl) == "string" then
			v1 = FromStringModule(Tbl)
		else
			error(("cannot create array from value of type `%s`"):format((typeof(Tbl))))
		end
		if v1 then
			_array = table.create(#v1)
			
			for _, Value in v1 do
				if not _map[Value] then
					_map[Value] = true
					table.insert(_array, Value)
				end
			end
		else
			_array = {}
		end
	end
	return (setmetatable({ size = #_array, _map = _map, _array = _array }, Module))
end

function Module:add(p1)
	if not self._map[p1] then
		self.size += 1
		self._map[p1] = true
		table.insert(self._array, p1)
	end
	return self
end

function Module:clear()
	self.size = 0
	table.clear(self._map)
	table.clear(self._array)
end

function Module:delete(Value): boolean
	if not self._map[Value] then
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

function Module:forEach(Callback, p1)
	-- upvalues: ForEachModule (copy)
	if typeof(Callback) ~= "function" then
		error("callback is not a function")
	end
	ForEachModule(self._array, function(p2)
		-- upvalues: p1 (copy), Callback (copy), self (copy)
		if p1 == nil then
			Callback(p2, p2, self)
		else
			Callback(p1, p2, p2, self)
		end
	end)
end

function Module:has(p1): boolean
	return self._map[p1] ~= nil
end

function Module:ipairs()
	-- upvalues: Dev (copy)
	if Dev then
		warn(debug.traceback("`for _,_ in mySet:ipairs() do` is deprecated and will be removed in a future release, please use `for _,_ in mySet do` instead\n", 2))
	end
	return ipairs(self._array)
end

return Module