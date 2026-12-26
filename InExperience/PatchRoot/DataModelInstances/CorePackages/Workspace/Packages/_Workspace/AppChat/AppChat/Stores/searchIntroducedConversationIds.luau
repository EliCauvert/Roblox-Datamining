-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local T = {}

return {
	add = function(Key)
		-- upvalues: T (ref)
		T[Key] = true
	end,
	remove = function(Key)
		-- upvalues: T (ref)
		T[Key] = nil
	end,
	has = function(p1): boolean
		-- upvalues: T (ref)
		return T[p1] == true
	end,
	clear = function()
		-- upvalues: T (ref)
		T = {}
	end
}