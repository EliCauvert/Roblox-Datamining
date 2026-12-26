-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local MarketplaceUnifiedAction = require(script:FindFirstAncestor("AvatarExperienceAnalytics").UnifiedEventLogEnums).MarketplaceUnifiedAction

return function(p1)
	-- upvalues: MarketplaceUnifiedAction (copy)
	return if p1 then MarketplaceUnifiedAction.ITEM_DESELECTED else MarketplaceUnifiedAction.ITEM_SELECTED
end