-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local AvatarExperienceNavigationModule = require(Parent.AvatarExperienceNavigation)
local _ = require(Parent.UnifiedEventEnums)
local AvatarScreenProperties = AvatarExperienceNavigationModule.AvatarRoute.AvatarScreenProperties
local UnifiedLoggingSurface = AvatarExperienceNavigationModule.Enums.UnifiedLoggingSurface
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlagsModule.FFlagAXUnifiedEventStrictPayloads

return function(p1)
	-- upvalues: AvatarScreenProperties (copy), FFlagAXUnifiedEventStrictPayloads (copy), UnifiedLoggingSurface (copy)
	local AvatarScreenProperty = if p1 and p1.opaque then AvatarScreenProperties[p1.opaque.name] else nil
	local UnifiedLoggingSurface1 = if AvatarScreenProperty and AvatarScreenProperty.analyticsData then AvatarScreenProperty.analyticsData.unifiedLoggingSurface else nil
	
	if not UnifiedLoggingSurface1 then
		if FFlagAXUnifiedEventStrictPayloads then
			return UnifiedLoggingSurface.UNDEFINED_SURFACE
		end
		UnifiedLoggingSurface1 = nil
	end
	return UnifiedLoggingSurface1
end