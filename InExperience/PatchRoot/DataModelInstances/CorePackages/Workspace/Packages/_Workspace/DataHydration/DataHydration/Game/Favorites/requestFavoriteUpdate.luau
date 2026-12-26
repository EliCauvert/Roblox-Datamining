-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpRequestModule = require(script:FindFirstAncestor("DataHydration").Parent.HttpRequest)
local HttpService = game:GetService("HttpService")
local FavoritesUrlBuilderModule = require(script.Parent.FavoritesUrlBuilder)

return function(p1, IsFavorited)
	-- upvalues: FavoritesUrlBuilderModule (copy), HttpService (copy), HttpRequestModule (copy)
	local FavoriteUpdateUrl = FavoritesUrlBuilderModule.buildFavoriteUpdateUrl(p1)
	
	return HttpRequestModule.config({
		requestFunction = function(p2, p3, p4)
			-- upvalues: HttpRequestModule (upval)
			return HttpRequestModule.requestFunctions.HttpRbxApi(p2, p3, p4)
		end
	})(FavoriteUpdateUrl, "POST", {
		postBody = HttpService:JSONEncode({ isFavorited = IsFavorited })
	})
end