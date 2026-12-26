-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local CreatorAnalyticsModule = require(BuildExperience.Parent.DataHydration.CreatorAnalytics)
local AnalyticsKeysModule = require(BuildExperience.Analytics.AnalyticsKeys)
local MetricGranularity = CreatorAnalyticsModule.MetricGranularity
local WindowId = { LastWeek = "LastWeek", LastMonth = "LastMonth" }

local function dailyWindow(Id, LabelKey, Days: number, CreatorHubRangeType)
	-- upvalues: MetricGranularity (copy)
	return {
		id = Id,
		labelKey = LabelKey,
		lookbackSeconds = Days * 86400,
		days = Days,
		granularity = MetricGranularity.OneDay,
		creatorHubRangeType = CreatorHubRangeType
	}
end

local LastWeek = {
	lookbackSeconds = 604800,
	days = 7,
	creatorHubRangeType = "Last7Days",
	id = WindowId.LastWeek,
	labelKey = AnalyticsKeysModule.ANALYTICS_WINDOW_LAST_WEEK,
	granularity = MetricGranularity.OneDay
}
local LastMonth = {
	lookbackSeconds = 2419200,
	days = 28,
	creatorHubRangeType = "Last28Days",
	id = WindowId.LastMonth,
	labelKey = AnalyticsKeysModule.ANALYTICS_WINDOW_LAST_MONTH,
	granularity = MetricGranularity.OneDay
}
local Windows = { LastMonth, LastWeek }
local WindowById = {}

for _, Window in Windows do
	WindowById[Window.id] = Window
end
return {
	Windows = Windows,
	WindowById = WindowById,
	WindowId = WindowId,
	LastWeek = LastWeek,
	LastMonth = LastMonth,
	DEFAULT_WINDOW_ID = WindowId.LastWeek
}