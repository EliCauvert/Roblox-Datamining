-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local function v0(): boolean
	return true
end

return function(List, p1): number
	-- upvalues: v0 (copy)
	local Count = 0
	local Callback = p1 or v0
	
	for i, Value in List do
		if Callback(Value, i) then
			Count += 1
		end
	end
	return Count
end