-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.React)
local CatalogItemCarouselSortViewModule = require(script.Parent.CatalogItemCarouselSortView)
local UseCatalogItemCarouselSortViewModelModule = require(script.Parent.useCatalogItemCarouselSortViewModel)

return ReactModule.forwardRef(function(p1, p2)
	-- upvalues: UseCatalogItemCarouselSortViewModelModule (copy), ReactModule (copy), CatalogItemCarouselSortViewModule (copy)
	return ReactModule.createElement(CatalogItemCarouselSortViewModule, (UseCatalogItemCarouselSortViewModelModule(p1, p2)))
end)