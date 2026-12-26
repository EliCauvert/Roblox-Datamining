-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local UnifiedEventLogConstantsModule = require(script.Parent.UnifiedEventLogConstants)
local AvatarExperienceNavigationModule = require(Parent.AvatarExperienceNavigation)
local _ = require(Parent.UnifiedEventEnums)
local AvatarScreenProperties = AvatarExperienceNavigationModule.AvatarRoute.AvatarScreenProperties

return function(Object, p1)
	-- upvalues: UnifiedEventLogConstantsModule (copy), AvatarScreenProperties (copy)
	if Object:GetAttribute(UnifiedEventLogConstantsModule.ATTRIBUTE_PREFIX .. "surface") ~= nil then
		return nil
	elseif p1 and p1.current and p1.opaque then
		local AvatarScreenProperty = AvatarScreenProperties[p1.opaque.name]
		
		return if AvatarScreenProperty and AvatarScreenProperty.analyticsData then AvatarScreenProperty.analyticsData.unifiedLoggingSurface else nil
	else
		return nil
	end
end