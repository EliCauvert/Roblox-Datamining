-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FFlagAXMarketplaceLicensingModule = require(script.Parent.FFlagAXMarketplaceLicensing)
local FFlagAXMarketplaceItemCardIndicatorStackModule = require(script.Parent.FFlagAXMarketplaceItemCardIndicatorStack)

return game:DefineFastFlag("AXMarketplaceLicensingItemCards2", false) and (FFlagAXMarketplaceLicensingModule and FFlagAXMarketplaceItemCardIndicatorStackModule)