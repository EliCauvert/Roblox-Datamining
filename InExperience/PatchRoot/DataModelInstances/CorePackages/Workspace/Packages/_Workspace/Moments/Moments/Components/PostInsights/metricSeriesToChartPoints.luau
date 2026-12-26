-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local _ = require(Parent.AnalyticsMetricChart)
local _ = require(Parent.DataHydration.CreatorAnalytics)

local function toRfc3339(ScaledFlooredStartUnix): string --[[ Line: 34 | Recovered 1 call inlined by the compiler ]]
	return (os.date("!%Y-%m-%dT%H:%M:%SZ", ScaledFlooredStartUnix))
end

return function(p1, p2)
	-- upvalues: toRfc3339 (copy)
	local NewValues = {}
	
	if p1 ~= nil then
		for _, DataPoint in p1.dataPoints do
			local _DateTime = DateTime.fromIsoDate(DataPoint.time)
			
			if _DateTime ~= nil and type(DataPoint.value) == "number" then
				local ScaledFlooredUnixTimestamp = math.floor(_DateTime.UnixTimestamp / p2.bucketSeconds) * p2.bucketSeconds
				NewValues[ScaledFlooredUnixTimestamp] = (NewValues[ScaledFlooredUnixTimestamp] or 0) + DataPoint.value
			end
		end
	end
	local Points = {}
	local Total = 0
	local HasData = false
	local ScaledFlooredStartUnix = math.floor(p2.startUnix / p2.bucketSeconds) * p2.bucketSeconds
	while ScaledFlooredStartUnix < p2.endUnix do
		local NewValue = NewValues[ScaledFlooredStartUnix]
		
		if NewValue == nil then
			NewValue = 0
		else
			HasData = true
		end
		Total += NewValue
		table.insert(Points, {
			time = toRfc3339(ScaledFlooredStartUnix),
			value = NewValue
		})
		ScaledFlooredStartUnix += p2.bucketSeconds
	end
	return { points = Points, total = Total, hasData = HasData }
end