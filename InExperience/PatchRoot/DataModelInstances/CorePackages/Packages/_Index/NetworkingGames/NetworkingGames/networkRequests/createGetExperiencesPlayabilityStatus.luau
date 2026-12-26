-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local GamesUrlModule = require(script.Parent.Parent.GAMES_URL)

return function(p1)
	-- upvalues: GamesUrlModule (copy)
	return p1.roduxNetworking.GET({ Name = "GetExperiencesPlayabilityStatus" }, function(Callback, p2)
		-- upvalues: GamesUrlModule (upval)
		return Callback(GamesUrlModule):path("v1"):path("games"):path("multiget-playability-status"):expandedQueryArgsWithIds("universeIds", p2)
	end)
end