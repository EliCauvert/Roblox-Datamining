-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Parent.DataHydration.CreatorAnalytics)
local _ = require(BuildExperience.Analytics.AnalyticsMetric)
local _ = require(BuildExperience.Analytics.AnalyticsWindow)
local FFlagBuildAnalyticsGoalsModule = require(BuildExperience.Flags.FFlagBuildAnalyticsGoals)

return function(UniverseId, p1, p2, EndTime)
	-- upvalues: FFlagBuildAnalyticsGoalsModule (copy)
	return {
		universeId = UniverseId,
		metric = p1.id,
		granularity = p2.granularity,
		lookbackSeconds = p2.lookbackSeconds * 2,
		endTime = EndTime,
		filters = if FFlagBuildAnalyticsGoalsModule then p1.filters else nil
	}
end