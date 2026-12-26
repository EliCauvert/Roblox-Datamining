-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1, List)
	local T = {}
	
	for i, Value in pairs(List) do
		T[p1[i]] = Value
	end
	local Meta = getmetatable(p1)
	local Index = Meta.__index
	
	function Meta:__index(p2)
		-- upvalues: T (copy), Index (copy)
		return if p2 == "toRawValue" then function(p3)
			-- upvalues: T (upval)
			return T[p3]
		end else Index[p2]
	end
end