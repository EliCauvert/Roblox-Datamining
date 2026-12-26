-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Config = {
	maxDistance = 5000,
	maxScreenDivisions = 16,
	limit = math.huge
}

return {
	new = function(List)
		-- upvalues: Config (copy)
		local Copy = table.clone(Config)
		
		if List then
			for i, Value in List do
				Copy[i] = Value
			end
		end
		return Copy
	end
}