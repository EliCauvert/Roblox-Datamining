-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local _ = require(AvatarExperienceAnalytics.Parent.UnifiedEventEnums)
local UnifiedEventLogEnumsModule = require(AvatarExperienceAnalytics.UnifiedEventLogEnums)
local UnifiedEventLoggingUtilsModule = require(AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils)

return function(p1)
	-- upvalues: UnifiedEventLogEnumsModule (copy), UnifiedEventLoggingUtilsModule (copy)
	return if p1 == nil then nil else UnifiedEventLogEnumsModule.MarketplaceLookType[UnifiedEventLoggingUtilsModule.formatLookTypeAttribute(p1)]
end