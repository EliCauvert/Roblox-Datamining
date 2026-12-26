-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ToSetModule = require(script.Parent.Parent.List.toSet)

return function(p1, ...)
	-- upvalues: ToSetModule (copy)
	local ValueType = type(p1)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local SetModule = ToSetModule({ ... })
	local T = {}
	local Index = 1
	
	for i = 1, #p1 do
		if not SetModule[p1[i]] then
			T[Index] = p1[i]
			Index += 1
		end
	end
	return T
end