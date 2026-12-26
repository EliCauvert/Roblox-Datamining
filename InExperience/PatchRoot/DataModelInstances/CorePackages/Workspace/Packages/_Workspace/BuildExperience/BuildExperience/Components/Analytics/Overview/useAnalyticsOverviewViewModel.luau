-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.9ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationService = game:GetService("LocalizationService")
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local NumberLocalization = LocalizationModule.NumberLocalization
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local IconName = FoundationModule.Enums.IconName
local DataStatus = require(Parent.DataHydration.CreatorAnalytics).DataStatus
local AnalyticsKeysModule = require(BuildExperience.Analytics.AnalyticsKeys)
local AnalyticsMetricModule = require(BuildExperience.Analytics.AnalyticsMetric)
local AnalyticsUnitModule = require(BuildExperience.Analytics.AnalyticsUnit)
local AnalyticsWindowModule = require(BuildExperience.Analytics.AnalyticsWindow)
local UseMetricMetadataModule = require(BuildExperience.Analytics.useMetricMetadata)
local UseOverviewStatsModule = require(BuildExperience.Analytics.useOverviewStats)
local UseInstantStatsModule = require(BuildExperience.Analytics.useInstantStats)
local _ = require(BuildExperience.Components.Analytics.StatsCard.StatsCard)
local _ = require(script.Parent.InstantStatCard)
local _ = require(script.Parent.AnalyticsOverviewView)
local MetricValueRoundsToZeroModule = require(BuildExperience.Analytics.metricValueRoundsToZero)
local ScaleValueToUnitModule = require(BuildExperience.Analytics.scaleValueToUnit)
local Ids = {}

for _, OverviewMetric in AnalyticsMetricModule.OverviewMetrics do
	table.insert(Ids, OverviewMetric.id)
end
local NoDataPlaceholderModule = require(BuildExperience.Components.Analytics.noDataPlaceholder)

