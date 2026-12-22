local HostFlagsModule = require(script:FindFirstAncestor("ArgCheck").Parent.PlatformFlags.hostFlags)
local RunService = game:GetService("RunService")

local function matchesInterface(List, Entry, Text, p1)
	-- upvalues: RunService (copy), HostFlagsModule (copy), matchesInterface (copy)
	if not (if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck) then
		return List
	end
	if type(Entry) == "string" then
		local v1 = if p1 == nil then nil else p1[Entry]
		
		if v1 ~= nil then
			local _ = matchesInterface(List, v1, Text, p1)
			
			return List
		end
		if Entry == "integer" then
			local Number: number? = tonumber(List)
			local HasNumber = Number ~= nil
			local Formatted1 = string.format("expects %s to represent a number!", Text)
			
			if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
				assert(HasNumber, Formatted1)
			end
			local IsNumberMatch: boolean = Number ~= nil and Number % 1 == 0
			local Formatted2 = string.format("expects %s to represent an integer!", Text)
			
			if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
				assert(IsNumberMatch, Formatted2)
			end
			return List
		elseif Entry == "nonEmptyString" then
			local IsNotListMatch: boolean = typeof(List) == "string" and List ~= ""
			local Formatted3 = string.format("expects %s to be a non-empty string!", Text)
			
			if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
				assert(IsNotListMatch, Formatted3)
			end
			return List
		else
			local IsValueTypeMatch = typeof(List) == Entry
			local Formatted4 = string.format("expects %s to be a %s! it was: %s", Text, Entry, (typeof(List)))
			
			if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
				assert(IsValueTypeMatch, Formatted4)
			end
			return List
		end
	else
		local IsTable = typeof(List) == "table"
		local Formatted = string.format("expects %s to be a %s! it was: %s", Text, "table", (typeof(List)))
		
		if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
			assert(IsTable, Formatted)
		end
		local Entry1 = Entry[1]
		
		if Entry1 == nil then
			local Required = Entry._required
			
			for i, value in Entry do
				if type(i) == "string" and string.sub(i, 1, 1) ~= "_" then
					local Entry2 = List[i]
					
					if Required ~= nil and Required[i] or Entry2 ~= nil then
						local _ = matchesInterface(Entry2, value, Text .. "." .. i, p1)
					end
				end
			end
			return List
		else
			for i1, value1 in ipairs(List) do
				local _ = matchesInterface(value1, Entry1, Text .. "[" .. i1 .. "]", p1)
			end
			return List
		end
	end
end

return {
	isEnabled = function()
		-- upvalues: RunService (copy), HostFlagsModule (copy)
		return if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck
	end,
	assert = function(p2, p3)
		-- upvalues: RunService (copy), HostFlagsModule (copy)
		if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
			assert(p2, p3)
		end
	end,
	wrap = function(p2)
		-- upvalues: RunService (copy), HostFlagsModule (copy)
		local FFlagDebugLuaArgCheck = if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck
		
		return if FFlagDebugLuaArgCheck then p2 else function()
			return true, nil
		end
	end,
	expectNonNegativeNumber = function(p2: number, p3): number
		-- upvalues: RunService (copy), HostFlagsModule (copy)
		local v2: boolean = typeof(p2) == "number" and p2 >= 0
		local Formatted = string.format("expects %s to be a non-negative number!", p3)
		
		if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
			assert(v2, Formatted)
		end
		return p2
	end,
	expectType = function(p2, ValueType, p3)
		-- upvalues: RunService (copy), HostFlagsModule (copy)
		local IsValueTypeMatch = typeof(p2) == ValueType
		local Formatted = string.format("expects %s to be a %s! it was: %s", p3, ValueType, (typeof(p2)))
		
		if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
			assert(IsValueTypeMatch, Formatted)
		end
		return p2
	end,
	expectInTypes = function(p2, List, p3)
		-- upvalues: RunService (copy), HostFlagsModule (copy)
		for _, value in List do
			if typeof(p2) == value then
				return p2
			end
		end
		local Formatted = string.format("expects %s to be one of expectedTypes! it was: %s", p3, (typeof(p2)))
		
		if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
			assert(false, Formatted)
		end
		return p2
	end,
	expectTypeOrNil = function(p4, ValueType, p5)
		-- upvalues: RunService (copy), HostFlagsModule (copy)
		local v2: boolean = p4 == nil or typeof(p4) == ValueType
		local Formatted = string.format("expects %s to be a %s! it was: %s", p5, ValueType, (typeof(p4)))
		
		if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
			assert(v2, Formatted)
		end
		return p4
	end,
	expectNotNil = function(p4, p5)
		-- upvalues: RunService (copy), HostFlagsModule (copy)
		local v2 = p4 ~= nil
		local Formatted = string.format("expects %s to be not nil!", p5)
		
		if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
			assert(v2, Formatted)
		end
		return p4
	end,
	expectNonEmptyString = function(p4, p5)
		-- upvalues: RunService (copy), HostFlagsModule (copy)
		local v2: boolean = typeof(p4) == "string" and p4 ~= ""
		local Formatted = string.format("expects %s to be a non-empty string!", p5)
		
		if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
			assert(v2, Formatted)
		end
		return p4
	end,
	expectEqual = function(p4, p5, p6)
		-- upvalues: RunService (copy), HostFlagsModule (copy)
		local v2 = p4 == p5
		local Formatted = string.format("expects %s to equal %s! it was: %s", p6, tostring(p5), (tostring(p4)))
		
		if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
			assert(v2, Formatted)
		end
		return p4
	end,
	representsInteger = function(p4, p5)
		-- upvalues: RunService (copy), HostFlagsModule (copy)
		local Number: number? = tonumber(p4)
		local HasNumber = Number ~= nil
		local Formatted = string.format("expects %s to represent a number!", p5)
		
		if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
			assert(HasNumber, Formatted)
		end
		local IsNumberMatch: boolean = Number ~= nil and Number % 1 == 0
		local Formatted1 = string.format("expects %s to represent an integer!", p5)
		
		if if _G.__TESTEZ_RUNNING_TEST__ then true elseif RunService:IsStudio() then true else HostFlagsModule().FFlagDebugLuaArgCheck then
			assert(IsNumberMatch, Formatted1)
		end
		return p4
	end,
	matchesInterface = matchesInterface
}