-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Url = require(script:FindFirstAncestor("GameDetailRodux").Parent.Http).Url

return function(Callback, PlaceIds)
	-- upvalues: Url (copy)
	return Callback(string.format("%s/v1/games/multiget-place-details?%s", Url.GAME_URL, (Url:makeQueryString({ placeIds = PlaceIds }))), "GET")
end