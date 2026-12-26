-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FFlagMarketplaceOffersOptOutRootNoSpenderModule = require(script.Parent.FFlagMarketplaceOffersOptOutRootNoSpender)
local FFlagMarketplaceOffersOptOutRootRandomModule = require(script.Parent.FFlagMarketplaceOffersOptOutRootRandom)

return require(script.Parent.FFlagMarketplaceOffersOptOutRootLowSpender) or (FFlagMarketplaceOffersOptOutRootNoSpenderModule or FFlagMarketplaceOffersOptOutRootRandomModule)