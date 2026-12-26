-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UrlModule = require(script.Parent.Parent.Parent.Network.Url)

return function(Callback, PlaceIds)
	-- upvalues: UrlModule (copy)
	for i, PlaceId in ipairs(PlaceIds) do
		PlaceIds[i] = tostring(PlaceId)
	end
	return Callback(string.format("%s/v1/games/multiget-place-details?%s", UrlModule.GAME_URL, (UrlModule:makeQueryString({ placeIds = PlaceIds }))), "GET")
end