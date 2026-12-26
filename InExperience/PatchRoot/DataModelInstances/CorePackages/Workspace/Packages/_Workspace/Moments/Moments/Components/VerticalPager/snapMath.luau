-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Module = {
	advanceCriticalDampedSpring = function(p1, p2, p3, Scale, Scale1: number)
		local ScaledScale = math.tau * Scale1
		local v1 = p1 - p3
		local ScaledScaledScale = ScaledScale * Scale
		local Exponential = math.exp(-ScaledScaledScale)
		local NewScaledScale = p2 + ScaledScale * v1
		
		return p3 + (v1 + NewScaledScale * Scale) * Exponential, (p2 - NewScaledScale * ScaledScaledScale) * Exponential
	end,
	offsetForIndex = function(A: number, Scale)
		return (A - 1) * Scale
	end,
	clampIndex = function(Value: number, MaxValue: number): number
		return if MaxValue <= 0 then 1 else math.clamp(Value, 1, MaxValue)
	end,
	projectSnapOffset = function(p1, Scale, Scale1)
		return p1 - Scale * Scale1
	end
}

function Module.resolveSnapIndex(p1, p2, p3: number, p4: number, p5)
	-- upvalues: Module (copy)
	if p4 <= 0 or p3 <= 0 then
		return 1
	else
		local Value = p1 / p3
		local ProjectSnapOffsetResultDelta = Module.projectSnapOffset(p1, p2, p5) - p1
		local A = p3 * 0.5
		
		return Module.clampIndex(if A < ProjectSnapOffsetResultDelta then math.floor(Value) + 2 elseif ProjectSnapOffsetResultDelta < -A then math.ceil(Value) else math.round(Value) + 1, p4)
	end
end

function Module.getVisibleWindow(p1, p2, p3: number)
	-- upvalues: Module (copy)
	if p3 <= 0 then
		return { startIndex = 1, endIndex = 0 }
	else
		local ClampIndexResult = Module.clampIndex(p1, p3)
		
		return {
			startIndex = math.max(1, ClampIndexResult - p2),
			endIndex = math.min(p3, ClampIndexResult + p2)
		}
	end
end

function Module.reindexAfterRemoval(p1: number, p2, p3: number)
	-- upvalues: Module (copy)
	if p3 <= 0 then
		return 1
	elseif p2 < p1 then
		return Module.clampIndex(p1 - 1, p3)
	else
		return Module.clampIndex(p1, p3)
	end
end

function Module.neighborForRemoval(p1: number, p2): number
	return if p1 < p2 then p1 + 1 else p1 - 1
end

function Module.nearestIndexForOffset(p1, p2: number, p3: number)
	-- upvalues: Module (copy)
	if p3 <= 0 then
		return 1
	elseif p2 <= 0 then
		return 1
	else
		return Module.clampIndex(math.round(p1 / p2) + 1, p3)
	end
end

function Module.resolveSettleIndex(p1: number, p2, p3: number, p4: number, p5, p6: number)
	-- upvalues: Module (copy)
	if p4 <= 0 or p3 <= 0 then
		return Module.clampIndex(p1, p4)
	end
	local OffsetForIndexResultRatio = (p2 - Module.offsetForIndex(p1, p3)) / p3
	local A: number = p1
	
	if p5 < OffsetForIndexResultRatio then
		local Largest = math.max(1, (math.round(OffsetForIndexResultRatio)))
		
		if p6 ~= nil then
			Largest = math.min(Largest, p6)
		end
		A = p1 + Largest
	elseif OffsetForIndexResultRatio < -p5 then
		local Smallest = math.min(-1, (math.round(OffsetForIndexResultRatio)))
		
		if p6 ~= nil then
			Smallest = math.max(Smallest, -p6)
		end
		A = p1 + Smallest
	end
	return Module.clampIndex(A, p4)
end

return Module