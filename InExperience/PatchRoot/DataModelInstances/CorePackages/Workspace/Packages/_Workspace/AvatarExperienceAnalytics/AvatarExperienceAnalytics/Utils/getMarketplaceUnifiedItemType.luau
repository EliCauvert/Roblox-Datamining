-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local _ = require(Parent.AvatarExperienceModel)
local _ = require(Parent.UnifiedEventEnums)
local UnifiedEventLogEnumsModule = require(AvatarExperienceAnalytics.UnifiedEventLogEnums)

return function(p1)
	-- upvalues: UnifiedEventLogEnumsModule (copy)
	return if p1 == "Look" then UnifiedEventLogEnumsModule.MarketplaceUnifiedItemType.LOOK elseif p1 == "Asset" then UnifiedEventLogEnumsModule.MarketplaceUnifiedItemType.ASSET elseif p1 == "Bundle" then UnifiedEventLogEnumsModule.MarketplaceUnifiedItemType.BUNDLE else nil
end