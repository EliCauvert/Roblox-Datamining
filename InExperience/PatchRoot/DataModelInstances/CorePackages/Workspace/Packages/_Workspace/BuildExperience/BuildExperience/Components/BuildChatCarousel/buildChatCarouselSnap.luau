local BuildChatCarouselSnapModule = {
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

function BuildChatCarouselSnapModule.nearestIndexForOffset(p1, p2: number, p3)
	-- upvalues: BuildChatCarouselSnapModule (copy)
	return if p2 <= 0 then 1 else BuildChatCarouselSnapModule.clampIndex(math.round(-p1 / p2) + 1, p3)
end

function BuildChatCarouselSnapModule.resolveSnapIndex(p1: number, Value2: number, Value: number, p2: number, p3, p4)
	-- upvalues: BuildChatCarouselSnapModule (copy)
	local Value1 = if p4 == nil then Value2 else p4
	local v1 = 0
	
	if math.abs(Value) >= 500 and math.abs(Value1) >= 10 then
		if Value * Value1 > 0 then
			v1 = if Value < 0 then 1 else -1
		end
	elseif p2 > 0 and p2 / 2 <= math.abs(Value2) then
		v1 = if Value2 < 0 then 1 else -1
	end
	return BuildChatCarouselSnapModule.clampIndex(p1 + v1, p3)
end

function BuildChatCarouselSnapModule.applyEdgeResistance(p1: number, p2: number, p3): number
	local v1: boolean = p2 <= 1 and p1 > 0
	local v2: boolean = p3 <= p2 and p1 < 0
	
	return if v1 or v2 then p1 * 0.3 else p1
end

return BuildChatCarouselSnapModule