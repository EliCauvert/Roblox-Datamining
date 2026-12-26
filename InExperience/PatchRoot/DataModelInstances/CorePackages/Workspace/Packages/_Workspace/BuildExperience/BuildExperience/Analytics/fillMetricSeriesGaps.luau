-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local MetricGranularity = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.CreatorAnalytics).MetricGranularity

local function toIsoDay(p1)
	return DateTime.fromUnixTimestamp(p1):ToIsoDate()
end

return function(p1, p2)
	-- upvalues: MetricGranularity (copy)
	if p1 == nil or p2 == nil or p1.granularity ~= MetricGranularity.OneDay then
		return p1
	end
	local EndUnixDelta = p2.endUnix - p2.endUnix % 86400
	local NewEndUnixDelta = EndUnixDelta - p2.lookbackSeconds + 86400
	
	if EndUnixDelta < NewEndUnixDelta or (EndUnixDelta - NewEndUnixDelta) / 86400 + 1 > 2000 then
		return p1
	end
	local T = {}
	
	for _, DataPoint in p1.dataPoints do
		local _DateTime = DateTime.fromIsoDate(DataPoint.time)
		
		if _DateTime ~= nil then
			T[_DateTime.UnixTimestamp - _DateTime.UnixTimestamp % 86400] = DataPoint
		end
	end
	local DataPoints = {}
	local NewLookbackSeconds: number = NewEndUnixDelta
	while NewLookbackSeconds <= EndUnixDelta do
		local Entry = T[NewLookbackSeconds]
		table.insert(DataPoints, if Entry == nil then {
			value = 0,
			time = DateTime.fromUnixTimestamp(NewLookbackSeconds):ToIsoDate()
		} else Entry)
		NewLookbackSeconds += 86400
	end
	return { dataPoints = DataPoints, granularity = p1.granularity }
end