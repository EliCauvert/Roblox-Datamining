-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FFlagAXMigrateCategoryTooltipModule = require(script.Parent.FFlagAXMigrateCategoryTooltip)
local FFlagAXUnifiedMarketplaceResultsFetcherModule = require(script.Parent.FFlagAXUnifiedMarketplaceResultsFetcher)

return require(script.Parent.FFlagAXCatalogSupportDisableFilters) and (FFlagAXMigrateCategoryTooltipModule and (FFlagAXUnifiedMarketplaceResultsFetcherModule and game:DefineFastFlag("AXCatalogCategoriesSDUI14", false)))