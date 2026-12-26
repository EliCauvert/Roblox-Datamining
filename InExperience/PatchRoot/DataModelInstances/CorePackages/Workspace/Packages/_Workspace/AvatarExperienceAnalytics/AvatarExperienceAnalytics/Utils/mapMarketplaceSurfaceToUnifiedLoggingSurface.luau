-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local AvatarExperienceNavigationModule = require(Parent.AvatarExperienceNavigation)
local UnifiedEventEnumsModule = require(Parent.UnifiedEventEnums)
local UnifiedLoggingSurface = AvatarExperienceNavigationModule.Enums.UnifiedLoggingSurface
local MarketplaceSurfaceType = require(AvatarExperienceAnalytics.Enums.ImpressionEnums).MarketplaceSurfaceType
local Map = {
	[MarketplaceSurfaceType.HOMEPAGE] = UnifiedLoggingSurface.CATALOG,
	[MarketplaceSurfaceType.SEARCH] = UnifiedLoggingSurface.SEARCH_RESULTS,
	[MarketplaceSurfaceType.ITEM_DETAIL] = UnifiedLoggingSurface.ITEM_DETAILS,
	[MarketplaceSurfaceType.COMMUNITY_PROFILE] = UnifiedLoggingSurface.COMMUNITY_PROFILE,
	[MarketplaceSurfaceType.USER_PROFILE] = UnifiedLoggingSurface.USER_PROFILE,
	[MarketplaceSurfaceType.DISCOVERY_HOMEPAGE] = UnifiedLoggingSurface.DISCOVERY_HOMEPAGE,
	[MarketplaceSurfaceType.DISCOVERY_SEARCH_RESULTS] = UnifiedLoggingSurface.DISCOVERY_SEARCH_RESULTS,
	[MarketplaceSurfaceType.USER_LIBRARY] = UnifiedLoggingSurface.USER_LIBRARY
}
local T = {}

for _, Value in MarketplaceSurfaceType do
	T[Value] = true
end
local T1 = {}

for _, MarketplaceUnifiedSurfaceNumber in UnifiedEventEnumsModule.MarketplaceUnifiedSurfaceNumbers do
	if not T[MarketplaceUnifiedSurfaceNumber] then
		T1[MarketplaceUnifiedSurfaceNumber] = true
	end
end
return function(p1)
	-- upvalues: Map (copy), T1 (copy), UnifiedEventEnumsModule (copy)
	if p1 == nil then
		return nil
	end
	local Entry = Map[p1]
	
	if Entry ~= nil then
		return Entry
	elseif T1[p1] then
		return UnifiedEventEnumsModule.toMarketplaceUnifiedSurface(p1)
	else
		return nil
	end
end