-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FIntSocalCarouselMaxNewRequestsCountModule = require(script:FindFirstAncestor("SocialCarousel").Flags.FIntSocalCarouselMaxNewRequestsCount)

return function(NewRequestCount: number, BadgeEnabled)
	-- upvalues: FIntSocalCarouselMaxNewRequestsCountModule (copy)
	return {
		newRequestCount = NewRequestCount,
		badgeEnabled = BadgeEnabled,
		badgeShown = BadgeEnabled and NewRequestCount > 0,
		badgeCapped = FIntSocalCarouselMaxNewRequestsCountModule < NewRequestCount
	}
end