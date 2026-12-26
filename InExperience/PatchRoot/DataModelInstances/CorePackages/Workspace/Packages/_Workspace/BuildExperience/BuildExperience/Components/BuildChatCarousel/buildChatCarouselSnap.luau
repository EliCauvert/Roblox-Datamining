-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Module = {
	FLICK_VELOCITY = 500,
	MIN_FLICK_DISTANCE = 10,
	EDGE_RESISTANCE = 0.3,
	offsetForIndex = function(p1: number, p2, p3)
		return (1 - p1) * (p2 + p3)
	end,
	clampIndex = function(Value: number, MaxValue: number): number
		return if MaxValue <= 0 then 1 else math.clamp(Value, 1, MaxValue)
	end
}

function Module.nearestIndexForOffset(p1, p2: number, p3)
	-- upvalues: Module (copy)
	if p2 <= 0 then
		return 1
	else
		return Module.clampIndex(math.round(-p1 / p2) + 1, p3)
	end
end

function Module.resolveSnapIndex(p1: number, Value2: number, Value: number, p2: number, p3, p4)
	-- upvalues: Module (copy)
	local Value1 = if p4 == nil then Value2 else p4
	local A = 0
	
	if math.abs(Value) >= 500 and math.abs(Value1) >= 10 then
		if Value * Value1 > 0 then
			A = if Value < 0 then 1 else -1
		end
	elseif p2 > 0 and p2 / 2 <= math.abs(Value2) then
		A = if Value2 < 0 then 1 else -1
	end
	return Module.clampIndex(p1 + A, p3)
end

function Module.applyEdgeResistance(p1: number, p2: number, p3): number
	local Enabled: boolean = p2 <= 1 and p1 > 0
	local Enabled1: boolean = p3 <= p2 and p1 < 0
	
	return if Enabled or Enabled1 then p1 * 0.3 else p1
end

return Module