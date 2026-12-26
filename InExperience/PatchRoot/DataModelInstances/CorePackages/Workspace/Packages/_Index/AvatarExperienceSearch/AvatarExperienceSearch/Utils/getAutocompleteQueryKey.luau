-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local MarketplaceQueryNormalizerModule = require(script.Parent.MarketplaceQueryNormalizer)

return function(Text: string)
	-- upvalues: MarketplaceQueryNormalizerModule (copy)
	return MarketplaceQueryNormalizerModule.canonicalizeMarketplaceQuery((Text:gsub("\239\191\188", "")))
end