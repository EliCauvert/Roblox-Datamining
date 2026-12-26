-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("AppLaunchTracker").Parent.LoggingProtocol)
local _ = require(script.Parent.AppLaunchTrackerTypes)
local DiscoveryAppLaunchMilestonesHundredthsPercent = game:DefineFastInt("DiscoveryAppLaunchMilestonesHundredthsPercent", 0)
local Data = {
	eventName = "DiscoveryAppLaunch_Milestones",
	description = "App launch rodux actions",
	links = "",
	backends = {
		LoggingProtocolModule.TelemetryBackends.Points,
		LoggingProtocolModule.TelemetryBackends.EventIngest
	},
	throttlingPercentage = DiscoveryAppLaunchMilestonesHundredthsPercent,
	lastUpdated = { 24, 11, 4 }
}
local Data1 = {
	eventName = "DiscoveryAppLaunch_Error",
	description = "Error related to discovery app launch metric tracking",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	throttlingPercentage = game:DefineFastInt("DiscoveryAppLaunchErrorHundredthsPercent", 0),
	lastUpdated = { 24, 11, 4 }
}

return {
	reportStatsforMilestone = function(p1, Milestone, p2, DurationMs, List, NumTilesInit, NumTileRenders, NumFeedItems, NumFeedRenders, TotalSduiDurationMs)
		-- upvalues: DiscoveryAppLaunchMilestonesHundredthsPercent (copy), Data (copy)
		assert(p1, "LoggingProtocol must exist")
		
		if DiscoveryAppLaunchMilestonesHundredthsPercent > 0 then
			local Data1 = {
				milestone = Milestone,
				milestoneSpan = `{p2}-{Milestone}`,
				durationMs = DurationMs,
				numTilesInit = NumTilesInit,
				numTileRenders = NumTileRenders,
				numFeedItems = NumFeedItems,
				numFeedRenders = NumFeedRenders,
				totalSduiDurationMs = TotalSduiDurationMs
			}
			
			for i, Value in List do
				Data1[i] = Value
			end
			p1:logRobloxTelemetryEvent(Data, { Enum.TelemetryStandardizedField.AddOsInfo }, Data1)
		end
	end,
	reportError = function(p3, ErrorTag)
		-- upvalues: Data1 (copy)
		p3:logRobloxTelemetryCounter(Data1, 1, { errorTag = ErrorTag })
	end
}