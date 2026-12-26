-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local JoinModule = require(script.Parent.join)

local function flatMap(List, Callback)
	-- upvalues: JoinModule (copy), flatMap (copy)
	local ValueType = type(List)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local ValueType1 = type(Callback)
	assert(ValueType1 == "function", "expected a function for second argument, got " .. ValueType1)
	local T = {}
	
	for i, Value in pairs(List) do
		if type(Value) == "table" then
			T = JoinModule(flatMap(Value, Callback), T)
		else
			local CallbackResult, CallbackResult2 = Callback(Value, i)
			T[CallbackResult2 or i] = CallbackResult
		end
	end
	return T
end

return flatMap