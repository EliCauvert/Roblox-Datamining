-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local function populateDictionaryFromIds(List, p1)
	-- upvalues: populateDictionaryFromIds (copy)
	local T = {}
	
	for i, Value in pairs(List) do
		if type(Value) == "table" then
			T[i] = populateDictionaryFromIds(Value, p1)
		else
			T[i] = p1[Value]
		end
	end
	return T
end

return populateDictionaryFromIds