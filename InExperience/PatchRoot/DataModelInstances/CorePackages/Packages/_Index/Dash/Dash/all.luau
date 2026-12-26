-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local function v0(p1)
	return p1
end

return function(List, p1): boolean
	-- upvalues: v0 (copy)
	local Callback = p1 or v0
	
	for i, Value in List do
		if not Callback(Value, i) then
			return false
		end
	end
	return true
end