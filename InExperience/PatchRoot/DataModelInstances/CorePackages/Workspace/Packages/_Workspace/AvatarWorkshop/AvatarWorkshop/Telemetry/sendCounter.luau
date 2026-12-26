-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarExperienceAnalyticsModule = require(AvatarWorkshop.Parent.AvatarExperienceAnalytics)
local TelemetryModule = require(AvatarWorkshop.Constants.Telemetry)
local FFlagAvatarWorkshopTelemetryModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)

return function(p1, Tbl)
	-- upvalues: FFlagAvatarWorkshopTelemetryModule (copy), TelemetryModule (copy), AvatarExperienceAnalyticsModule (copy)
	if not FFlagAvatarWorkshopTelemetryModule then return end
	local Tbl1 = Tbl
	
	if Tbl and Tbl.message and TelemetryModule.MAX_MESSAGE_LENGTH < #Tbl.message then
		local Copy = table.clone(Tbl)
		Copy.message = string.sub(Tbl.message, 1, TelemetryModule.MAX_MESSAGE_LENGTH)
		Tbl1 = Copy
	end
	AvatarExperienceAnalyticsModule.sendAXCounterV2(p1, Tbl1)
end