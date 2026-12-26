-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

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
	end
end