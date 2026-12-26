-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ToSetModule = require(script.Parent.Parent.List.toSet)

return function(List, ...)
	-- upvalues: ToSetModule (copy)
	local ValueType = type(List)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local SetModule = ToSetModule({ ... })
	local T = {}
	
	for i, Value in pairs(List) do
		if not SetModule[Value] then
			T[i] = Value
		end
	end
	return T
end