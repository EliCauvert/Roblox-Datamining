-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Url = require(script:FindFirstAncestor("GameDetailRodux").Parent.Http).Url

return function(Callback, List)
	-- upvalues: Url (copy)
	assert(type(List) == "table", "GamesMultigetDetails request expects universeIds to be a table")
	
	if #List == 0 or #List > 100 then
		error("GamesMultigetDetails request expects universeIds count between 1-100")
	end
	return Callback(string.format("%sv1/games?universeIds=%s", Url.GAME_URL, (table.concat(List, ","))), "GET")
end