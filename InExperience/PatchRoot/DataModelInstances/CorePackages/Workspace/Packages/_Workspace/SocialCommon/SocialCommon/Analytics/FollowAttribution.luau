-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local TelemetryService = game:GetService("TelemetryService")

return {
	Surface = { Profile = "Profile", Moments = "Moments" },
	Source = { MomentsFeed = "MomentsFeed" },
	reportFollowSuccess = require(script.Parent.createFollowAttributionReporter)(function(Config, Data)
		-- upvalues: TelemetryService (copy)
		TelemetryService:LogEvent(Config, Data)
	end)
}