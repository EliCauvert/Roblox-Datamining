-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local MetricGranularity = require(BuildExperience.Parent.DataHydration.CreatorAnalytics).MetricGranularity
local FillMetricSeriesGapsModule = require(BuildExperience.Analytics.fillMetricSeriesGaps)
local Config = {
	hasData = false,
	latest = nil,
	trendPct = 0,
	priorValue = nil
}

local function deriveSimpleSummary(Tbl)
	local Copy = table.clone(Tbl)
	table.sort(Copy, function(A, B): boolean
		return A.time < B.time
	end)
	local Value = Copy[1].value
	local Value1 = Copy[#Copy].value
	
	return {
		hasData = true,
		priorValue = nil,
		latest = Value1,
		trendPct = if Value == nil or Value == 0 then 0 else (Value1 - Value) / Value
	}
end

local function averageRange(DataPoints, A, Count): number --[[ Line: 58 | Recovered 2 calls inlined by the compiler ]]
	local NewCount = Count - A + 1
	
	if NewCount < 1 then
		return 0
	end
	local NewValue = 0
	
	for i = A, Count do
		NewValue += DataPoints[i].value
	end
	return NewValue / NewCount
end

return function(p1, p2)
	-- upvalues: Config (copy), MetricGranularity (copy), deriveSimpleSummary (copy), FillMetricSeriesGapsModule (copy), averageRange (copy)
	local DataPoints = if p1 == nil then nil else p1.dataPoints
	
	if DataPoints == nil or #DataPoints == 0 then
		return Config
	end
	if p2 == nil or p1 ~= nil and p1.granularity ~= MetricGranularity.OneDay then
		return (deriveSimpleSummary(DataPoints))
	end
	local FillMetricSeriesGapsModuleResult = FillMetricSeriesGapsModule(p1, {
		lookbackSeconds = p2.lookbackSeconds * 2,
		endUnix = p2.endUnix
	})
	local DataPoints1 = if FillMetricSeriesGapsModuleResult == nil then DataPoints else FillMetricSeriesGapsModuleResult.dataPoints
	local CountDataPoints1 = #DataPoints1
	local FlooredCountDataPoints1 = math.floor(CountDataPoints1 / 2)
	
	if FlooredCountDataPoints1 < 1 then
		return (deriveSimpleSummary(DataPoints))
	end
	local AverageRangeResult: number = averageRange(DataPoints1, 1, FlooredCountDataPoints1)
	local NewCountDataPoints = CountDataPoints1 - FlooredCountDataPoints1 + 1
	local AverageRangeResult1: number = averageRange(DataPoints1, NewCountDataPoints, CountDataPoints1)
	return {
		hasData = true,
		latest = AverageRangeResult1,
		trendPct = if AverageRangeResult == 0 then 0 else (AverageRangeResult1 - AverageRangeResult) / AverageRangeResult,
		priorValue = AverageRangeResult
	}
end