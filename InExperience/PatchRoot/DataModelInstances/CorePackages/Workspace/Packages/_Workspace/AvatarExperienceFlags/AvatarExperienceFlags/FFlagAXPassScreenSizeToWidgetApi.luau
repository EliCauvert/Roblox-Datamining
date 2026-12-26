-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagAXUnifiedMarketplaceResultsFetcherModule = require(script.Parent.FFlagAXUnifiedMarketplaceResultsFetcher)
local FFlagAXResetFetchMarketplaceLogicModule = require(script.Parent.FFlagAXResetFetchMarketplaceLogic)

return require(script.Parent.FFlagAXRootRFYMigration) and (FFlagAXUnifiedMarketplaceResultsFetcherModule and (FFlagAXResetFetchMarketplaceLogicModule and game:DefineFastFlag("AXPassScreenSizeToWidgetApi5", false)))