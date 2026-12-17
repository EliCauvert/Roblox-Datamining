local BuildExperience = script:FindFirstAncestor("BuildExperience")
local AnalyticsUnitModule = require(BuildExperience.Analytics.AnalyticsUnit)
local FFlagBuildAnalyticsSubMinuteSecondsModule = require(BuildExperience.Flags.FFlagBuildAnalyticsSubMinuteSeconds)
local CompactDurationModule = require(BuildExperience.Analytics.compactDuration)
local FormatStatNumberModule = require(BuildExperience.Analytics.formatStatNumber)

return function(Value: number, Minutes, p1, p2)
	-- upvalues: FFlagBuildAnalyticsSubMinuteSecondsModule (copy), AnalyticsUnitModule (copy), CompactDurationModule (copy), FormatStatNumberModule (copy)
	return if FFlagBuildAnalyticsSubMinuteSecondsModule and Minutes == AnalyticsUnitModule.Minutes then CompactDurationModule.roundsToZero(Value) else FormatStatNumberModule(math.abs(Value), Minutes, p1, p2) == FormatStatNumberModule(0, Minutes, p1, p2)
end