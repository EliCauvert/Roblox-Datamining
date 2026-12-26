-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local T = {}

return {
	register = function(Key, p1)
		-- upvalues: T (ref)
		T[Key] = p1
	end,
	resolve = function(p1)
		-- upvalues: T (ref)
		return T[p1]
	end,
	destroy = function(Key)
		-- upvalues: T (ref)
		local Entry = T[Key]
		
		if Entry then
			T[Key] = nil
			Entry:Destroy()
		end
	end,
	clear = function()
		-- upvalues: T (ref)
		local T1 = T
		T = {}
		
		for _, Value in T1 do
			Value:Destroy()
		end
	end
}