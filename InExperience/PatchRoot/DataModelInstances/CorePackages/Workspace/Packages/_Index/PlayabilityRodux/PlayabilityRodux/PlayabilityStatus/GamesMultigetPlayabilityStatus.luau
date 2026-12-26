-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Url = require(script:FindFirstAncestor("PlayabilityRodux").Parent.Http).Url

return function(Callback, List)
	-- upvalues: Url (copy)
	assert(type(List) == "table", "GamesMultigetPlayabilityStatus request expects universeId to be a table")
	
	return Callback(string.format("%s/v1/games/multiget-playability-status?universeIds=%s", Url.GAME_URL, (table.concat(List, ","))), "GET")
end