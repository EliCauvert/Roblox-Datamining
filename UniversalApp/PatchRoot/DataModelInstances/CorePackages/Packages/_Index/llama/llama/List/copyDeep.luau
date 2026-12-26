-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local function copyDeep(p1)
	-- upvalues: copyDeep (copy)
	local ValueType = type(p1)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local T = {}
	
	for i = 1, #p1 do
		if type(p1[i]) == "table" then
			T[i] = copyDeep(p1[i])
		else
			T[i] = p1[i]
		end
	end
	return T
end

return copyDeep