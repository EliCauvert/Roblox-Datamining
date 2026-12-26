-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local T = {}

return {
	GameSortLoadSourceType = { API = "API", ClientFallbackCache = "ClientFallbackCache" },
	setSortLoadSource = function(Key, p1)
		-- upvalues: T (copy)
		if p1 then
			T[Key] = p1
		else
			T[Key] = nil
		end
	end,
	getSortLoadSource = function(p1)
		-- upvalues: T (copy)
		return T[p1]
	end
}