return function(UniverseId, Window, Id, MetricId, Callback)
	-- upvalues: LocalizationService (copy), UseMetricMetadataModule (copy), Ids (copy), UseOverviewStatsModule (copy), UseInstantStatsModule (copy), AnalyticsKeysModule (copy), AnalyticsWindowModule (copy), AnalyticsMetricModule (copy), UseLocalizationFunction (copy), ScaleValueToUnitModule (copy), DataStatus (copy), MetricValueRoundsToZeroModule (copy), AnalyticsUnitModule (copy), ReactModule (copy), IconName (copy), NumberLocalization (copy), NoDataPlaceholderModule (copy)
	local RobloxLocaleId = LocalizationService.RobloxLocaleId
	local UseMetricMetadataModuleResult = UseMetricMetadataModule(Ids)
	local UseOverviewStatsModuleResult = UseOverviewStatsModule(UniverseId, Window, UseMetricMetadataModuleResult.latestByMetric)
	local UseInstantStatsModuleResult = UseInstantStatsModule(UniverseId)
	local Copy = table.clone({
		overviewTitle = AnalyticsKeysModule.ANALYTICS_OVERVIEW_TITLE,
		keyStatsTitle = AnalyticsKeysModule.ANALYTICS_KEY_STATS_TITLE,
		visits = AnalyticsKeysModule.ANALYTICS_INSTANT_VISITS,
		players = AnalyticsKeysModule.ANALYTICS_INSTANT_PLAYERS,
		likes = AnalyticsKeysModule.ANALYTICS_INSTANT_LIKES,
		[AnalyticsWindowModule.LastWeek.id] = AnalyticsWindowModule.LastWeek.labelKey,
		[AnalyticsWindowModule.LastMonth.id] = AnalyticsWindowModule.LastMonth.labelKey
	})
	
	for _, OverviewMetric in AnalyticsMetricModule.OverviewMetrics do
		Copy[OverviewMetric.id] = OverviewMetric.titleKey
	end
	local UseLocalizationResult = UseLocalizationFunction(Copy)
	
	local function copy(p1)
		-- upvalues: UseLocalizationResult (copy)
		return UseLocalizationResult[p1]
	end
	
	local function titleFor(p1) --[[ Line: 95 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: UseLocalizationResult (copy)
		return UseLocalizationResult[p1.id]
	end
	
	local StatsCards = {}
	
	for LayoutOrder, OverviewMetric1 in AnalyticsMetricModule.OverviewMetrics do
		local UseOverviewStatsModuleResultEntry = UseOverviewStatsModuleResult[OverviewMetric1.id]
		local ScaleValueToUnitModuleResult = ScaleValueToUnitModule(UseOverviewStatsModuleResultEntry.latest or 0, OverviewMetric1.unit)
		local HasLatestByMetricEntry: boolean = UseMetricMetadataModuleResult.latestByMetric ~= nil and UseMetricMetadataModuleResult.latestByMetric[OverviewMetric1.id] ~= nil
		local IsStatusMatch: boolean = UseMetricMetadataModuleResult.status == DataStatus.NotReady or UseMetricMetadataModuleResult.status == DataStatus.Ready and (HasLatestByMetricEntry and UseOverviewStatsModuleResultEntry.status == DataStatus.NotReady)
		local ScaleValueToUnitModuleResult1 = if UseOverviewStatsModuleResultEntry.priorValue == nil then nil else ScaleValueToUnitModule(UseOverviewStatsModuleResultEntry.priorValue, OverviewMetric1.unit)
		local NoScaleValueToUnitModuleResult: boolean = ScaleValueToUnitModuleResult1 == nil or not MetricValueRoundsToZeroModule(ScaleValueToUnitModuleResult1, OverviewMetric1.unit, nil, RobloxLocaleId)
		StatsCards[LayoutOrder] = {
			title = titleFor(OverviewMetric1),
			statValue = ScaleValueToUnitModuleResult,
			statUnit = OverviewMetric1.unit,
			statIcon = OverviewMetric1.icon,
			deltaValue = if NoScaleValueToUnitModuleResult then UseOverviewStatsModuleResultEntry.trendPct else ScaleValueToUnitModuleResult,
			deltaUnit = if NoScaleValueToUnitModuleResult then AnalyticsUnitModule.Percent else OverviewMetric1.unit,
			hasData = UseOverviewStatsModuleResultEntry.hasData,
			isLoading = IsStatusMatch,
			isSelected = OverviewMetric1.id == Id,
			onActivated = if UseOverviewStatsModuleResultEntry.hasData then function()
				-- upvalues: Callback (copy), OverviewMetric1 (copy)
				Callback(OverviewMetric1.id)
			end else nil,
			layoutOrder = LayoutOrder,
			testId = "stat-" .. OverviewMetric1.id
		}
	end
	local Visits = UseLocalizationResult.visits
	local Players = UseLocalizationResult.players
	local Likes = UseLocalizationResult.likes
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Visits (copy), IconName (upval), UseInstantStatsModuleResult (copy), Players (copy), Likes (copy), NumberLocalization (upval), RobloxLocaleId (copy), NoDataPlaceholderModule (upval)
		local T = {}
		
		for i, Value in {
			{
				key = "visits",
				label = Visits,
				icon = IconName.Eye,
				value = UseInstantStatsModuleResult.visits,
				isLoading = UseInstantStatsModuleResult.visitsLoading
			},
			{
				key = "players",
				label = Players,
				icon = IconName.ThreePeople,
				value = UseInstantStatsModuleResult.players,
				isLoading = UseInstantStatsModuleResult.playersLoading
			},
			{
				key = "likes",
				label = Likes,
				icon = IconName.ThumbUp,
				value = UseInstantStatsModuleResult.likes,
				isLoading = UseInstantStatsModuleResult.likesLoading
			}
		} do
			T[i] = {
				label = Value.label,
				valueText = if Value.value == nil then NoDataPlaceholderModule else NumberLocalization.localize(Value.value, RobloxLocaleId),
				icon = Value.icon,
				isLoading = Value.isLoading,
				testId = "instant-" .. Value.key
			}
		end
		return T
	end, {
		UseInstantStatsModuleResult,
		RobloxLocaleId,
		Visits,
		Players,
		Likes
	})
	local Windows = {}
	
	for i, Window1 in AnalyticsWindowModule.Windows do
		Windows[i] = { id = Window1.id, label = titleFor(Window1) }
	end
	return {
		overviewTitle = UseLocalizationResult.overviewTitle,
		keyStatsTitle = UseLocalizationResult.keyStatsTitle,
		instantStats = UseMemoResult,
		statsCards = StatsCards,
		windows = Windows,
		sheet = if MetricId == nil or AnalyticsMetricModule.MetricById[MetricId] == nil then nil else {
			metricId = MetricId,
			universeId = UniverseId,
			window = Window,
			latestAvailableTime = if UseMetricMetadataModuleResult.latestByMetric == nil then nil else UseMetricMetadataModuleResult.latestByMetric[MetricId],
			metadataStatus = UseMetricMetadataModuleResult.status
		}
	}
end