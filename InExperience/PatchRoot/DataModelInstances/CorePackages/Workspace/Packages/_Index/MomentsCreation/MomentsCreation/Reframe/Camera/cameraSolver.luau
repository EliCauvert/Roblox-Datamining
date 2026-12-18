local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local _ = require(MomentsCreation.Reframe.Camera.CameraTypes)
local CameraCollisionModule = require(MomentsCreation.Reframe.Camera.cameraCollision)
local _ = require(MomentsCreation.Reframe.Camera.cameraSpec)
local ReframeModesModule = require(MomentsCreation.Reframe.reframeModes)
local config = {
	follow = {
		fixed = { lagSec = 0.3, fov = 60 },
		stops = {
			{ distance = 6, height = 2.5 },
			{ distance = 10, height = 3 },
			{ distance = 18, height = 5.5 }
		}
	},
	above = {
		fixed = { elevationDeg = 60, lagSec = 0.3, fov = 60 },
		stops = { { radius = 8 }, { radius = 14 }, { radius = 26 } }
	},
	front = {
		fixed = { dropY = -1.4, lagSec = 0.3, fov = 60 },
		stops = { { radius = 6 }, { radius = 10 }, { radius = 18 } }
	},
	drone = {
		fixed = {
			startElevationDeg = 16,
			endElevationDeg = 58,
			pullBack = 1,
			lagSec = 0.3,
			fov = 60
		},
		stops = { { radius = 6 }, { radius = 9 }, { radius = 16 } }
	},
	action = {
		fixed = { lagSec = 0.3, fov = 60 },
		stops = { { scale = 0.6 }, { scale = 1 }, { scale = 1.8 } }
	},
	orbit = {
		fixed = {
			degreesPerSecond = 30,
			startAngleDeg = 0,
			fov = 60,
			easeInSec = 0.5
		},
		stops = {
			{ radius = 7, height = 3 },
			{ radius = 12, height = 4 },
			{ radius = 20, height = 7 }
		}
	}
}

local function _(State)
	-- upvalues: CameraCollisionModule (copy)
	State.follow = { heading = nil, velocity = 0, t = nil }
	State.collision = CameraCollisionModule.newState()
	State.size = nil
	State.sizeT = nil
end

local CameraSolverModule = {
	FPS = 30,
	FOCUS_HEIGHT = 1.5,
	FEET_BELOW_ROOT = 3,
	GROUND_CLEARANCE = 0.8,
	MAX_ELEVATION_DEG = 85,
	ROOF_CLEARANCE = 1,
	REFERENCE_SIZE = 5.5,
	MAX_SIZE_SCALE = 4,
	MIN_SUBJECT_DISTANCE = 4,
	SIZE_SMOOTH_SEC = 0.5,
	HEADING_SMOOTH_SEC = 0.35,
	ACTION_SHOTS = {
		{
			name = "wide",
			azimuthDeg = 0,
			radius = 16,
			startElevationDeg = 6,
			endElevationDeg = 6,
			pullBack = 0
		},
		{
			name = "closeup",
			azimuthDeg = -45,
			radius = 5,
			startElevationDeg = 8,
			endElevationDeg = 8,
			pullBack = 0
		},
		{
			name = "side",
			azimuthDeg = -90,
			radius = 9,
			startElevationDeg = 5,
			endElevationDeg = 5,
			pullBack = 0
		},
		{
			name = "drone",
			azimuthDeg = 0,
			radius = 8,
			startElevationDeg = -5,
			endElevationDeg = 55,
			pullBack = 0.35
		}
	},
	ACTION_SHOT_PLANS = {
		{ minMs = 4000, shots = { 1, 2, 3, 4 } },
		{ minMs = 3000, shots = { 1, 2, 4 } },
		{ minMs = 0, shots = { 1, 4 } }
	},
	ORBIT_HEADING_WINDOW_SEC = 1,
	ORBIT_STILL_SPEED = 1,
	newState = function()
		-- upvalues: CameraCollisionModule (copy)
		return {
			follow = { heading = nil, velocity = 0, t = nil },
			collision = CameraCollisionModule.newState()
		}
	end,
	paramsFor = function(Mode, Value: number)
		-- upvalues: config (copy)
		local Entry = config[Mode]
		
		if Entry == nil then
			return nil
		end
		local ClampedValue = math.clamp(Value, 0, 1)
		local Stop = nil
		local ClampedValueRatio = nil
		local Stop1 = nil
		
		if ClampedValue <= 0.5 then
			Stop = Entry.stops[1]
			Stop1 = Entry.stops[2]
			ClampedValueRatio = ClampedValue / 0.5
		else
			Stop = Entry.stops[2]
			Stop1 = Entry.stops[3]
			ClampedValueRatio = (ClampedValue - 0.5) / 0.5
		end
		local Copy = table.clone(Entry.fixed)
		
		for i, value in Stop do
			Copy[i] = value + (Stop1[i] - value) * ClampedValueRatio
		end
		return Copy
	end
}

