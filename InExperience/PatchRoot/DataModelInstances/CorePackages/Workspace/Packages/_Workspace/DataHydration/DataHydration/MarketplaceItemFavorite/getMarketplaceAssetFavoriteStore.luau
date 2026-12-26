-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local SignalsModule = require(DataHydration.Parent.Signals)
local CreateMarketplaceItemFavoriteStoreModule = require(script.Parent.createMarketplaceItemFavoriteStore)
local GetMarketplaceAssetStoreModule = require(DataHydration.MarketplaceAsset.getMarketplaceAssetStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateMarketplaceItemFavoriteStoreModule (copy), GetMarketplaceAssetStoreModule (copy)
	return CreateMarketplaceItemFavoriteStoreModule({
		itemType = "Asset",
		getFavoriteCount = function(p1)
			-- upvalues: GetMarketplaceAssetStoreModule (upval)
			local DataResult = GetMarketplaceAssetStoreModule(false).getMarketplaceAssetInfo(p1).data(false)
			
			return if DataResult then DataResult.favoriteCount else nil
		end,
		setFavoriteCount = function(p1, FavoriteCount)
			-- upvalues: GetMarketplaceAssetStoreModule (upval)
			GetMarketplaceAssetStoreModule(false).updateMarketplaceAssetInfo(p1, { favoriteCount = FavoriteCount })
		end
	})
end)