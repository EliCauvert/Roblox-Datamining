-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1)
	return function(p2, p3)
		-- upvalues: p1 (copy)
		if p2 == nil then
			p2 = {}
		end
		local T = {}
		
		for i, Value in pairs(p1) do
			T[i] = Value(p2[i], p3)
		end
		return T
	end
end