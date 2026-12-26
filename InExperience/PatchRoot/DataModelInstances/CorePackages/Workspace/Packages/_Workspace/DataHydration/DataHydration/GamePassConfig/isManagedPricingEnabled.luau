-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.GamePassConfigTypes)

return function(p1)
	if p1.isManagedPricingEnabled == nil then
		local EnabledFeatures = if p1.priceInformation == nil then nil else p1.priceInformation.enabledFeatures
		
		return if EnabledFeatures == nil then nil else table.find(EnabledFeatures, "RegionalPricing") ~= nil
	else
		return p1.isManagedPricingEnabled
	end
end