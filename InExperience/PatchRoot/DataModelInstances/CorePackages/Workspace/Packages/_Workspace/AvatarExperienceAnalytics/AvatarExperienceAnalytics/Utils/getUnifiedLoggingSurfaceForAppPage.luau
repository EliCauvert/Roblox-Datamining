-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local AvatarExperienceNavigationModule = require(Parent.AvatarExperienceNavigation)
local _ = require(Parent.RobloxAppEnums)
local _ = require(Parent.UnifiedEventEnums)
local AvatarScreenProperties = AvatarExperienceNavigationModule.AvatarRoute.AvatarScreenProperties

return function(p1)
	-- upvalues: AvatarScreenProperties (copy)
	if typeof(p1) == "string" and p1 ~= "" then
		local AvatarScreenProperty = AvatarScreenProperties[p1]
		
		return if AvatarScreenProperty and AvatarScreenProperty.analyticsData then AvatarScreenProperty.analyticsData.unifiedLoggingSurface else nil
	else
		return nil
	end
end