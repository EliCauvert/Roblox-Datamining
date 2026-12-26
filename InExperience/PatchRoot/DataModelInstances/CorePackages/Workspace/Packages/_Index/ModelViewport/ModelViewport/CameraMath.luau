-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local ConstantsModule = require(script.Parent.Constants)
local _ = require(script.Parent.Types)
local Module = {
	getPartsBounds = function(List)
		local MinResult = nil
		local MaxResult = nil
		
		for _, Value in List do
			local _CFrame = Value.CFrame
			local SizeRatio = Value.Size / 2
			local NewAbsResult = (_CFrame.XVector * SizeRatio.X):Abs() + (_CFrame.YVector * SizeRatio.Y):Abs() + (_CFrame.ZVector * SizeRatio.Z):Abs()
			local PositionDelta = _CFrame.Position - NewAbsResult
			local NewPosition = _CFrame.Position + NewAbsResult
			
			if MinResult then
				MinResult = MinResult:Min(PositionDelta)
			else
				MinResult = PositionDelta
			end
			if MaxResult then
				MaxResult = MaxResult:Max(NewPosition)
			else
				MaxResult = NewPosition
			end
		end
		return if MinResult and MaxResult then {
			cframe = CFrame.new((MinResult + MaxResult) / 2),
			size = MaxResult - MinResult
		} else nil
	end,
	getBoundsRadius = function(A: number, Padding)
		return (A / 2).Magnitude * Padding
	end,
	getFitDistance = function(Radius, Degrees: number, AspectRatio)
		local RadiansDegreesRatio = math.rad(Degrees) / 2
		
		return Radius / math.sin((math.min(RadiansDegreesRatio, (math.atan(math.tan(RadiansDegreesRatio) * AspectRatio)))))
	end,
	wrapDeg = function(YawDegDelta: number): number
		local YawDegDeltaRemainder = YawDegDelta % 360
		
		if YawDegDeltaRemainder > 180 then
			YawDegDeltaRemainder -= 360
		end
		return YawDegDeltaRemainder
	end
}

function Module.clampYawDeg(Value: number, p1)
	-- upvalues: Module (copy)
	if p1 then
		return (math.clamp(Value, p1.min, p1.max))
	else
		return Module.wrapDeg(Value)
	end
end

function Module.clampPitchDeg(Value: number, p1): number
	-- upvalues: ConstantsModule (copy)
	local PitchHardLimitDeg: number = ConstantsModule.PitchHardLimitDeg
	
	return (math.clamp(if p1 then math.clamp(Value, p1.min, p1.max) else Value, -PitchHardLimitDeg, PitchHardLimitDeg))
end

function Module.clampPan(Direction, Scale, Scale1)
	local ScaledScale = Scale * Scale1
	
	return if Direction.Magnitude <= ScaledScale then Direction elseif ScaledScale <= 0 then Vector2.zero else Direction.Unit * ScaledScale
end

function Module.applyZoomSteps(Scale, p1)
	-- upvalues: ConstantsModule (copy)
	return Scale * ConstantsModule.ZoomBasePerStep ^ -p1
end

function Module.getStudsPerPixel(p1, Degrees: number, p2, p3)
	-- upvalues: Module (copy)
	return 2 * (Module.getFitDistance(p1.radius, Degrees, p2) * p1.zoomScale) * math.tan(math.rad(Degrees) / 2) / p3
end

function Module.getCameraCFrame(p1, FieldOfViewDeg, AspectRatio): CFrame
	-- upvalues: Module (copy)
	local ScaledFitDistance = Module.getFitDistance(p1.radius, FieldOfViewDeg, AspectRatio) * p1.zoomScale
	
	return CFrame.new(p1.target) * CFrame.Angles(0, math.rad(p1.yawDeg) + math.pi, 0) * CFrame.Angles(math.rad(-p1.pitchDeg), 0, 0) * CFrame.new(p1.pan.X, p1.pan.Y, ScaledFitDistance)
end

function Module.lerpState(p1, p2, Alpha, p3)
	-- upvalues: Module (copy)
	local YawDegDelta = p2.yawDeg - p1.yawDeg
	
	if p3 then
		YawDegDelta = Module.wrapDeg(YawDegDelta)
	end
	local NewYawDeg = p1.yawDeg + YawDegDelta * Alpha
	
	return {
		target = p1.target:Lerp(p2.target, Alpha),
		radius = p1.radius + (p2.radius - p1.radius) * Alpha,
		yawDeg = if p3 then Module.wrapDeg(NewYawDeg) else NewYawDeg,
		pitchDeg = p1.pitchDeg + (p2.pitchDeg - p1.pitchDeg) * Alpha,
		zoomScale = p1.zoomScale + (p2.zoomScale - p1.zoomScale) * Alpha,
		pan = p1.pan:Lerp(p2.pan, Alpha)
	}
end

function Module.fitCameraToBounds(p1, p2, p3)
	-- upvalues: ConstantsModule (copy), Module (copy)
	local FieldOfViewDeg = p3 and p3.fieldOfViewDeg or ConstantsModule.DefaultFieldOfViewDeg
	local AspectRatio = p3 and p3.aspectRatio or 1
	local Data = {
		zoomScale = 1,
		target = p1.Position,
		radius = Module.getBoundsRadius(p2, p3 and p3.padding or ConstantsModule.DefaultPadding),
		yawDeg = p3 and p3.yawDeg or 0,
		pitchDeg = p3 and p3.pitchDeg or 0,
		pan = Vector2.zero
	}
	local FitDistance = Module.getFitDistance(Data.radius, FieldOfViewDeg, AspectRatio)
	
	return Module.getCameraCFrame(Data, FieldOfViewDeg, AspectRatio), FitDistance
end

return Module