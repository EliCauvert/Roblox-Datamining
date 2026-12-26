-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local ReactModule = require(RobloxSubscriptionPurchaseApp.Parent.React)
local RobloxPlusUnifiedBuyModalBannerImpressionModule = require(RobloxSubscriptionPurchaseApp.Storage.RobloxPlusUnifiedBuyModalBannerImpression)
local FIntNewBadgeMaximumImpressionCountModule = require(RobloxSubscriptionPurchaseApp.Flags.FIntNewBadgeMaximumImpressionCount)

return function(Callback)
	-- upvalues: ReactModule (copy), RobloxPlusUnifiedBuyModalBannerImpressionModule (copy), FIntNewBadgeMaximumImpressionCountModule (copy)
	local IsUseStateResultBelow = ReactModule.useState(function()
		-- upvalues: RobloxPlusUnifiedBuyModalBannerImpressionModule (upval)
		return RobloxPlusUnifiedBuyModalBannerImpressionModule.getImpressionCount()
	end) < FIntNewBadgeMaximumImpressionCountModule
	
	return {
		shouldShowNewBadge = IsUseStateResultBelow,
		onActivated = ReactModule.useCallback(function()
			-- upvalues: IsUseStateResultBelow (copy), RobloxPlusUnifiedBuyModalBannerImpressionModule (upval), Callback (copy)
			if IsUseStateResultBelow then
				RobloxPlusUnifiedBuyModalBannerImpressionModule.incrementImpressionCount()
			end
			Callback()
		end, { IsUseStateResultBelow, Callback })
	}
end