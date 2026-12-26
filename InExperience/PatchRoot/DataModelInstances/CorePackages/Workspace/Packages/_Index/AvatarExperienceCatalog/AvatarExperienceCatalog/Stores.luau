-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local FFlagAXCatalogOffersBannerEnabled = require(AvatarExperienceCatalog.Parent.AvatarExperienceFlags).FFlagAXCatalogOffersBannerEnabled
local CreateAXShoppingCartStoreModule = require(AvatarExperienceCatalog.Stores.createAXShoppingCartStore)
local CreateCatalogOffersBannerStoreModule = require(AvatarExperienceCatalog.Stores.createCatalogOffersBannerStore)

return function()
	-- upvalues: CreateAXShoppingCartStoreModule (copy), FFlagAXCatalogOffersBannerEnabled (copy), CreateCatalogOffersBannerStoreModule (copy)
	return {
		shoppingCartStore = CreateAXShoppingCartStoreModule(),
		catalogOffersBannerStore = if FFlagAXCatalogOffersBannerEnabled then CreateCatalogOffersBannerStoreModule() else nil
	}
end