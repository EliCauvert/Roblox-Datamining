-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local BuildOrderedWidgetsFromCatalogPageModule = require(AvatarExperienceCatalog.Sdui.buildOrderedWidgetsFromCatalogPage)
local CollectDedupedHydrationContentModule = require(AvatarExperienceCatalog.Sdui.Utils.collectDedupedHydrationContent)
local GetCatalogConfigKeyModule = require(AvatarExperienceCatalog.Sdui.Utils.getCatalogConfigKey)
local GetCatalogPageIdentifierModule = require(AvatarExperienceCatalog.Sdui.Utils.getCatalogPageIdentifier)
local GetAXMarketplaceWidgetStoreModule = require(AvatarExperienceCatalog.Stores.GetAXMarketplaceWidgetStore)
local _ = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

return function(p1, p2, p3)
	-- upvalues: GetAXMarketplaceWidgetStoreModule (copy), BuildOrderedWidgetsFromCatalogPageModule (copy), GetCatalogConfigKeyModule (copy), GetCatalogPageIdentifierModule (copy), CollectDedupedHydrationContentModule (copy)
	local T = {}
	local T1 = {}
	local Count = 0
	
	for _, Value in BuildOrderedWidgetsFromCatalogPageModule(GetCatalogConfigKeyModule(p1, (GetAXMarketplaceWidgetStoreModule(false).getDebouncedScreenSize(false))), GetCatalogPageIdentifierModule(p1)) do
		if p2 <= Count then break end
		if #Value.content ~= 0 then
			CollectDedupedHydrationContentModule(Value.content, T, T1, p3)
			Count += 1
		end
	end
	return T
end