local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarExperienceAnalyticsModule = require(AvatarWorkshop.Parent.AvatarExperienceAnalytics)
local FFlagAvatarWorkshopTelemetryModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)

return function(p1, p2)
	-- upvalues: FFlagAvatarWorkshopTelemetryModule (copy), AvatarExperienceAnalyticsModule (copy)
	if FFlagAvatarWorkshopTelemetryModule then
		AvatarExperienceAnalyticsModule.sendAXCounterV2(p1, p2)
		
		return
	end
end