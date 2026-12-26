-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local T = {}

return function(Key)
	-- upvalues: T (copy)
	if not T[Key] then
		T[Key] = true
		warn(Key)
	end
end