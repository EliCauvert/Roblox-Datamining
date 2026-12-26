-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FilterStatesModule = require(script:FindFirstAncestor("FriendsLanding").Friends.filterStates)

return function(p1, _)
	-- upvalues: FilterStatesModule (copy)
	return {
		{ text = p1.all, id = FilterStatesModule.All },
		{ text = p1.online, id = FilterStatesModule.Online },
		{
			text = p1.inExperience,
			id = FilterStatesModule.InExperience
		}
	}
end