-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local DragIntentModule = require(Foundation.Enums.DragIntent)
local InternalDrawerSideModule = require(Foundation.Enums.InternalDrawerSide)

local function resolveThreshold(DistanceFraction, A) --[[ Line: 75 | Recovered 1 call inlined by the compiler ]]
	return if DistanceFraction == nil then A else DistanceFraction
end

return {
	DEFAULT_DISTANCE_FRACTION = 0.3,
	DEFAULT_VELOCITY_THRESHOLD = 400,
	classifyDrag = function(Value: number, Value1: number, p1, p2)
		-- upvalues: DragIntentModule (copy)
		local Magnitude = math.abs(Value)
		local AbsoluteValue1 = math.abs(Value1)
		
		return if p1 < AbsoluteValue1 and Magnitude <= AbsoluteValue1 then DragIntentModule.Ignore elseif Magnitude <= p1 then DragIntentModule.Pending elseif p2 == nil or not (Value * p2 <= 0) then DragIntentModule.Claim else DragIntentModule.Ignore
	end,
	closeSign = function(Start)
		-- upvalues: InternalDrawerSideModule (copy)
		return -(if Start == InternalDrawerSideModule.Start then 1 else -1)
	end,
	distanceAlong = function(Scale, p1, p2): number
		return (math.max(0, (p2 - p1) * Scale))
	end,
	freshVelocity = function(p1, p2, p3)
		return if p3 - p2 > 0.1 then 0 else p1
	end,
	openSign = function(Start): number
		-- upvalues: InternalDrawerSideModule (copy)
		return if Start == InternalDrawerSideModule.Start then 1 else -1
	end,
	passedThreshold = function(p1: number, p2: number, p3, Scale, p4): boolean
		return not (p2 <= 0) and (p4 <= p3 or p1 > 0 and Scale * p2 <= p1)
	end,
	progress = function(p1, p2: number): number
		return if p2 <= 0 then 0 else math.clamp(p1 / p2, 0, 1)
	end,
	resolveThresholds = function(p1)
		-- upvalues: resolveThreshold (copy)
		local DistanceFraction = p1.distanceFraction
		local ResolveThresholdResult = resolveThreshold(DistanceFraction, 0.3)
		local VelocityThreshold = p1.velocityThreshold
		
		if VelocityThreshold == nil then
			return ResolveThresholdResult, 400
		else
			return ResolveThresholdResult, VelocityThreshold
		end
	end,
	shouldCommit = function(p1, Scale, p2: number, Scale1, p3, p4): boolean
		local Largest = math.max(0, (p1.lastX - p1.startX) * Scale)
		local VelocityX = p1.velocityX
		local ScaledScale = (if p4 - p1.lastTime > 0.1 then 0 else VelocityX) * Scale
		
		return not (p2 <= 0) and (p3 <= ScaledScale or Largest > 0 and Scale1 * p2 <= Largest)
	end,
	velocityAlong = function(Scale, Scale1)
		return Scale1 * Scale
	end
}