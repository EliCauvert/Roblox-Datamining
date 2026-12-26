-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local function deepcopy(p1)
	-- upvalues: deepcopy (copy)
	if type(p1) ~= "table" then
		return p1
	end
	local T = {}
	
	for i, Value in next, p1 do
		T[deepcopy(i)] = deepcopy(Value)
	end
	setmetatable(T, deepcopy((getmetatable(p1))))
	
	return T
end

return deepcopy