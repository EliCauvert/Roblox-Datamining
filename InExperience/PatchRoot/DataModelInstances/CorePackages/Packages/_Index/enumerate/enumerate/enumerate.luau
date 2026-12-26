-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local function strict(p1, p2)
	local p3 = p2 or tostring(p1)
	
	return (setmetatable(p1, {
		__index = function(_, p4)
			-- upvalues: p3 (copy)
			error(("%q (%s) is not a valid member of %s"):format(tostring(p4), typeof(p4), p3), 2)
		end,
		__newindex = function(_, p4, _)
			-- upvalues: p3 (copy)
			error(("%q (%s) is not a valid member of %s"):format(tostring(p4), typeof(p4), p3), 2)
		end
	}))
end

local function addEnumValue(Proxies, Proxies1, p1, Key, Key1)
	-- upvalues: strict (copy)
	local IsString = typeof(Key) == "string"
	assert(IsString, "Only string names are supported for enums!")
	
	if IsString then
		assert(Key ~= "fromRawValue", "fromRawValue is reserved")
		assert(Key ~= "isEnumValue", "isEnumValue is reserved")
		assert(Key ~= "allValues", "allValues is reserved")
	end
	assert(Proxies[Key] == nil, "Enum value names can only be used once!")
	assert(Proxies1[Key] == nil, "Enum values can only be used once!")
	local Proxy = newproxy(true)
	local Meta = getmetatable(Proxy)
	
	function Meta.__tostring(): string
		-- upvalues: p1 (copy), Key (copy)
		return ("%s.%s"):format(p1, Key)
	end
	
	Meta.__index = strict({
		rawValue = function()
			-- upvalues: Key1 (copy)
			return Key1
		end
	})
	Proxies[Key] = Proxy
	Proxies1[Key1] = Proxy
end

return function(p1, Entry)
	-- upvalues: addEnumValue (copy), strict (copy)
	assert(typeof(p1) == "string", "Bad argument #1 - enums must be created using a string name!")
	assert(typeof(Entry) == "table", "Bad argument #2 - enums must be created using a table!")
	local T = {}
	local T1 = {}
	
	if Entry[1] == nil then
		for i, Value1 in pairs(Entry) do
			addEnumValue(T, T1, p1, i, Value1)
		end
	else
		for _, Value in ipairs(Entry) do
			addEnumValue(T, T1, p1, Value, Value)
		end
	end
	function T.fromRawValue(p2)
		-- upvalues: T1 (copy)
		return T1[p2]
	end
	
	function T.isEnumValue(p2): boolean
		-- upvalues: T (copy)
		if typeof(p2) ~= "userdata" then
			return false
		end
		for _, Value in pairs(T) do
			if Value == p2 then
				return true
			end
		end
		return false
	end
	
	function T.allValues()
		-- upvalues: T1 (copy)
		local List = {}
		
		for _, Value in pairs(T1) do
			table.insert(List, Value)
		end
		return List
	end
	
	local Proxy = newproxy(true)
	local Meta = getmetatable(Proxy)
	Meta.__index = strict(T, p1)
	
	function Meta.__tostring()
		-- upvalues: p1 (copy)
		return p1
	end
	
	return Proxy
end