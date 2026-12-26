-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Foundation)
local CatalogOffersBannerViewModule = require(script.Parent.CatalogOffersBannerView)
local UseCatalogOffersBannerViewModelModule = require(script.Parent.useCatalogOffersBannerViewModel)

return function(p1)
	-- upvalues: UseCatalogOffersBannerViewModelModule (copy), ReactModule (copy), CatalogOffersBannerViewModule (copy)
	local UseCatalogOffersBannerViewModelModuleResult = UseCatalogOffersBannerViewModelModule({
		Size = p1.Size,
		Position = p1.Position,
		onBannerVisibleChanged = p1.onOffersBannerVisibleChanged
	})
	
	if UseCatalogOffersBannerViewModelModuleResult.status == "hidden" then
		return nil
	elseif UseCatalogOffersBannerViewModelModuleResult.modals then
		return ReactModule.createElement(ReactModule.Fragment, nil, {
			Banner = ReactModule.createElement(CatalogOffersBannerViewModule, UseCatalogOffersBannerViewModelModuleResult.viewProps),
			Modals = UseCatalogOffersBannerViewModelModuleResult.modals
		})
	else
		return ReactModule.createElement(CatalogOffersBannerViewModule, UseCatalogOffersBannerViewModelModuleResult.viewProps)
	end
end