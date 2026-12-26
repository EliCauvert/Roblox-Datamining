-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local _ = require(script:FindFirstAncestor("AnalyticsMetricChart").Components.MetricChart.MetricChartTypes)
local Config = {
	minX = 0,
	maxX = 1,
	minY = 0,
	maxY = 1,
	points = {},
	yTicks = {}
}

local function niceNum(p1: number, p2): number
	if p1 <= 0 then
		return 1
	else
		local Floored = math.floor((math.log(p1, 10)))
		local A = p1 / 10 ^ Floored
		
		return (if p2 then if A < 1.5 then 1 elseif A < 3 then 2 elseif A < 7 then 5 else 10 elseif A <= 1 then 1 elseif A <= 2 then 2 elseif A <= 5 then 5 else 10) * 10 ^ Floored
	end
end

local function computeYAxis(Value: number, Largest: number)
	if Largest == Value then
		local ScaledMagnitude: number = if Value == 0 then 1 else math.abs(Value) * 0.5
		
		return Value - ScaledMagnitude, Value + ScaledMagnitude, { Value }
	end
	local LargestRatio = (Largest - Value) / 2
	local A = nil
	
	if LargestRatio <= 0 then
		A = 1
	else
		local Floored = math.floor((math.log(LargestRatio, 10)))
		local LargestRatioRatio = LargestRatio / 10 ^ Floored
		A = (if LargestRatioRatio < 1.5 then 1 elseif LargestRatioRatio < 3 then 2 elseif LargestRatioRatio < 7 then 5 else 10) * 10 ^ Floored
	end
	local ScaledFloored = math.floor(Value / A) * A
	local ScaledCeiledLargest = math.ceil(Largest / A) * A
	
	if ScaledCeiledLargest - ScaledFloored < A * 2 then
		ScaledCeiledLargest = ScaledFloored + A * 2
	end
	return ScaledFloored, ScaledCeiledLargest, {
		ScaledFloored,
		(ScaledFloored + ScaledCeiledLargest) / 2,
		ScaledCeiledLargest
	}
end

return function(Entry)
	-- upvalues: Config (copy), computeYAxis (copy)
	if Entry == nil or #Entry == 0 then
		return Config
	end
	local Points = {}
	local Value = Entry[1].value
	local Value1 = Entry[1].value
	
	for i, Value2 in Entry do
		Points[i] = Vector2.new(i - 1, Value2.value)
		Value = math.min(Value, Value2.value)
		Value1 = math.max(Value1, Value2.value)
	end
	local CountEntry = #Entry
	local YAxis, YAxis2, YAxis3 = computeYAxis(Value, Value1)
	local ScaledYAxis = (YAxis2 - YAxis) * 0.1
	
	return {
		minX = 0,
		points = Points,
		maxX = math.max(CountEntry - 1, 1),
		minY = YAxis - ScaledYAxis,
		maxY = YAxis2 + ScaledYAxis,
		yTicks = YAxis3
	}
end