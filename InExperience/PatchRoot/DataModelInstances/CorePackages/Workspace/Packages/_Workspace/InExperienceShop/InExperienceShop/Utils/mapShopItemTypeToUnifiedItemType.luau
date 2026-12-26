-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local _ = require(InExperienceShop.Types)
local _ = require(Parent.UnifiedEventEnums)

return function(p1)
	-- upvalues: Parent (copy)
	local MarketplaceUnifiedItemType = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogEnums.MarketplaceUnifiedItemType
	
	return if p1 == "GamePass" then MarketplaceUnifiedItemType.GAME_PASS elseif p1 == "Product" then MarketplaceUnifiedItemType.DEVELOPER_PRODUCT elseif p1 == "Robux" then MarketplaceUnifiedItemType.ROBUX else nil
end