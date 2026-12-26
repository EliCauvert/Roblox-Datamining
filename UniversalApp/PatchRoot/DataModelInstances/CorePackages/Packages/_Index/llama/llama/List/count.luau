-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local function alwaysTrue(): boolean
	return true
end

return function(p1, p2): number
	-- upvalues: alwaysTrue (copy)
	local ValueType = type(p1)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local Callback = p2 or alwaysTrue
	local Count = 0
	
	for i = 1, #p1 do
		if Callback(p1[i], i) then
			Count += 1
		end
	end
	return Count
end