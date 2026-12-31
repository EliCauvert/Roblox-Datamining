local BuildExperience = script:FindFirstAncestor("BuildExperience")
local CreatorAnalyticsModule = require(BuildExperience.Parent.DataHydration.CreatorAnalytics)
local _ = require(BuildExperience.Analytics.AnalyticsMetric)
local _ = require(BuildExperience.Analytics.AnalyticsWindow)
local FFlagBuildAnalyticsPeriodSummary = CreatorAnalyticsModule.FFlagBuildAnalyticsPeriodSummary
local FFlagBuildAnalyticsGoalsModule = require(BuildExperience.Flags.FFlagBuildAnalyticsGoals)

return function(UniverseId, p1, p2, EndTime)
	-- upvalues: FFlagBuildAnalyticsGoalsModule (copy), FFlagBuildAnalyticsPeriodSummary (copy), CreatorAnalyticsModule (copy)
	return {
		universeId = UniverseId,
		metric = p1.id,
		granularity = p2.granularity,
		lookbackSeconds = p2.lookbackSeconds * 2,
		endTime = EndTime,
		filters = if FFlagBuildAnalyticsGoalsModule or FFlagBuildAnalyticsPeriodSummary and p1.id == CreatorAnalyticsModule.MetricId.AverageSessionLengthMinutes then p1.filters else nil
	}
end