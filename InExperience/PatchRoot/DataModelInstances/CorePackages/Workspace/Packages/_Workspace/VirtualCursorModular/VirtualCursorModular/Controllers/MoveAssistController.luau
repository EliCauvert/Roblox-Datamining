-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.6ms ]]

local SharedFlagsModule = require(script:FindFirstAncestor("VirtualCursorModular").Parent.SharedFlags)
local FFlagEnableVirtualCursorDebugging = SharedFlagsModule.FFlagEnableVirtualCursorDebugging
local FFlagVirtualCursorMoveAssistIntentRamp = SharedFlagsModule.FFlagVirtualCursorMoveAssistIntentRamp
local PropertiesModule = require(script.Parent.Parent.Properties)
local MoveAssistMinInputMagnitude = PropertiesModule.MoveAssistMinInputMagnitude
local ScaledCursorRadius = PropertiesModule.CursorRadius * 0.5

local function normalizeSafe(Offset) --[[ Line: 50 | Recovered 4 calls inlined by the compiler ]]
	local Magnitude: number = Offset.Magnitude
	
	return if Magnitude > 0.00001 then Offset / Magnitude else Vector2.zero
end

local function closestPointOnRect(Vector, Vector1, Vector3): Vector2
	return Vector2.new(math.clamp(Vector.X, Vector1.X, Vector1.X + Vector3.X), (math.clamp(Vector.Y, Vector1.Y, Vector1.Y + Vector3.Y)))
end

local function smoothStep(ClampedMoveAssistRadius: number): number --[[ Line: 67 | Recovered 1 call inlined by the compiler ]]
	return ClampedMoveAssistRadius * ClampedMoveAssistRadius * (3 - ClampedMoveAssistRadius * 2)
end

local function computeAimPoint(Frame: Frame, Vector, X, X1)
	local AbsoluteSize: number = Frame.AbsoluteSize
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsolutePositionDelta = AbsolutePosition - Vector2.new(X, X)
	local NewAbsoluteSize = AbsoluteSize + Vector2.new(X1, X1)
	local _Vector2 = Vector2.new(math.clamp(Vector.X, AbsolutePositionDelta.X, AbsolutePositionDelta.X + NewAbsoluteSize.X), (math.clamp(Vector.Y, AbsolutePositionDelta.Y, AbsolutePositionDelta.Y + NewAbsoluteSize.Y)))
	local NewAbsolutePosition = AbsolutePosition + AbsoluteSize / 2
	local ClampedX1 = math.clamp(1 - math.max(AbsoluteSize.X, AbsoluteSize.Y) / X1 / 0.5, 0, 1)
	
	return _Vector2:Lerp(NewAbsolutePosition, ClampedX1), (Vector2.new(math.clamp(Vector.X, AbsolutePosition.X, AbsolutePosition.X + AbsoluteSize.X), (math.clamp(Vector.Y, AbsolutePosition.Y, AbsolutePosition.Y + AbsoluteSize.Y))):Lerp(NewAbsolutePosition, ClampedX1))
end

local function scoreCandidate(Frame: Frame, CursorPosition, Vector, CursorRadius, A)
	-- upvalues: computeAimPoint (copy), PropertiesModule (copy), normalizeSafe (copy), smoothStep (copy)
	local AbsoluteSize = Frame.AbsoluteSize
	local XRatio = (AbsoluteSize.X * math.abs(Vector.Y) + AbsoluteSize.Y * math.abs(Vector.X)) / A
	
	if XRatio >= 1 then
		return nil
	end
	local ClampedXRatio = math.clamp(1 - XRatio ^ 2, 0, 1)
	local AimPoint, AimPoint2 = computeAimPoint(Frame, CursorPosition, CursorRadius, A)
	local AimPointDelta = AimPoint - CursorPosition
	local Magnitude = AimPointDelta.Magnitude
	local NormalizeSafeResult = normalizeSafe(AimPointDelta)
	local DotProduct: number = Vector:Dot(NormalizeSafeResult)
	local IsDotProductAbove: boolean = Magnitude < PropertiesModule.MoveAssistRadius and DotProduct > 0.25
	local Influence = 0
	
	if IsDotProductAbove then
		local ClampedMagnitude = math.clamp(1 - Magnitude / PropertiesModule.MoveAssistRadius, 0, 1)
		Influence = smoothStep(ClampedMagnitude) * DotProduct * ClampedXRatio
	end
	return {
		scored = IsDotProductAbove,
		influence = Influence,
		dirToButton = NormalizeSafeResult,
		distance = Magnitude,
		dot = DotProduct,
		aimPoint = AimPoint2
	}
