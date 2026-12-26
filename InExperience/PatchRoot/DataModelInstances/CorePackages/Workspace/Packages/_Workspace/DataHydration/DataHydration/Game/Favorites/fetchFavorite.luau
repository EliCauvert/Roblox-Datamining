-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local HttpRequestModule = require(script:FindFirstAncestor("DataHydration").Parent.HttpRequest)
local FavoritesUrlBuilderModule = require(script.Parent.FavoritesUrlBuilder)

return function(p1)
	-- upvalues: FavoritesUrlBuilderModule (copy), HttpRequestModule (copy)
	local FavoriteUrl = FavoritesUrlBuilderModule.buildFavoriteUrl(p1)
	
	return HttpRequestModule.config({
		requestFunction = function(p2, p3, p4)
			-- upvalues: HttpRequestModule (upval)
			return HttpRequestModule.requestFunctions.HttpRbxApi(p2, p3, p4)
		end
	})(FavoriteUrl, "GET")
end