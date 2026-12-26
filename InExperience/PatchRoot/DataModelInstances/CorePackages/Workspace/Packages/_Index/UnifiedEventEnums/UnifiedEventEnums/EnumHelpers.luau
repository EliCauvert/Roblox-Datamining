-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	nameTyped = function(p1)
		return p1
	end,
	validator = function(List)
		local T = {}
		
		for _, Value in List do
			T[Value] = true
		end
		return function(p1)
			-- upvalues: T (copy)
			return if type(p1) == "number" and T[p1] then p1 else nil
		end
	end
}