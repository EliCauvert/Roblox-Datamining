-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpModule = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local _ = require(script.Parent.MarketplaceItemFavoriteStoreTypes)
local Url = HttpModule.Url
local Config = { Asset = "assets", Bundle = "bundles" }
local Config1 = {
	Asset = "catalog/v1/favorites/users/assets/favorite",
	Bundle = "catalog/v1/favorites/users/bundles/favorite"
}

return {
	buildFavoriteUrl = function(UserId, p1, ItemId)
		-- upvalues: UrlBuilder (copy), Url (copy), Config (copy)
		return UrlBuilder.new({
			path = "v1/favorites/users/{userId}/{itemPath}/{itemId}/favorite",
			base = Url.CATALOG_URL
		})({ userId = UserId, itemPath = Config[p1], itemId = ItemId })
	end,
	getEndpointName = function(p1)
		-- upvalues: Config1 (copy)
		return Config1[p1]
	end
}