end

local function computeAssistStrength(BestInfluence: number, A: number, Dot: number, Distance, IsAssistTargetMatch, ClampedStrengthMultiplier, ClampedValue)
	-- upvalues: ScaledCursorRadius (copy)
	local BestInfluenceRatio = if BestInfluence > 0 then (BestInfluence - A) / BestInfluence else 0
	local B: number = if IsAssistTargetMatch then 0.08 else 0.15
	local ClampedBestInfluenceRatio = math.clamp((BestInfluenceRatio - B) / (0.4 - B), 0, 1)
	local ClampedDot = math.clamp((Dot - 0.25) / 0.75, 0, 1)
	local ClampedDistance = math.clamp(Distance / ScaledCursorRadius, 0, 1)
	
	return {
		assistStrength = math.clamp(ClampedStrengthMultiplier * ClampedValue * ClampedBestInfluenceRatio * ClampedDot * ClampedDistance, 0, 1),
		confidence = BestInfluenceRatio,
		confidenceStrength = ClampedBestInfluenceRatio,
		inputFollowStrength = ClampedDot,
		arrivalFactor = ClampedDistance
	}
end

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), FFlagEnableVirtualCursorDebugging (copy)
	local Meta = setmetatable({ _assistTarget = nil, _debugSnapshot = nil }, Module)
	
	if FFlagEnableVirtualCursorDebugging then
		print("[VirtualCursor] MoveAssistController created")
	end
	return Meta
end

