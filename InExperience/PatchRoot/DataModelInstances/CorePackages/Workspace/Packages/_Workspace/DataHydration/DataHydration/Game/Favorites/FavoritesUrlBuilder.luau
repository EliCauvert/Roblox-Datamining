-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpModule = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = HttpModule.Url

return {
	buildFavoriteUrl = function(UniverseId)
		-- upvalues: UrlBuilder (copy), Url (copy)
		return UrlBuilder.new({
			path = "v1/games/{universeId}/favorites",
			base = Url.GAME_URL
		})({ universeId = UniverseId })
	end,
	buildFavoriteUpdateUrl = function(UniverseId)
		-- upvalues: UrlBuilder (copy), Url (copy)
		return UrlBuilder.new({
			path = "v1/games/{universeId}/favorites",
			base = Url.GAME_URL
		})({ universeId = UniverseId })
	end,
	FAVORITE_URL = UrlBuilder.new({ path = "v1/games/favorites", base = Url.GAME_URL }),
	FAVORITE_UPDATE_URL = UrlBuilder.new({ path = "v1/games/favorites/update", base = Url.GAME_URL })
}