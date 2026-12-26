-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Count = 0

return {
	currentSession = function()
		-- upvalues: Count (ref)
		return Count
	end,
	startNewSession = function()
		-- upvalues: Count (ref)
		Count += 1
	end
}