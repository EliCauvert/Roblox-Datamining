local function makeSpyInstance(Original, Controls)
	local t = {}
	local self = setmetatable({}, t)
	table.freeze(self)
	local self1 = setmetatable({}, {
		__index = function(p1, p2)
			-- upvalues: Original (copy), self (copy)
			local OriginalEntry = Original[p2]
			
			if typeof(OriginalEntry) == "function" then
				local function v6(p3, ...)
					-- upvalues: self (upval), p2 (copy), OriginalEntry (copy), Original (upval)
					assert(p3 == self, `Expected ':' not '.' calling member function {p3}`)
					
					return OriginalEntry(Original, ...)
				end
				
				rawset(p1, p2, v6)
				
				return v6
			else
				return OriginalEntry
			end
		end
	})
	
	function t:__index(p3)
		-- upvalues: Controls (copy), self1 (copy)
		local MockedMethod = Controls._mockedMethods[p3]
		
		return if MockedMethod == nil then self1[p3] else MockedMethod.methodFn
	end
	
	function t:__newindex(Key, p3)
		-- upvalues: Original (copy)
		Original[Key] = p3
	end
	
	function t.__tostring(p3): string
		-- upvalues: t (copy)
		return (tostring(t.__index(p3, "Name")))
	end
	
	t.__metatable = "The metatable is locked"
	Controls._validSelfSet[self] = true
	
	return self
end

local Module = {}
Module.__index = Module

function Module.mockMethod(p1, p2, Callback)
	local config = {
		methodFn = function(p3, ...)
			-- upvalues: p1 (copy), p2 (copy), Callback (copy)
			assert(p1._validSelfSet[p3], `Expected ':' not '.' calling member function {p12}`)
			
			return Callback(p3, ...)
		end
	}
	p1._mockedMethods[p2] = config
	
	return function()
		-- upvalues: p1 (copy), p2 (copy), config (copy)
		if p1._mockedMethods[p2] == config then
			p1._mockedMethods[p2] = nil
		end
	end
end

return {
	new = function(Original)
		-- upvalues: Module (copy), makeSpyInstance (copy)
		local self = setmetatable({ _validSelfSet = {}, _mockedMethods = {} }, Module)
		
		return {
			spy = makeSpyInstance(Original, self),
			controls = self,
			original = Original
		}
	end
}