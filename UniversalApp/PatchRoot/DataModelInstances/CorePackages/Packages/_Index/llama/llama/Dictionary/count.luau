-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local function alwaysTrue(): boolean
	return true
end

return function(List, p1): number
	-- upvalues: alwaysTrue (copy)
	local ValueType = type(List)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local Count = 0
	local Callback = p1 or alwaysTrue
	
	for i, Value in pairs(List) do
		if Callback(Value, i) then
			Count += 1
		end
	end
	return Count
end