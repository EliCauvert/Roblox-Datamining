local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarExperienceAnalyticsModule = require(AvatarWorkshop.Parent.AvatarExperienceAnalytics)
local FFlagAvatarWorkshopTelemetryModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)

return function(StatName, DeltaMs, MetaData)
	-- upvalues: FFlagAvatarWorkshopTelemetryModule (copy), AvatarExperienceAnalyticsModule (copy)
	if FFlagAvatarWorkshopTelemetryModule then
		AvatarExperienceAnalyticsModule.sendAXStat({
			statName = StatName,
			deltaMs = DeltaMs,
			metaData = MetaData
		})
		
		return
	end
end