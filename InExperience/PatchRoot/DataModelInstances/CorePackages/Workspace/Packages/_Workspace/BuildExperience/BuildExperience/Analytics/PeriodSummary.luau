local Parent = script:FindFirstAncestor("BuildExperience").Parent
local _ = require(Parent.Signals)
local CreatorAnalyticsModule = require(Parent.DataHydration.CreatorAnalytics)
local config = {
	AverageSessionLengthMinutes = true,
	AverageRevenuePerPayingUser = true,
	ForwardD1Retention = true,
	ForwardD7Retention = true,
	PayingUsersCVR = true,
	RFYPlayThroughRate = true
}

local function companionParams(Tbl)
	-- upvalues: config (copy), CreatorAnalyticsModule (copy)
	if Tbl.universeId <= 0 or Tbl.universeId % 1 ~= 0 or not config[Tbl.metric] or Tbl.granularity ~= CreatorAnalyticsModule.MetricGranularity.OneDay or Tbl.lookbackSeconds < 172800 or Tbl.breakdowns ~= nil and #Tbl.breakdowns > 0 then
		return nil, nil
	end
	local _DateTime = DateTime.fromIsoDate(Tbl.endTime)
	
	if _DateTime == nil then
		return nil, nil
	else
		local LookbackSecondsRatio = Tbl.lookbackSeconds / 2
		local UnixTimestampDelta = _DateTime.UnixTimestamp - _DateTime.UnixTimestamp % 86400
		local Copy = table.clone(Tbl)
		Copy.granularity = CreatorAnalyticsModule.MetricGranularity.None
		Copy.lookbackSeconds = LookbackSecondsRatio - 86400
		Copy.endTime = os.date("!%Y-%m-%dT%H:%M:%SZ", UnixTimestampDelta)
		Copy.requestSummary = true
		local Copy1 = table.clone(Copy)
		Copy1.endTime = os.date("!%Y-%m-%dT%H:%M:%SZ", UnixTimestampDelta - LookbackSecondsRatio)
		
		return Copy, Copy1
	end
end

return {
	companionParams = companionParams,
	readCompanions = function(p1, p2, p3)
		-- upvalues: companionParams (copy)
		local CompanionParamsResult, CompanionParamsResult2 = companionParams(p2)
		
		if CompanionParamsResult == nil or CompanionParamsResult2 == nil then
			return nil, nil
		end
		local DataResult = p1.getAndFetchMetric(CompanionParamsResult).data(p3)
		local DataResult1 = p1.getAndFetchMetric(CompanionParamsResult2).data(p3)
		local PeriodSummary = if DataResult == nil then nil else DataResult.periodSummary
		
		if DataResult1 == nil then
			return PeriodSummary, nil
		else
			return PeriodSummary, DataResult1.periodSummary
		end
	end
}