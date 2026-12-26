-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local DebugLuaArgCheck = game:DefineFastFlag("DebugLuaArgCheck", false)
local IsStudio = game:GetService("RunService"):IsStudio()
local Module = {
	isEnabled = function()
		-- upvalues: DebugLuaArgCheck (copy), IsStudio (copy)
		return DebugLuaArgCheck or (_G.__TESTEZ_RUNNING_TEST__ or IsStudio)
	end
}

local function assert_(IsValueTypeMatch, Formatted) --[[ Line: 11 | Recovered 10 calls inlined by the compiler ]]
	-- upvalues: Module (copy)
	if Module.isEnabled() then
		assert(IsValueTypeMatch, Formatted)
	end
end

local function stubArgCheckFunction(): boolean
	return true
end

function Module.wrap(p1)
	-- upvalues: Module (copy), stubArgCheckFunction (copy)
	return if Module.isEnabled() then p1 else stubArgCheckFunction
end

function Module.isNonNegativeNumber(p1: number, p2): number
	-- upvalues: Module (copy), assert_ (copy)
	local Enabled: boolean = typeof(p1) == "number" and p1 >= 0
	local Formatted = string.format("expects %s to be a non-negative number!", p2)
	assert_(Enabled, Formatted)
	return p1
end

function Module.isType(p1, ValueType, p2)
	-- upvalues: Module (copy), assert_ (copy)
	local IsValueTypeMatch = typeof(p1) == ValueType
	local Formatted = string.format("expects %s to be a %s! it was: %s", p2, ValueType, (typeof(p1)))
	assert_(IsValueTypeMatch, Formatted)
	return p1
end

function Module.isInTypes(p1, List, p2)
	-- upvalues: Module (copy), assert_ (copy)
	for _, Value in ipairs(List) do
		if typeof(p1) == Value then
			return p1
		end
	end
	local Formatted = string.format("expects %s to be one of expectedTypes! it was: %s", p2, (typeof(p1)))
	assert_(false, Formatted)
	return p1
end

function Module.isTypeOrNil(p3, ValueType, p4)
	-- upvalues: Module (copy), assert_ (copy)
	local Enabled: boolean = p3 == nil or typeof(p3) == ValueType
	local Formatted = string.format("expects %s to be a %s! it was: %s", p4, ValueType, (typeof(p3)))
	assert_(Enabled, Formatted)
	return p3
end

function Module.isNotNil(p3, p4)
	-- upvalues: Module (copy), assert_ (copy)
	local Enabled = p3 ~= nil
	local Formatted = string.format("expects %s to be not nil!", p4)
	assert_(Enabled, Formatted)
	return p3
end

function Module.isNonEmptyString(p3, p4)
	-- upvalues: Module (copy), assert_ (copy)
	local Enabled: boolean = typeof(p3) == "string" and p3 ~= ""
	local Formatted = string.format("expects %s to be a non-empty string!", p4)
	assert_(Enabled, Formatted)
	return p3
end

function Module.isEqual(p3, p4, p5)
	-- upvalues: Module (copy), assert_ (copy)
	local Enabled = p3 == p4
	local Formatted = string.format("expects %s to equal %s! it was: %s", p5, tostring(p4), (tostring(p3)))
	assert_(Enabled, Formatted)
	return p3
end

function Module.representsInteger(p3, p4)
	-- upvalues: Module (copy), assert_ (copy)
	local Number: number? = tonumber(p3)
	local HasNumber = Number ~= nil
	local Formatted = string.format("expects %s to represent a number!", p4)
	assert_(HasNumber, Formatted)
	local IsNumberMatch = Number % 1 == 0
	local Formatted1 = string.format("expects %s to represent an integer!", p4)
	assert_(IsNumberMatch, Formatted1)
	return p3
end

function Module.matchesInterface(List, Entry, Text, p3)
	-- upvalues: Module (copy)
	if Module.isEnabled() then
		local Data = {
			integer = Module.representsInteger,
			nonEmptyString = Module.isNonEmptyString
		}
		
		if type(Entry) ~= "string" then
			Module.isType(List, "table", Text)
			
			if Entry[1] == nil then
				for i1, Value1 in pairs(Entry) do
					if string.sub(i1, 1, 1) ~= "_" then
						local Text1 = Text .. "." .. i1
						local Item = List[i1]
						
						if Entry._required and Entry._required[i1] or Item ~= nil then
							Module.matchesInterface(Item, Value1, Text1, p3)
						end
					end
				end
			else
				for i, Value in ipairs(List) do
					Module.matchesInterface(Value, Entry[1], Text .. "[" .. i .. "]", p3)
				end
				return List
			end
		else
			if p3 and p3[Entry] then
				Module.matchesInterface(List, p3[Entry], Text, p3)
				
				return List
			end
			local Callback: (any, any) -> () = Data[Entry]
			
			if type(Callback) == "function" then
				Callback(List, Text)
				
				return List
			else
				Module.isType(List, Entry, Text)
				
				return List
			end
		end
	end
	return List
end

function Module.assert(...)
	-- upvalues: Module (copy), assert_ (copy)
	local v1, v2 = ...
	assert_(v1, v2)
end

return Module