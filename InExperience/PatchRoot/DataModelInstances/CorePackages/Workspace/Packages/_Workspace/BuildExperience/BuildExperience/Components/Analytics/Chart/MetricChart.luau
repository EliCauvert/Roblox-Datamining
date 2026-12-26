-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local AnalyticsMetricChartModule = require(Parent.AnalyticsMetricChart)
local ReactModule = require(Parent.React)
local UseMetricChartContentModule = require(script.Parent.useMetricChartContent)
local UseMetricChartViewModelModule = require(script.Parent.useMetricChartViewModel)
local FFlagBuildAnalyticsSharedMetricChartModule = require(BuildExperience.Flags.FFlagBuildAnalyticsSharedMetricChart)

return function(p1)
	-- upvalues: FFlagBuildAnalyticsSharedMetricChartModule (copy), UseMetricChartContentModule (copy), ReactModule (copy), AnalyticsMetricChartModule (copy), UseMetricChartViewModelModule (copy)
	if FFlagBuildAnalyticsSharedMetricChartModule then
		return ReactModule.createElement(AnalyticsMetricChartModule.MetricChart, (UseMetricChartContentModule(p1)))
	else
		return ReactModule.createElement(AnalyticsMetricChartModule.MetricChartView, (UseMetricChartViewModelModule(p1)))
	end
end