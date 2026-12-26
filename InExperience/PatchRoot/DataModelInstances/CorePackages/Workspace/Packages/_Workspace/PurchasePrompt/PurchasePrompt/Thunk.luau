-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local ThunkTag = require(script.Parent.Symbols.Symbol).named("ThunkTag")

return {
	middleware = function(p1)
		-- upvalues: ThunkTag (copy)
		local p2 = p1 or {}
		
		return function(Callback, p3)
			-- upvalues: ThunkTag (upval), p2 (ref)
			return function(Callback1)
				-- upvalues: ThunkTag (upval), p2 (upval), p3 (copy), Callback (copy)
				if Callback1[ThunkTag] ~= true then
					return Callback(Callback1)
				end
				local T = {}
				
				for _, RequiredService in pairs(Callback1.requiredServices) do
					local Entry = p2[RequiredService]
					
					if Entry == nil then
						error(("Service with key %s is a dependency but was not provided"):format((tostring(RequiredService))))
					end
					T[RequiredService] = Entry
				end
				return Callback1(p3, T)
			end
		end
	end,
	new = function(p3, p4, Callback)
		-- upvalues: ThunkTag (copy)
		assert(typeof(p3) == "string", "Bad arg #1: name must be a string")
		assert(p4 == nil or typeof(p4) == "table", "Bad arg #2: requiredServices must be a table or nil")
		assert(typeof(Callback) == "function", "Bad arg #3: onInvoke must be a function")
		
		return (setmetatable({
			[ThunkTag] = true,
			type = p3,
			requiredServices = p4 or {}
		}, {
			__call = function(_, ...)
				-- upvalues: Callback (copy)
				return Callback(...)
			end
		}))
	end,
	test = function(Callback, p3, p4)
		-- upvalues: ThunkTag (copy)
		assert(typeof(Callback) == "table" and Callback[ThunkTag] == true, "Test Error - Bad arg #1: Must provide a valid thunk")
		
		if #Callback.requiredServices > 0 then
			for _, RequiredService in ipairs(Callback.requiredServices) do
				assert(p4[RequiredService] ~= nil, "Test Error - Bad arg #3: Missing required service " .. tostring(RequiredService))
			end
		end
		return Callback(p3, p4)
	end
}