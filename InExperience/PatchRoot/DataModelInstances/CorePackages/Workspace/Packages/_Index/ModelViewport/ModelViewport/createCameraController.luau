-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.6ms ]]

local TweenService = game:GetService("TweenService")
local CameraMathModule = require(script.Parent.CameraMath)
local ConstantsModule = require(script.Parent.Constants)
local RotationModeModule = require(script.Parent.Enums.RotationMode)
local _ = require(script.Parent.Types)

local function isSameState(From, From1): boolean
	return From.target == From1.target and (From.radius == From1.radius and (From.yawDeg == From1.yawDeg and (From.pitchDeg == From1.pitchDeg and From.zoomScale == From1.zoomScale))) and From.pan == From1.pan
end

return function(p1)
	-- upvalues: ConstantsModule (copy), RotationModeModule (copy), CameraMathModule (copy), TweenService (copy)
	local Framing = p1.framing
	local Interaction = p1.interaction
	local OnChangedFunction = p1.onChanged
	local Model = nil
	local v1 = nil
	local To = nil
	local Data = nil
	
	local function withYaw(From, YawDeg)
		return {
			target = From.target,
			radius = From.radius,
			yawDeg = YawDeg,
			pitchDeg = From.pitchDeg,
			zoomScale = From.zoomScale,
			pan = From.pan
		}
	end
	
	local function getRotationMode() --[[ Line: 95 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Interaction (ref), RotationModeModule (upval)
		return Interaction.rotation or RotationModeModule.Yaw
	end
	
	local function clampZoomScale(Value: number): number --[[ Line: 99 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Interaction (ref)
		local Zoom = Interaction.zoom
		
		return if Zoom then math.clamp(Value, Zoom.minScale, Zoom.maxScale) else 1
	end
	
	local function clampPan(p2, p3)
		-- upvalues: Interaction (ref), CameraMathModule (upval)
		local Pan = Interaction.pan
		
		if Pan then
			return CameraMathModule.clampPan(p2, p3, Pan.maxOffsetScale)
		else
			return Vector2.zero
		end
	end
	
	local function clampState(From)
		-- upvalues: CameraMathModule (upval), Interaction (ref), clampZoomScale (copy)
		local ZoomScale: number = From.zoomScale
		local ClampZoomScaleResult: number = clampZoomScale(ZoomScale)
		local Pan = From.pan
		local Radius = From.radius
		local Pan1 = Interaction.pan
		
		return {
			target = From.target,
			radius = From.radius,
			yawDeg = CameraMathModule.clampYawDeg(From.yawDeg, Interaction.yawLimitsDeg),
			pitchDeg = CameraMathModule.clampPitchDeg(From.pitchDeg, Interaction.pitchLimitsDeg),
			zoomScale = ClampZoomScaleResult,
			pan = if Pan1 then CameraMathModule.clampPan(Pan, Radius, Pan1.maxOffsetScale) else Vector2.zero
		}
	end
	
	local function resolveBounds()
		-- upvalues: v1 (ref), Framing (ref), ConstantsModule (upval), CameraMathModule (upval), Model (ref)
		local v2 = v1 or { kind = "model" }
		local Padding = Framing.padding or ConstantsModule.DefaultPadding
		
		if v2.kind == "parts" then
			return CameraMathModule.getPartsBounds(v2.parts), v2.padding or Padding
		elseif v2.kind == "box" then
			return { cframe = v2.cframe, size = v2.size }, v2.padding or Padding
		elseif Model then
			local BoundingCFrame, BoundingSize = Model:GetBoundingBox()
			
			return { cframe = BoundingCFrame, size = BoundingSize }, Padding
		else
			return nil, Padding
		end
	end
	
	local function computeFocusedState(Enabled)
		-- upvalues: resolveBounds (copy), v1 (ref), To (ref), Framing (ref), clampState (copy), CameraMathModule (upval)
		local ResolveBoundsResult, ResolveBoundsResult2 = resolveBounds()
		
		if ResolveBoundsResult then
			local v2 = v1 or { kind = "model" }
			local YawDeg = if Enabled and To then To.yawDeg else Framing.initialYawDeg or 0
			local PitchDeg = if Enabled and To then To.pitchDeg else Framing.initialPitchDeg or 0
			
			return (clampState({
				zoomScale = 1,
				target = ResolveBoundsResult.cframe.Position,
				radius = CameraMathModule.getBoundsRadius(ResolveBoundsResult.size, ResolveBoundsResult2),
				yawDeg = v2.yawDeg or YawDeg,
				pitchDeg = v2.pitchDeg or PitchDeg,
				pan = Vector2.zero
			}))
		else
			return nil
		end
	end
	
	local function startTransition(To1, p2)
		-- upvalues: To (ref), Data (ref), OnChangedFunction (copy), Interaction (ref), CameraMathModule (upval), ConstantsModule (upval)
		local From = To
		
		if To1 == nil or From == nil or p2 == nil or p2.duration <= 0 then
			Data = nil
			To = To1
			OnChangedFunction()
		else
			local NoYawLimitsDeg = Interaction.yawLimitsDeg == nil
			local WrapDegResult = if NoYawLimitsDeg then CameraMathModule.wrapDeg(To1.yawDeg - From.yawDeg) else To1.yawDeg - From.yawDeg
			Data = {
				elapsed = 0,
				startAlpha = 0,
				startEased = 0,
				from = {
					target = From.target,
					radius = From.radius,
					yawDeg = To1.yawDeg - WrapDegResult,
					pitchDeg = From.pitchDeg,
					zoomScale = From.zoomScale,
					pan = From.pan
				},
				to = To1,
				duration = p2.duration,
				easingStyle = p2.easingStyle or ConstantsModule.DefaultTransitionEasingStyle,
				easingDirection = p2.easingDirection or ConstantsModule.DefaultTransitionEasingDirection,
				wrapYaw = NoYawLimitsDeg
			}
			OnChangedFunction()
		end
	end
	
	local function cancelTransition()
		-- upvalues: Data (ref)
		Data = nil
	end
	
	local function getEased(p2, Alpha)
		-- upvalues: TweenService (upval)
		return TweenService:GetValue(Alpha, p2.easingStyle, p2.easingDirection)
	end
	
	local function getProgress(p2, ElapsedRatio) --[[ Line: 194 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: TweenService (upval)
		local A = 1 - p2.startEased
		
		if A >= 0.1 then
			return (TweenService:GetValue(ElapsedRatio, p2.easingStyle, p2.easingDirection) - p2.startEased) / A
		else
			local B = 1 - (ElapsedRatio - p2.startAlpha) / (1 - p2.startAlpha)
			
			return 1 - B * B
		end
	end
	
	local function getSteppedState(p2, ElapsedRatio)
		-- upvalues: CameraMathModule (upval), TweenService (upval), clampState (copy), getProgress (copy)
		local From = p2.from
		local To = p2.to
		local LerpStateFunction = CameraMathModule.lerpState
		local Progress: number = getProgress(p2, ElapsedRatio)
		local LerpStateResult = LerpStateFunction(From, To, Progress, false)
		
		return (clampState({
			target = LerpStateResult.target,
			radius = math.max(LerpStateResult.radius, (math.min(From.radius, To.radius))),
			yawDeg = if p2.wrapYaw then CameraMathModule.wrapDeg(LerpStateResult.yawDeg) else LerpStateResult.yawDeg,
			pitchDeg = LerpStateResult.pitchDeg,
			zoomScale = LerpStateResult.zoomScale,
			pan = LerpStateResult.pan
		}))
	end
	
	local function retarget(p2, From)
		-- upvalues: To (ref), Interaction (ref), getSteppedState (copy), TweenService (upval), CameraMathModule (upval), getProgress (copy)
		local From1 = To
		local ElapsedRatio = p2.elapsed / p2.duration
		local To1 = p2.to
		local NoYawLimitsDeg = Interaction.yawLimitsDeg == nil
		p2.to = From
		
		if not From1 or ElapsedRatio >= 1 then return end
		if NoYawLimitsDeg == p2.wrapYaw and (From.target == To1.target and (From.radius == To1.radius and (From.yawDeg == To1.yawDeg and (From.pitchDeg == To1.pitchDeg and (From.zoomScale == To1.zoomScale and From.pan == To1.pan))))) then
			local SteppedState = getSteppedState(p2, ElapsedRatio)
			
			if SteppedState.target == From1.target and (SteppedState.radius == From1.radius and (SteppedState.yawDeg == From1.yawDeg and (SteppedState.pitchDeg == From1.pitchDeg and (SteppedState.zoomScale == From1.zoomScale and SteppedState.pan == From1.pan)))) then return end
		end
		local YawDegDelta = From.yawDeg - From1.yawDeg
		
		if NoYawLimitsDeg then
			local From2 = p2.from
			local YawDeg = From2.yawDeg
			local YawDegDelta1 = To1.yawDeg - From2.yawDeg
			local Progress: number = getProgress(p2, ElapsedRatio)
			local YawDegDelta2 = To1.yawDeg - (YawDeg + YawDegDelta1 * Progress)
			YawDegDelta = YawDegDelta2 + CameraMathModule.wrapDeg(CameraMathModule.wrapDeg(YawDegDelta) - YawDegDelta2)
		end
		p2.from = {
			target = From1.target,
			radius = From1.radius,
			yawDeg = From.yawDeg - YawDegDelta,
			pitchDeg = From1.pitchDeg,
			zoomScale = From1.zoomScale,
			pan = From1.pan
		}
		p2.wrapYaw = NoYawLimitsDeg
		p2.startAlpha = ElapsedRatio
		p2.startEased = TweenService:GetValue(ElapsedRatio, p2.easingStyle, p2.easingDirection)
	end
	
	local function refit()
		-- upvalues: To (ref), resolveBounds (copy), Data (ref), retarget (copy), clampState (copy), CameraMathModule (upval), OnChangedFunction (copy), computeFocusedState (copy)
		local From = To
		local ResolveBoundsResult, ResolveBoundsResult2 = resolveBounds()
		local Data1 = Data
		
		if Data1 and ResolveBoundsResult then
			local To1 = Data1.to
			retarget(Data1, (clampState({
				target = ResolveBoundsResult.cframe.Position,
				radius = CameraMathModule.getBoundsRadius(ResolveBoundsResult.size, ResolveBoundsResult2),
				yawDeg = To1.yawDeg,
				pitchDeg = To1.pitchDeg,
				zoomScale = To1.zoomScale,
				pan = To1.pan
			})))
			OnChangedFunction()
		else
			Data = nil
			To = if ResolveBoundsResult then if From then clampState({
				target = ResolveBoundsResult.cframe.Position,
				radius = CameraMathModule.getBoundsRadius(ResolveBoundsResult.size, ResolveBoundsResult2),
				yawDeg = From.yawDeg,
				pitchDeg = From.pitchDeg,
				zoomScale = From.zoomScale,
				pan = From.pan
			}) else computeFocusedState(false) else nil
			OnChangedFunction()
		end
	end
	
	return {
		setOptions = function(Value, Value1)
			-- upvalues: ConstantsModule (upval), Framing (ref), Interaction (ref), resolveBounds (copy), clampState (copy), CameraMathModule (upval), Data (ref), retarget (copy), To (ref), OnChangedFunction (copy)
			local Enabled = (Value.padding or ConstantsModule.DefaultPadding) ~= (Framing.padding or ConstantsModule.DefaultPadding)
			Framing = Value
			Interaction = Value1
			local v2 = nil
			local DefaultPadding = ConstantsModule.DefaultPadding
			
			if Enabled then
				v2, DefaultPadding = resolveBounds()
			end
			local function withOptions(To)
				-- upvalues: clampState (upval), v2 (ref), CameraMathModule (upval), DefaultPadding (ref)
				return (clampState({
					target = To.target,
					radius = if v2 then CameraMathModule.getBoundsRadius(v2.size, DefaultPadding) else To.radius,
					yawDeg = To.yawDeg,
					pitchDeg = To.pitchDeg,
					zoomScale = To.zoomScale,
					pan = To.pan
				}))
			end
			
			local Data1 = Data
			
			if Data1 then
				retarget(Data1, (withOptions(Data1.to)))
			elseif To then
				To = withOptions(To)
			end
			OnChangedFunction()
		end,
		setModel = function(Value, p2)
			-- upvalues: Model (ref), refit (copy)
			Model = Value
			
			if p2 then
				refit()
			end
		end,
		focusOn = function(p2, p3)
			-- upvalues: v1 (ref), startTransition (copy), computeFocusedState (copy)
			v1 = p2
			startTransition(computeFocusedState(true), p3)
		end,
		refit = refit,
		reset = function(p2)
			-- upvalues: startTransition (copy), computeFocusedState (copy)
			startTransition(computeFocusedState(false), p2)
		end,
		rotate = function(p2, p3)
			-- upvalues: To (ref), Interaction (ref), RotationModeModule (upval), Data (ref), clampState (copy), OnChangedFunction (copy), getRotationMode (copy)
			local From = To
			local RotationMode = getRotationMode()
			
			if From and RotationMode ~= RotationModeModule.None then
				Data = nil
				To = clampState({
					target = From.target,
					radius = From.radius,
					yawDeg = From.yawDeg + p2,
					pitchDeg = if RotationMode == RotationModeModule.Gimbal then From.pitchDeg + p3 else From.pitchDeg,
					zoomScale = From.zoomScale,
					pan = From.pan
				})
				OnChangedFunction()
			end
		end,
		zoomBySteps = function(p2)
			-- upvalues: To (ref), Interaction (ref), Data (ref), clampState (copy), CameraMathModule (upval), OnChangedFunction (copy)
			local From = To
			
			if From and Interaction.zoom then
				Data = nil
				To = clampState({
					target = From.target,
					radius = From.radius,
					yawDeg = From.yawDeg,
					pitchDeg = From.pitchDeg,
					zoomScale = CameraMathModule.applyZoomSteps(From.zoomScale, p2),
					pan = From.pan
				})
				OnChangedFunction()
			end
		end,
		panByPixels = function(Vector, Vector1)
			-- upvalues: To (ref), Interaction (ref), Data (ref), CameraMathModule (upval), Framing (ref), ConstantsModule (upval), clampState (copy), OnChangedFunction (copy)
			local From = To
			
			if From and Interaction.pan and not (Vector1.X <= 0) and not (Vector1.Y <= 0) then
				Data = nil
				local StudsPerPixel = CameraMathModule.getStudsPerPixel(From, Framing.fieldOfViewDeg or ConstantsModule.DefaultFieldOfViewDeg, Vector1.X / Vector1.Y, Vector1.Y)
				To = clampState({
					target = From.target,
					radius = From.radius,
					yawDeg = From.yawDeg,
					pitchDeg = From.pitchDeg,
					zoomScale = From.zoomScale,
					pan = From.pan + Vector2.new(-Vector.X, Vector.Y) * StudsPerPixel
				})
				OnChangedFunction()
			end
		end,
		step = function(p2)
			-- upvalues: Data (ref), To (ref), getSteppedState (copy), OnChangedFunction (copy)
			local Data1 = Data
			
			if not Data1 then return end
			Data1.elapsed += p2
			local Smallest = math.min(Data1.elapsed / Data1.duration, 1)
			To = getSteppedState(Data1, Smallest)
			
			if Smallest >= 1 then
				To = Data1.to
				Data = nil
			end
			OnChangedFunction()
		end,
		isTransitioning = function(): boolean
			-- upvalues: Data (ref)
			return Data ~= nil
		end,
		getState = function()
			-- upvalues: To (ref)
			return To
		end,
		getFieldOfViewDeg = function()
			-- upvalues: Framing (ref), ConstantsModule (upval)
			return Framing.fieldOfViewDeg or ConstantsModule.DefaultFieldOfViewDeg
		end,
		getCameraCFrame = function(To1)
			-- upvalues: To (ref), CameraMathModule (upval), Framing (ref), ConstantsModule (upval)
			if To then
				return CameraMathModule.getCameraCFrame(To, Framing.fieldOfViewDeg or ConstantsModule.DefaultFieldOfViewDeg, To1)
			else
				return nil
			end
		end
	}
end