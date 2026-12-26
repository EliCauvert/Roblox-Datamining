-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagAXAddPlusUpsellToBulkPurchaseModule = require(script:FindFirstAncestor("BulkPurchaseApp").Flags.FFlagAXAddPlusUpsellToBulkPurchase)

return game:DefineFastFlag("AXAddOffersToBulkPurchase", false) and (FFlagAXAddPlusUpsellToBulkPurchaseModule and (game:GetEngineFeature("PromptBulkPurchaseRequestedV3EventEnabled") and game:GetEngineFeature("BulkPurchaseOffersEnabled")))