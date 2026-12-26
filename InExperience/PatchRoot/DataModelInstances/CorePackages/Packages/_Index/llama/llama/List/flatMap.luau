-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local function flatMap(p1, Callback)
	-- upvalues: flatMap (copy)
	local ValueType = type(p1)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local ValueType1 = type(Callback)
	assert(ValueType1 == "function", "expected a function for second argument, got " .. ValueType1)
	local T = {}
	local Index = 1
	
	for i = 1, #p1 do
		if type(p1[i]) == "table" then
			local FlatMapResult = flatMap(p1[i], Callback)
			
			for i1 = 1, #FlatMapResult do
				T[Index] = FlatMapResult[i1]
				Index += 1
			end
		else
			local CallbackResult = Callback(p1[i], i)
			
			if CallbackResult ~= nil then
				T[Index] = CallbackResult
				Index += 1
			end
		end
	end
	return T
end

return flatMap