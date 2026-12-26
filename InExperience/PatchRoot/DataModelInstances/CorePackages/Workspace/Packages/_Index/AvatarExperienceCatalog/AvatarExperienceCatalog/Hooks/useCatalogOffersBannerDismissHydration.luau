-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local ReactModule = require(AvatarExperienceCatalog.Parent.React)
local _ = require(AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.MarketplaceOffersBannerTypes)
local _ = require(AvatarExperienceCatalog.Stores.createCatalogOffersBannerStore)
local CatalogOffersBannerAppStorageModule = require(AvatarExperienceCatalog.Utils.catalogOffersBannerAppStorage)

return function(p1, p2)
	-- upvalues: ReactModule (copy), CatalogOffersBannerAppStorageModule (copy)
	ReactModule.useLayoutEffect(function()
		-- upvalues: p2 (copy), CatalogOffersBannerAppStorageModule (upval), p1 (copy)
		if p2 == nil then return end
		if CatalogOffersBannerAppStorageModule.shouldHydrateDismissed(p2) then
			p1.setDismissed(true)
		else
			p1.setDismissed(false)
		end
	end, { p2, p1 })
end