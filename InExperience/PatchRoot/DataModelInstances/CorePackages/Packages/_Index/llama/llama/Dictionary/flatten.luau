-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local JoinModule = require(script.Parent.join)

local function flatten(List)
	-- upvalues: JoinModule (copy), flatten (copy)
	local ValueType = type(List)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local T = {}
	
	for i, Value in pairs(List) do
		if type(Value) == "table" then
			T = JoinModule(flatten(Value), T)
		else
			T[i] = Value
		end
	end
	return T
end

return flatten