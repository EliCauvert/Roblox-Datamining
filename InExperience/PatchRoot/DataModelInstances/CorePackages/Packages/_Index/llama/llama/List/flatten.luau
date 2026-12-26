-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local function flatten(p1)
	-- upvalues: flatten (copy)
	local ValueType = type(p1)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local T = {}
	local Index = 1
	
	for i = 1, #p1 do
		if type(p1[i]) == "table" then
			local FlattenResult = flatten(p1[i])
			
			for i1 = 1, #FlattenResult do
				T[Index] = FlattenResult[i1]
				Index += 1
			end
		else
			T[Index] = p1[i]
			Index += 1
		end
	end
	return T
end

return flatten