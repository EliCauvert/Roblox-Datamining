-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local T = {}

return {
	hasSeenOfferId = function(p1): boolean
		-- upvalues: T (ref)
		return T[p1] == true
	end,
	addOfferId = function(Key)
		-- upvalues: T (ref)
		T[Key] = true
	end,
	clearOfferIds = function()
		-- upvalues: T (ref)
		T = {}
	end
}