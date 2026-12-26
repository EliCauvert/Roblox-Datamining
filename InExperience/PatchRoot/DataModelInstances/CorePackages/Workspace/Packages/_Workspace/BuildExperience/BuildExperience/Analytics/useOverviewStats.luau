-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Parent.DataHydration.CreatorAnalytics)
local AnalyticsMetricModule = require(BuildExperience.Analytics.AnalyticsMetric)
local _ = require(BuildExperience.Analytics.AnalyticsWindow)
local UseExperienceMetricSeriesModule = require(BuildExperience.Analytics.useExperienceMetricSeries)

return function(p1, p2, p3)
	-- upvalues: UseExperienceMetricSeriesModule (copy), AnalyticsMetricModule (copy)
	local function latestFor(Arppu) --[[ Line: 28 | Recovered 6 calls inlined by the compiler ]]
		-- upvalues: p3 (copy)
		return if p3 == nil then nil else p3[Arppu.id]
	end
	
	local DailyActiveUsers = AnalyticsMetricModule.DailyActiveUsers
	local UseExperienceMetricSeriesModuleResult = UseExperienceMetricSeriesModule(p1, AnalyticsMetricModule.DailyActiveUsers, p2, latestFor(DailyActiveUsers))
	local TotalPlaytime = AnalyticsMetricModule.TotalPlaytime
	local UseExperienceMetricSeriesModuleResult1 = UseExperienceMetricSeriesModule(p1, AnalyticsMetricModule.TotalPlaytime, p2, latestFor(TotalPlaytime))
	local PlaythroughRate = AnalyticsMetricModule.PlaythroughRate
	local UseExperienceMetricSeriesModuleResult2 = UseExperienceMetricSeriesModule(p1, AnalyticsMetricModule.PlaythroughRate, p2, latestFor(PlaythroughRate))
	local D1Retention = AnalyticsMetricModule.D1Retention
	local UseExperienceMetricSeriesModuleResult3 = UseExperienceMetricSeriesModule(p1, AnalyticsMetricModule.D1Retention, p2, latestFor(D1Retention))
	local PayerConversion = AnalyticsMetricModule.PayerConversion
	local UseExperienceMetricSeriesModuleResult4 = UseExperienceMetricSeriesModule(p1, AnalyticsMetricModule.PayerConversion, p2, latestFor(PayerConversion))
	local Arppu = AnalyticsMetricModule.Arppu
	local UseExperienceMetricSeriesModuleResult5 = UseExperienceMetricSeriesModule(p1, AnalyticsMetricModule.Arppu, p2, latestFor(Arppu))
	
	return {
		[AnalyticsMetricModule.DailyActiveUsers.id] = UseExperienceMetricSeriesModuleResult,
		[AnalyticsMetricModule.TotalPlaytime.id] = UseExperienceMetricSeriesModuleResult1,
		[AnalyticsMetricModule.PlaythroughRate.id] = UseExperienceMetricSeriesModuleResult2,
		[AnalyticsMetricModule.D1Retention.id] = UseExperienceMetricSeriesModuleResult3,
		[AnalyticsMetricModule.PayerConversion.id] = UseExperienceMetricSeriesModuleResult4,
		[AnalyticsMetricModule.Arppu.id] = UseExperienceMetricSeriesModuleResult5
	}
end