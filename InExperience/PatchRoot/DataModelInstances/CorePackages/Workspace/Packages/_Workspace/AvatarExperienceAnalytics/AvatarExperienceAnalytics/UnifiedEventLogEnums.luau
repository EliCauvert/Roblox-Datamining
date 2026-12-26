-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UnifiedEventEnumsModule = require(script:FindFirstAncestor("AvatarExperienceAnalytics").Parent.UnifiedEventEnums)

return {
	MarketplaceUnifiedAction = UnifiedEventEnumsModule.MarketplaceUnifiedAction,
	MarketplaceUnifiedActionNumbers = UnifiedEventEnumsModule.MarketplaceUnifiedActionNumbers,
	MarketplaceUnifiedItemType = UnifiedEventEnumsModule.MarketplaceUnifiedItemType,
	MarketplaceLookType = UnifiedEventEnumsModule.MarketplaceLookType,
	MarketplaceTimedOption = UnifiedEventEnumsModule.MarketplaceTimedOption,
	Sort = UnifiedEventEnumsModule.MarketplaceSorts,
	FiltersSalesType = UnifiedEventEnumsModule.MarketplaceFiltersSalesType,
	FiltersCreators = UnifiedEventEnumsModule.MarketplaceFiltersCreators,
	FiltersPrice = UnifiedEventEnumsModule.MarketplaceFiltersPrice,
	FiltersUnavailableItems = UnifiedEventEnumsModule.MarketplaceFiltersUnavailableItems,
	WidgetUiTreatment = UnifiedEventEnumsModule.WidgetUiTreatment
}