function CameraSolverModule.actionSegments(p1)
	-- upvalues: CameraSolverModule (copy)
	local EndMsDelta = p1.endMs - p1.startMs
	local ACTIONSHOTPLANS = CameraSolverModule.ACTION_SHOT_PLANS
	local Shots = ACTIONSHOTPLANS[#ACTIONSHOTPLANS].shots
	
	for _, aCTIONSHOTPLAN in ACTIONSHOTPLANS do
		if aCTIONSHOTPLAN.minMs <= EndMsDelta then
			Shots = aCTIONSHOTPLAN.shots
			break
		end
	end
	local CountShots = #Shots
	local List = {}
	
	for Index, shot in Shots do
		table.insert(List, {
			index = Index,
			startMs = p1.startMs + math.floor(EndMsDelta * (Index - 1) / CountShots + 0.5),
			endMs = if Index == CountShots then p1.endMs else p1.startMs + math.floor(EndMsDelta * Index / CountShots + 0.5),
			shot = CameraSolverModule.ACTION_SHOTS[shot]
		})
	end
	return List
end

function CameraSolverModule.actionSegmentAt(p2, SizeT: number)
	-- upvalues: CameraSolverModule (copy)
	local ActionSegmentsResult = CameraSolverModule.actionSegments(p2)
	local ScaledSizeT = SizeT * 1000
	
	for i = #ActionSegmentsResult, 1, -1 do
		if ActionSegmentsResult[i].startMs <= ScaledSizeT + 0.001 then
			return ActionSegmentsResult[i]
		end
	end
	return ActionSegmentsResult[1]
end

local _ = function(CF)
	local LookVector = CF.LookVector
	local _Vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
	
	return if _Vector3.Magnitude < 0.001 then vector.create(0, 0, -1) else _Vector3.Unit
end

local _ = function(p3: number): number
	return (p3 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

local function smoothHeading(Follow, Angle, SizeT)
	-- upvalues: CameraSolverModule (copy)
	local T = Follow.t
	local Heading = Follow.heading
	Follow.t = SizeT
	
	if Heading == nil or T == nil or SizeT <= T or SizeT - T > 0.25 then
		Follow.heading = Angle
		Follow.velocity = 0
		
		return Angle
	else
		local SizeTDelta = SizeT - T
		local v1 = 2 / CameraSolverModule.HEADING_SMOOTH_SEC
		local ScaledSizeTDelta = v1 * SizeTDelta
		local v2 = 1 / (1 + ScaledSizeTDelta + 0.48 * ScaledSizeTDelta * ScaledSizeTDelta + 0.235 * ScaledSizeTDelta * ScaledSizeTDelta * ScaledSizeTDelta)
		local HeadingDelta = (Heading - Angle + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
		local ScaledVelocity = (Follow.velocity + v1 * HeadingDelta) * SizeTDelta
		Follow.velocity = (Follow.velocity - v1 * ScaledVelocity) * v2
		local AngleDelta = (Angle + (HeadingDelta + ScaledVelocity) * v2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
		Follow.heading = AngleDelta
		
		return AngleDelta
	end
end

local _ = function(p3, p4: number): number
	local Largest = math.max(0, p4)
	local EaseInSec: number = p3.easeInSec
	
	return (math.rad(p3.startAngleDeg + (if EaseInSec > 0 and Largest < EaseInSec then p3.degreesPerSecond * Largest * Largest / (2 * EaseInSec) else p3.degreesPerSecond * (Largest - EaseInSec / 2))))
end

local function windowHeading(Callback, Largest): number
	-- upvalues: CameraSolverModule (copy)
	local Y = 0
	local X = 0
	
	for i = 0, math.floor(CameraSolverModule.ORBIT_HEADING_WINDOW_SEC / 0.1 + 0.5) do
		local CallbackResult = Callback(Largest - i * 0.1)
		
		if CallbackResult then
			local LookVector = CallbackResult.LookVector
			local _Vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
			local Direction = if _Vector3.Magnitude < 0.001 then vector.create(0, 0, -1) else _Vector3.Unit
			Y += Direction.X
			X += Direction.Z
		end
	end
	if Y * Y + X * X >= 0.000001 then
		return (math.atan2(Y, X))
	end
	local CallbackResult = Callback(Largest)
	local Direction = nil
	
	if CallbackResult then
		local LookVector = CallbackResult.LookVector
		local _Vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
		Direction = if _Vector3.Magnitude < 0.001 then vector.create(0, 0, -1) else _Vector3.Unit
	else
		Direction = vector.create(0, 0, -1)
	end
	return (math.atan2(Direction.X, Direction.Z))
end

local _ = function(Callback, p3: number): number
	local CallbackResult = Callback(p3 - 0.5)
	local CallbackResult1 = Callback(p3)
	
	if CallbackResult == nil or CallbackResult1 == nil then
		return 0
	else
		local PositionDelta = CallbackResult1.Position - CallbackResult.Position
		
		return math.sqrt(PositionDelta.X * PositionDelta.X + PositionDelta.Z * PositionDelta.Z) / 0.5
	end
end

function CameraSolverModule.orbitHeading(Callback, SizeT: number, StartMsRatio: number)
	-- upvalues: CameraSolverModule (copy), windowHeading (copy)
	local Count: number = SizeT
	local SquareRootRatio = nil
	while true do
		local CallbackResult = Callback(Count - 0.5)
		local CallbackResult1 = Callback(Count)
		if CallbackResult == nil or CallbackResult1 == nil then
			SquareRootRatio = 0
		else
			local PositionDelta = CallbackResult1.Position - CallbackResult.Position
			SquareRootRatio = math.sqrt(PositionDelta.X * PositionDelta.X + PositionDelta.Z * PositionDelta.Z) / 0.5
		end
		if SquareRootRatio >= CameraSolverModule.ORBIT_STILL_SPEED or StartMsRatio >= Count then break end
		Count -= 0.25
	end
	return (windowHeading(Callback, (math.max(Count, (math.min(SizeT, StartMsRatio))))))
end

local _ = function(Angle: number, Angle1: number, p3): Vector3
	return (Vector3.new(math.sin(Angle) * math.cos(Angle1) * p3, math.sin(Angle1) * p3, math.cos(Angle) * math.cos(Angle1) * p3))
end

local _ = function(p3, p4, p5, Callback, p6)
	-- upvalues: smoothHeading (copy)
	local CallbackResult = Callback(p4 - p3.lagSec) or p5
	local LookVector = CallbackResult.LookVector
	local _Vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
	local Direction = if _Vector3.Magnitude < 0.001 then vector.create(0, 0, -1) else _Vector3.Unit
	
	return CallbackResult, (smoothHeading(p6.follow, math.atan2(Direction.X, Direction.Z), p4))
end

local function subjectSize(p3, p4, SizeT)
	-- upvalues: CameraSolverModule (copy)
	local SubjectSize = if p3 == nil then nil else p3.subjectSize
	local SubjectSizeResult = if SubjectSize == nil then nil else SubjectSize()
	local REFERENCESIZE = if SubjectSizeResult == nil or SubjectSizeResult ~= SubjectSizeResult or SubjectSizeResult <= 0 then CameraSolverModule.REFERENCE_SIZE else SubjectSizeResult
	local SizeT1 = p4.sizeT
	local Size = p4.size
	p4.sizeT = SizeT
	local SizeTDelta = if SizeT1 == nil then nil else SizeT - SizeT1
	
	if Size == nil or SizeTDelta == nil or SizeTDelta < 0 or SizeTDelta > 0.5 then
		p4.size = REFERENCESIZE
		
		return REFERENCESIZE
	else
		local NewREFERENCESIZE = REFERENCESIZE + (Size - REFERENCESIZE) * math.exp(-SizeTDelta / CameraSolverModule.SIZE_SMOOTH_SEC)
		p4.size = NewREFERENCESIZE
		
		return NewREFERENCESIZE
	end
end

local function solveRig(Shot, p3, Tbl, SizeT, p4, Target, Callback, World, State)
	-- upvalues: subjectSize (copy), CameraSolverModule (copy), smoothHeading (copy), CameraCollisionModule (copy)
	local Mode = Shot.mode
	local SubjectSizeResult: number = subjectSize(World, State, SizeT)
	local ClampedValue = math.clamp(SubjectSizeResult / CameraSolverModule.REFERENCE_SIZE, 1, CameraSolverModule.MAX_SIZE_SCALE)
	local Copy = table.clone(Tbl)
	
	for _, value in { "distance", "height", "radius", "scale" } do
		if Copy[value] ~= nil then
			Copy[value] *= ClampedValue
		end
	end
	local Largest = math.max(CameraSolverModule.MIN_SUBJECT_DISTANCE, SubjectSizeResult * 0.5)
	local StartMsRatio = p3.startMs / 1000
	local Angle1 = nil
	local NewPosition = nil
	
	if Mode == "follow" then
		local CallbackResult = Callback(SizeT - Copy.lagSec) or p4
		local LookVector = CallbackResult.LookVector
		local _Vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
		local Direction = if _Vector3.Magnitude < 0.001 then vector.create(0, 0, -1) else _Vector3.Unit
		local SmoothHeadingResult: number = smoothHeading(State.follow, math.atan2(Direction.X, Direction.Z), SizeT)
		Angle1 = SmoothHeadingResult + 3.141592653589793
		NewPosition = CallbackResult.Position - Target + Vector3.new(-math.sin(SmoothHeadingResult) * Copy.distance, Copy.height, -math.cos(SmoothHeadingResult) * Copy.distance)
	elseif Mode == "orbit" then
		if Shot.reverse then
			Copy.degreesPerSecond = -Copy.degreesPerSecond
		end
		local Largest1 = math.max(0, SizeT - StartMsRatio)
		local EaseInSec: number = Copy.easeInSec
		Angle1 = CameraSolverModule.orbitHeading(Callback, SizeT, StartMsRatio) + 3.141592653589793 + math.rad(Copy.startAngleDeg + (if EaseInSec > 0 and Largest1 < EaseInSec then Copy.degreesPerSecond * Largest1 * Largest1 / (2 * EaseInSec) else Copy.degreesPerSecond * (Largest1 - EaseInSec / 2)))
		NewPosition = Vector3.new(math.sin(Angle1) * Copy.radius, Copy.height - CameraSolverModule.FOCUS_HEIGHT, math.cos(Angle1) * Copy.radius)
	elseif Mode == "above" then
		local LookVector = (Callback(SizeT - Copy.lagSec) or p4).LookVector
		local _Vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
		local Direction = if _Vector3.Magnitude < 0.001 then vector.create(0, 0, -1) else _Vector3.Unit
		Angle1 = smoothHeading(State.follow, math.atan2(Direction.X, Direction.Z), SizeT) + 3.141592653589793
		local Radians = math.rad(Copy.elevationDeg)
		local RoofClearanceResultDelta = CameraCollisionModule.roofClearance(World, State.collision, Target, SizeT) - CameraSolverModule.ROOF_CLEARANCE
		
		if RoofClearanceResultDelta < Copy.radius * math.sin(Radians) then
			Radians = math.max(math.asin((math.clamp(RoofClearanceResultDelta / Copy.radius, 0, 1))), 0.17453292519943295)
		end
		local Radius = Copy.radius
		NewPosition = Vector3.new(math.sin(Angle1) * math.cos(Radians) * Radius, math.sin(Radians) * Radius, math.cos(Angle1) * math.cos(Radians) * Radius)
	elseif Mode == "front" then
		local LookVector = (Callback(SizeT - Copy.lagSec) or p4).LookVector
		local _Vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
		local Direction = if _Vector3.Magnitude < 0.001 then vector.create(0, 0, -1) else _Vector3.Unit
		local SmoothHeadingResult: number = smoothHeading(State.follow, math.atan2(Direction.X, Direction.Z), SizeT)
		Angle1 = SmoothHeadingResult
		NewPosition = Vector3.new(math.sin(SmoothHeadingResult) * Copy.radius, Copy.dropY, math.cos(SmoothHeadingResult) * Copy.radius)
	elseif Mode == "action" then
		local ActionSegmentAtResult = CameraSolverModule.actionSegmentAt(p3, SizeT)
		local Shot1 = ActionSegmentAtResult.shot
		local LookVector = (Callback(SizeT - Copy.lagSec) or p4).LookVector
		local _Vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
		local Direction = if _Vector3.Magnitude < 0.001 then vector.create(0, 0, -1) else _Vector3.Unit
		Angle1 = smoothHeading(State.follow, math.atan2(Direction.X, Direction.Z), SizeT) + math.rad(Shot1.azimuthDeg)
		local ClampedValue1 = math.clamp((SizeT - ActionSegmentAtResult.startMs / 1000) / math.max((ActionSegmentAtResult.endMs - ActionSegmentAtResult.startMs) / 1000, 0.001), 0, 1)
		local ScaledClampedValue = ClampedValue1 * ClampedValue1 * (3 - ClampedValue1 * 2)
		local ScaledRadius = Shot1.radius * Copy.scale * (1 + Shot1.pullBack * ScaledClampedValue)
		local Radians = math.rad(Shot1.startElevationDeg + (Shot1.endElevationDeg - Shot1.startElevationDeg) * ScaledClampedValue)
		NewPosition = Vector3.new(math.sin(Angle1) * math.cos(Radians) * ScaledRadius, math.sin(Radians) * ScaledRadius, math.cos(Angle1) * math.cos(Radians) * ScaledRadius)
	else
		local LookVector = (Callback(SizeT - Copy.lagSec) or p4).LookVector
		local _Vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
		local Direction = if _Vector3.Magnitude < 0.001 then vector.create(0, 0, -1) else _Vector3.Unit
		Angle1 = smoothHeading(State.follow, math.atan2(Direction.X, Direction.Z), SizeT) + 3.141592653589793
		local ClampedValue2 = math.clamp((SizeT - StartMsRatio) / math.max((p3.endMs - p3.startMs) / 1000, 0.001), 0, 1)
		
		if Shot.reverse then
			ClampedValue2 = 1 - ClampedValue2
		end
		local ScaledClampedValue = ClampedValue2 * ClampedValue2 * (3 - ClampedValue2 * 2)
		local ScaledRadius = Copy.radius * (1 + Copy.pullBack * ScaledClampedValue)
		local Radians = math.rad(Copy.startElevationDeg + (Copy.endElevationDeg - Copy.startElevationDeg) * ScaledClampedValue)
		NewPosition = Vector3.new(math.sin(Angle1) * math.cos(Radians) * ScaledRadius, math.sin(Radians) * ScaledRadius, math.cos(Angle1) * math.cos(Radians) * ScaledRadius)
	end
	local IsAction = Mode == "action"
	local Radians: number = if IsAction then 0 else math.rad(Shot.yawOffset)
	local Radians1: number = if IsAction then 0 else math.rad(Shot.pitchOffset)
	local Largest1 = math.max(NewPosition.Magnitude, 0.001)
	local SquareRoot = math.sqrt(NewPosition.X * NewPosition.X + NewPosition.Z * NewPosition.Z)
	local Angle2 = if SquareRoot > 0.001 then math.atan2(NewPosition.X, NewPosition.Z) else Angle1
	local ClampedValue3 = math.clamp(math.atan2(NewPosition.Y, SquareRoot) + Radians1, math.asin((math.clamp((p4.Position.Y - CameraSolverModule.FEET_BELOW_ROOT + CameraSolverModule.GROUND_CLEARANCE - Target.Y) / Largest1, -1, 1))), (math.rad(CameraSolverModule.MAX_ELEVATION_DEG)))
	local Angle = Angle2 + Radians
	
	return {
		cframe = CFrame.lookAt(CameraCollisionModule.apply(World, State.collision, Target, Target + Vector3.new(math.sin(Angle) * math.cos(ClampedValue3) * Largest1, math.sin(ClampedValue3) * Largest1, math.cos(Angle) * math.cos(ClampedValue3) * Largest1), SizeT, Largest), Target),
		fov = Copy.fov
	}
end

function CameraSolverModule.solveFrame(p5, p6, p7, p8, State)
	-- upvalues: CameraSolverModule (copy), ReframeModesModule (copy), CameraCollisionModule (copy), solveRig (copy)
	local Shot = p5.shots[1]
	
	if Shot == nil then
		return nil, "UnknownMode"
	end
	local State1 = State or CameraSolverModule.newState()
	
	if Shot.mode == "original" then
		local RecordedCameraResult = if p8.recordedCamera == nil then nil else p8.recordedCamera(p7)
		
		if RecordedCameraResult == nil then
			return nil, "NoRecordedCamera"
		else
			return {
				cframe = RecordedCameraResult.cframe,
				fov = RecordedCameraResult.fov
			}, nil
		end
	else
		local ParamsForResult = CameraSolverModule.paramsFor(Shot.mode, if Shot.mode == "action" then ReframeModesModule.DEFAULT_DISTANCE else Shot.distance)
		
		if ParamsForResult == nil then
			return nil, "UnknownMode"
		end
		if Shot.mode == "action" then
			local Index = CameraSolverModule.actionSegmentAt(p6, p7).index
			
			if State1.actionSegment ~= Index then
				State1.follow = { heading = nil, velocity = 0, t = nil }
				State1.collision = CameraCollisionModule.newState()
				State1.size = nil
				State1.sizeT = nil
				State1.actionSegment = Index
			end
		end
		local v1 = nil
		local v2 = nil
		local SubjectIndex = nil
		local v3 = nil
		
		for i, subject in p8.subjects do
			v3 = subject(p7)
			
			if v3 ~= nil then
				v1 = subject
				v2 = v3
				SubjectIndex = i
				break
			end
		end
		if v1 == nil or v2 == nil then
			return nil, "NoSubject"
		end
		if State1.subjectIndex ~= nil and State1.subjectIndex ~= SubjectIndex then
			State1.follow = { heading = nil, velocity = 0, t = nil }
			State1.collision = CameraCollisionModule.newState()
			State1.size = nil
			State1.sizeT = nil
		end
		State1.subjectIndex = SubjectIndex
		
		return solveRig(Shot, p6, ParamsForResult, p7, v2, v2.Position + Vector3.new(0, CameraSolverModule.FOCUS_HEIGHT, 0), v1, p8.world, State1), nil
	end
end

function CameraSolverModule.solveTrack(p9, p10, p11, p12)
	-- upvalues: CameraSolverModule (copy)
	local P38 = p12 or {}
	local Fps = P38.fps or CameraSolverModule.FPS
	local Ceiled = math.ceil((p10.endMs - p10.startMs) * Fps / 1000)
	
	if Ceiled < 1 then
		return nil, "EmptyRange"
	end
	local EarliestMsRatio = if P38.earliestMs == nil then -1e999 else P38.earliestMs / 1000
	local Floored = math.floor((P38.prerollSeconds or 0) * Fps)
	local State = CameraSolverModule.newState()
	local Buffer = table.create(Ceiled)
	local v4: number? = nil
	local v5 = nil
	local v6 = "NoSubject"
	local HeldFrames = 0
	local StartMsRatio = p10.startMs / 1000
	
	for i = -Floored, Ceiled - 1 do
		local NewStartMsRatio = StartMsRatio + i / Fps
		
		if EarliestMsRatio <= NewStartMsRatio then
			local SolveFrameResult, SolveFrameResult2 = CameraSolverModule.solveFrame(p9, p10, NewStartMsRatio, p11, State)
			
			if i >= 0 then
				if SolveFrameResult == nil then
					if SolveFrameResult2 ~= nil then
						v6 = SolveFrameResult2
					end
					HeldFrames += 1
					
					if v5 ~= nil then
						Buffer[i + 1] = v5
					end
				else
					if v4 == nil then
						v4 = i + 1
						
						for i1 = 1, i do
							Buffer[i1] = SolveFrameResult
						end
					end
					v5 = SolveFrameResult
					Buffer[i + 1] = SolveFrameResult
				end
			end
		end
	end
	if v4 == nil then
		return nil, v6
	else
		return {
			frames = Buffer,
			fps = Fps,
			startMs = p10.startMs,
			frameCount = Ceiled,
			heldFrames = HeldFrames
		}, nil
	end
end

return CameraSolverModule