function Module:applyMoveAssist(Offset, _debugSnapshot)
	-- upvalues: FFlagEnableVirtualCursorDebugging (copy), PropertiesModule (copy), FFlagVirtualCursorMoveAssistIntentRamp (copy), MoveAssistMinInputMagnitude (copy), scoreCandidate (copy), computeAssistStrength (copy), normalizeSafe (copy)
	local CursorPosition = _debugSnapshot.cursorPosition
	local Candidates = _debugSnapshot.candidates
	local ClampedStrengthMultiplier = math.clamp(_debugSnapshot.strengthMultiplier, 0, 1)
	local List = nil
	
	if FFlagEnableVirtualCursorDebugging then
		local Candidates1 = {}
		List = Candidates1
		local NormalizeSafeResult = normalizeSafe(Offset)
		self._debugSnapshot = {
			active = false,
			committed = nil,
			intentFactor = 0,
			confidence = 0,
			confidenceStrength = 0,
			inputFollowStrength = 0,
			arrivalFactor = 0,
			assistStrength = 0,
			bestInfluence = 0,
			cursorPosition = CursorPosition,
			radius = PropertiesModule.MoveAssistRadius,
			inputDir = NormalizeSafeResult,
			finalDir = normalizeSafe(Offset),
			inputMagnitude = Offset.Magnitude,
			candidates = Candidates1,
			masterGain = ClampedStrengthMultiplier
		}
	end
	if ClampedStrengthMultiplier <= 0 or not Candidates or #Candidates == 0 then
		self._assistTarget = nil
		
		return Offset
	end
	local Magnitude: number = Offset.Magnitude
	
	if Magnitude < 0.00001 then
		self._assistTarget = nil
		
		return Vector2.zero
	end
	local ClampedMagnitude = nil
	if FFlagVirtualCursorMoveAssistIntentRamp then
		ClampedMagnitude = math.clamp((Magnitude - MoveAssistMinInputMagnitude) / (0.7 - MoveAssistMinInputMagnitude), 0, 1)
		
		if ClampedMagnitude <= 0 then
			self._assistTarget = nil
			
			return Offset
		end
	else
		if Magnitude < MoveAssistMinInputMagnitude then
			self._assistTarget = nil
			
			return Offset
		end
		ClampedMagnitude = 1
	end
	local CursorRadius: number = PropertiesModule.CursorRadius
	local ScaledCursorRadius = CursorRadius * 2
	local OffsetRatio = Offset / Magnitude
	local BestInfluence = 0
	local BestBestInfluence = 0
	local ZeroVector = Vector2.zero
	local Distance = 0
	local Dot = 0
	local Committed = nil
	local BestMatch = nil
	
	for _, Candidate in Candidates do
		local v1 = nil
		
		if List then
			local Data = {
				influence = 0,
				aimPoint = nil,
				state = "skipped",
				position = Candidate.AbsolutePosition,
				size = Candidate.AbsoluteSize
			}
			v1 = Data
			table.insert(List, Data)
		end
		local ScoreCandidateResult = scoreCandidate(Candidate, CursorPosition, OffsetRatio, CursorRadius, ScaledCursorRadius)
		
		if ScoreCandidateResult then
			if v1 then
				v1.aimPoint = ScoreCandidateResult.aimPoint
				
				if ScoreCandidateResult.scored then
					v1.influence = ScoreCandidateResult.influence
					v1.state = "scored"
				end
			end
			if ScoreCandidateResult.scored then
				local Influence = ScoreCandidateResult.influence
				
				if self._assistTarget ~= nil and Candidate == self._assistTarget then
					Influence *= 1.25
				end
				if BestInfluence < Influence then
					BestBestInfluence = BestInfluence
					BestInfluence = Influence
					ZeroVector = ScoreCandidateResult.dirToButton
					Distance = ScoreCandidateResult.distance
					Dot = ScoreCandidateResult.dot
					Committed = Candidate
					BestMatch = v1
				elseif BestBestInfluence < Influence then
					BestBestInfluence = Influence
				end
			end
		end
	end
	if not Committed or BestInfluence < 0.05 then
		self._assistTarget = nil
		
		return Offset
	end
	local IsCommittedMatch: boolean = if self._assistTarget then Committed == self._assistTarget else false
	
	if Dot < (if IsCommittedMatch then 0.25 else 0.5) then
		self._assistTarget = nil
		
		return Offset
	end
	local AssistStrength = computeAssistStrength(BestInfluence, BestBestInfluence, Dot, Distance, IsCommittedMatch, ClampedStrengthMultiplier, ClampedMagnitude)
	
	if AssistStrength.assistStrength <= 0 then
		self._assistTarget = nil
		
		return Offset
	end
	self._assistTarget = Committed
	local Interpolated = OffsetRatio:Lerp(ZeroVector, AssistStrength.assistStrength)
	local NormalizeSafeResult = normalizeSafe(Interpolated)
	
	if NormalizeSafeResult == Vector2.zero then
		return Offset
	end
	local ScaledNormalizeSafeResult = NormalizeSafeResult * Magnitude
	
	if FFlagEnableVirtualCursorDebugging then
		if (ScaledNormalizeSafeResult - Offset).Magnitude > 0 then
			print("Move input adjusted from", Offset, "to", ScaledNormalizeSafeResult)
		end
		local DebugSnapshot = self._debugSnapshot
		
		if DebugSnapshot then
			DebugSnapshot.active = true
			DebugSnapshot.finalDir = NormalizeSafeResult
			DebugSnapshot.intentFactor = ClampedMagnitude
			DebugSnapshot.confidence = AssistStrength.confidence
			DebugSnapshot.confidenceStrength = AssistStrength.confidenceStrength
			DebugSnapshot.inputFollowStrength = AssistStrength.inputFollowStrength
			DebugSnapshot.arrivalFactor = AssistStrength.arrivalFactor
			DebugSnapshot.assistStrength = AssistStrength.assistStrength
			DebugSnapshot.bestInfluence = BestInfluence
			DebugSnapshot.committed = Committed
		end
		if BestMatch then
			BestMatch.state = "committed"
		end
	end
	return ScaledNormalizeSafeResult
end

function Module:clearDebugSnapshot()
	self._debugSnapshot = nil
end

return Module