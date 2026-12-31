local _ = require(script:FindFirstAncestor("MomentsCreation").Reframe.Camera.CameraTypes)
local CameraCollisionModule = {
	MARGIN = 0.8,
	HARD_MARGIN = 0.3,
	GROUND_MARGIN = 1,
	GROUND_PROBE_UP = 0.5,
	GROUND_PROBE_LENGTH = 120,
	MAX_LIFT = 8,
	ATTACK_SEC = 0.08,
	RELEASE_SEC = 0.6,
	LIFT_RELEASE_SEC = 0.4,
	FLOOR_NORMAL_Y = 0.5,
	ROOF_PROBE = 60,
	ROOF_ATTACK_SEC = 0.15,
	ROOF_RELEASE_SEC = 0.8,
	RAISE_STEPS_DEG = { 15, 30, 45, 60 },
	SWING_STEPS_DEG = {
		30, 60, 90, 120, 150, 180
	},
	MAX_ELEVATION_DEG = 85,
	ALT_ATTACK_SEC = 0.15,
	ALT_RELEASE_SEC = 0.8,
	newState = function()
		return { t = nil, fraction = nil, lift = 0, roof = nil }
	end
}

local function _(p1, p2)
	local T = p1.t
	p1.t = p2
	
	return if T == nil or p2 < T or p2 - T > 0.5 then nil else p2 - T
end

local _ = function(p1, p2, p3, p4, p5)
	return p2 + (p1 - p2) * math.exp(-p3 / (if p2 < p1 then p4 else p5))
end

local _ = function(Angle: number, Angle1: number, p1): Vector3
	return (Vector3.new(math.sin(Angle) * math.cos(Angle1) * p1, math.sin(Angle1) * p1, math.cos(Angle) * math.cos(Angle1) * p1))
end

local function probe(p1, p2, Vector, p3: number)
	-- upvalues: CameraCollisionModule (copy)
	local Magnitude = Vector.Magnitude
	local Direction = Vector.Unit
	local CastResult, CastResult2 = p1.cast(p2, Direction * (Magnitude + CameraCollisionModule.MARGIN * 5))
	local v1 = nil
	
	if CastResult ~= nil and CastResult2 ~= nil and CameraCollisionModule.FLOOR_NORMAL_Y <= CastResult2.Y then
		local IsMagnitudeAbove = false
		
		if CastResult < Magnitude then
			local NewY = p2.Y + Direction.Y * CastResult
			v1 = NewY
			local NewVector = p2 + Vector
			local NewVectorDelta = NewVector + Vector3.new(0, math.clamp(NewY + CameraCollisionModule.GROUND_MARGIN - NewVector.Y, 0, CameraCollisionModule.MAX_LIFT), 0) - p2
			local CastResult1 = p1.cast(p2, NewVectorDelta)
			IsMagnitudeAbove = CastResult1 ~= nil and CastResult1 < NewVectorDelta.Magnitude - 0.001
		end
		if not IsMagnitudeAbove then
			CastResult = nil
		end
	end
	if CastResult == nil then
		return nil, nil, v1
	else
		local v2: number = if CastResult2 == nil then 1 else 1 / math.max(math.abs((CastResult2:Dot(Direction))), 0.2)
		local Largest = math.max(CastResult - CameraCollisionModule.HARD_MARGIN * v2, 0.2)
		
		return Largest, math.max(CastResult - CameraCollisionModule.MARGIN * v2, (math.min(p3, Largest))), v1
	end
end

local function alternative(p1, p2, p3, p4, p5, p6: number): Vector3
	-- upvalues: CameraCollisionModule (copy), probe (copy)
	local Vector = p5 - p4
	local Magnitude: number = Vector.Magnitude
	local SquareRoot = math.sqrt(Vector.X * Vector.X + Vector.Z * Vector.Z)
	local Angle5: number = if SquareRoot > 0.001 then math.atan2(Vector.X, Vector.Z) else 0
	local Angle6 = math.atan2(Vector.Y, SquareRoot)
	local Smallest = math.min(p6, Magnitude)
	local Radians = math.rad(CameraCollisionModule.MAX_ELEVATION_DEG)
	
	local function _(p7, p8): number
		-- upvalues: Angle5 (copy), Angle6 (copy), Radians (copy), Magnitude (copy), probe (upval), p1 (copy), p4 (copy), p6 (copy)
		local NewAngle = Angle5 + p7
		local Smallest = math.min(Angle6 + p8, Radians)
		local ProbeResult: number = probe(p1, p4, Vector3.new(math.sin(NewAngle) * math.cos(Smallest) * Magnitude, math.sin(Smallest) * Magnitude, math.cos(NewAngle) * math.cos(Smallest) * Magnitude), p6)
		
		return if ProbeResult == nil then Magnitude else math.min(ProbeResult, Magnitude)
	end
	
	local AltYaw = 0
	local AltPitch = 0
	local Angle1 = Angle5 + 0
	local Smallest1 = math.min(Angle6 + 0, Radians)
	local ProbeResult: number = probe(p1, p4, Vector3.new(math.sin(Angle1) * math.cos(Smallest1) * Magnitude, math.sin(Smallest1) * Magnitude, math.cos(Angle1) * math.cos(Smallest1) * Magnitude), p6)
	local Magnitude1: number = if ProbeResult == nil then Magnitude else math.min(ProbeResult, Magnitude)
	
	if Magnitude1 < Smallest then
		local _ = function(p7, p8): boolean
			-- upvalues: Angle5 (copy), Angle6 (copy), Radians (copy), Magnitude (copy), probe (upval), p1 (copy), p4 (copy), p6 (copy), Magnitude1 (ref), AltYaw (ref), AltPitch (ref), Smallest (copy)
			local NewAngle = Angle5 + p7
			local Smallest1 = math.min(Angle6 + p8, Radians)
			local ProbeResult: number = probe(p1, p4, Vector3.new(math.sin(NewAngle) * math.cos(Smallest1) * Magnitude, math.sin(Smallest1) * Magnitude, math.cos(NewAngle) * math.cos(Smallest1) * Magnitude), p6)
			local Magnitude2 = if ProbeResult == nil then Magnitude else math.min(ProbeResult, Magnitude)
			
			if Magnitude1 < Magnitude2 then
				Magnitude1 = Magnitude2
				AltYaw = p7
				AltPitch = p8
			end
			return Smallest <= Magnitude2
		end
		
		local Flag = false
		
		for _, value in CameraCollisionModule.RAISE_STEPS_DEG do
			local Radians1 = math.rad(value)
			
			if Radians + 0.000001 < Angle6 + Radians1 then break end
			local Angle2 = Angle5 + 0
			local Smallest2 = math.min(Angle6 + Radians1, Radians)
			local ProbeResult1: number = probe(p1, p4, Vector3.new(math.sin(Angle2) * math.cos(Smallest2) * Magnitude, math.sin(Smallest2) * Magnitude, math.cos(Angle2) * math.cos(Smallest2) * Magnitude), p6)
			local Magnitude2: number = if ProbeResult1 == nil then Magnitude else math.min(ProbeResult1, Magnitude)
			
			if Magnitude1 < Magnitude2 then
				Magnitude1 = Magnitude2
				AltYaw = 0
				AltPitch = Radians1
			end
			if Smallest <= Magnitude2 then
				Flag = true
				break
			end
		end
		if not Flag then
			local AltSign = if p2 then p2.altSign else nil
			for _, value1 in CameraCollisionModule.SWING_STEPS_DEG do
				local Radians2 = math.rad(value1)
				local Radians3: number = Radians2
				local Negated = -Radians2
				
				if AltSign == -1 then
					Radians3 = -Radians2
					Negated = Radians2
				end
				local Angle3 = Angle5 + Radians3
				local Smallest3 = math.min(Angle6 + 0, Radians)
				local ProbeResult2: number = probe(p1, p4, Vector3.new(math.sin(Angle3) * math.cos(Smallest3) * Magnitude, math.sin(Smallest3) * Magnitude, math.cos(Angle3) * math.cos(Smallest3) * Magnitude), p6)
				local Magnitude3: number = if ProbeResult2 == nil then Magnitude else math.min(ProbeResult2, Magnitude)
				
				if Magnitude1 < Magnitude3 then
					Magnitude1 = Magnitude3
					AltYaw = Radians3
					AltPitch = 0
				end
				if Smallest <= Magnitude3 then break end
				local Angle = Angle5 + Negated
				local Smallest4 = math.min(Angle6 + 0, Radians)
				local ProbeResult3: number = probe(p1, p4, Vector3.new(math.sin(Angle) * math.cos(Smallest4) * Magnitude, math.sin(Smallest4) * Magnitude, math.cos(Angle) * math.cos(Smallest4) * Magnitude), p6)
				local Magnitude4: number = if ProbeResult3 == nil then Magnitude else math.min(ProbeResult3, Magnitude)
				
				if Magnitude1 < Magnitude4 then
					Magnitude1 = Magnitude4
					AltYaw = Negated
					AltPitch = 0
				end
				if Smallest <= Magnitude4 then break end
			end
		end
	end
	if p2 then
		if AltYaw == 0 then
			if p2.altYaw == nil or math.abs(p2.altYaw) < 0.001 then
				p2.altSign = nil
			end
		else
			p2.altSign = if AltYaw > 0 then 1 else -1
		end
		local AltYaw1: number = p2.altYaw
		local AltPitch1: number = p2.altPitch
		
		if p3 == nil or AltYaw1 == nil or AltPitch1 == nil then
			p2.altYaw = AltYaw
			p2.altPitch = AltPitch
		else
			local _ = function(Value: number, Value1: number): number
				-- upvalues: CameraCollisionModule (upval), p3 (copy)
				return Value1 + (Value - Value1) * math.exp(-p3 / (if math.abs(Value) < math.abs(Value1) then CameraCollisionModule.ALT_ATTACK_SEC else CameraCollisionModule.ALT_RELEASE_SEC))
			end
			
			local Value1: number = AltYaw
			local Value: number = AltPitch
			local ALTATTACKSEC = if math.abs(AltPitch1) < math.abs(Value) then CameraCollisionModule.ALT_ATTACK_SEC else CameraCollisionModule.ALT_RELEASE_SEC
			p2.altYaw = Value1 + (AltYaw1 - Value1) * math.exp(-p3 / (if math.abs(AltYaw1) < math.abs(Value1) then CameraCollisionModule.ALT_ATTACK_SEC else CameraCollisionModule.ALT_RELEASE_SEC))
			p2.altPitch = Value + (AltPitch1 - Value) * math.exp(-p3 / ALTATTACKSEC)
		end
		AltYaw = p2.altYaw
		AltPitch = p2.altPitch
	end
	local Angle4 = Angle5 + AltYaw
	local Smallest5 = math.min(Angle6 + AltPitch, Radians)
	
	return p4 + Vector3.new(math.sin(Angle4) * math.cos(Smallest5) * Magnitude, math.sin(Smallest5) * Magnitude, math.cos(Angle4) * math.cos(Smallest5) * Magnitude)
end

function CameraCollisionModule.apply(p7, State, p8, p9, p10, p11)
	-- upvalues: alternative (copy), probe (copy), CameraCollisionModule (copy)
	local Distance: number = (p9 - p8).Magnitude
	
	if Distance < 0.001 or p7 == nil then
		return p9
	end
	local v1 = nil
	if State then
		local T = State.t
		State.t = p10
		v1 = if T == nil or p10 < T or p10 - T > 0.5 then nil else p10 - T
	else
		v1 = nil
	end
	local AlternativeResultDelta = alternative(p7, State, v1, p8, p9, p11) - p8
	local ProbeResult, ProbeResult2, ProbeResult3 = probe(p7, p8, AlternativeResultDelta, p11)
	local ClampedValue = 1
	local ClampedValue1 = 1
	
	if ProbeResult ~= nil and ProbeResult2 ~= nil then
		ClampedValue = math.clamp(ProbeResult / Distance, 0, 1)
		ClampedValue1 = math.clamp(ProbeResult2 / Distance, 0, 1)
	end
	local Fraction = ClampedValue1
	
	if State then
		local Fraction1: number = State.fraction
		
		if v1 == nil or Fraction1 == nil then
			State.fraction = ClampedValue1
		else
			local ATTACKSEC = CameraCollisionModule.ATTACK_SEC
			local RELEASESEC = CameraCollisionModule.RELEASE_SEC
			State.fraction = math.min(ClampedValue1 + (Fraction1 - ClampedValue1) * math.exp(-v1 / (if ClampedValue1 < Fraction1 then ATTACKSEC else RELEASESEC)), 1)
		end
		Fraction = State.fraction
	end
	local NewAlternativeResultDelta = p8 + AlternativeResultDelta * math.min(Fraction, ClampedValue)
	local CastResult: number = p7.cast(NewAlternativeResultDelta, (Vector3.new(0, CameraCollisionModule.GROUND_PROBE_UP + CameraCollisionModule.MAX_LIFT, 0)))
	local Y = CameraCollisionModule.GROUND_PROBE_UP
	
	if CastResult ~= nil then
		Y = math.min(Y, CastResult * 0.5)
	end
	local ClampedValue2 = 0
	local CastResult1 = p7.cast(NewAlternativeResultDelta + Vector3.new(0, Y, 0), (Vector3.new(0, -CameraCollisionModule.GROUND_PROBE_LENGTH, 0)))
	
	if CastResult1 ~= nil then
		ClampedValue2 = math.clamp(NewAlternativeResultDelta.Y + Y - CastResult1 + CameraCollisionModule.GROUND_MARGIN - NewAlternativeResultDelta.Y, 0, CameraCollisionModule.MAX_LIFT)
	end
	if ProbeResult3 ~= nil then
		ClampedValue2 = math.max(ClampedValue2, (math.clamp(ProbeResult3 + CameraCollisionModule.GROUND_MARGIN - NewAlternativeResultDelta.Y, 0, CameraCollisionModule.MAX_LIFT)))
	end
	local Y1 = ClampedValue2
	
	if State then
		if v1 == nil then
			State.lift = ClampedValue2
		else
			State.lift = math.max(ClampedValue2, State.lift * math.exp(-v1 / CameraCollisionModule.LIFT_RELEASE_SEC))
		end
		Y1 = State.lift
	end
	if CastResult ~= nil then
		Y1 = math.min(Y1, (math.max(CastResult - CameraCollisionModule.HARD_MARGIN, 0)))
	end
	return NewAlternativeResultDelta + Vector3.new(0, Y1, 0)
end

function CameraCollisionModule.roofClearance(p7, p8, p9, RoofT)
	-- upvalues: CameraCollisionModule (copy)
	local Y: number = CameraCollisionModule.ROOF_PROBE
	
	if p7 == nil then
		return Y
	end
	local CastResult: number = p7.cast(p9, (Vector3.new(0, Y, 0)))
	local Y1 = if CastResult == nil then Y else math.min(CastResult, Y)
	
	if p8 == nil then
		return Y1
	end
	local RoofT1 = p8.roofT
	local Roof = p8.roof
	p8.roofT = RoofT
	
	if Roof == nil or RoofT1 == nil or RoofT < RoofT1 or RoofT - RoofT1 > 0.5 then
		p8.roof = Y1
	else
		local ROOFATTACKSEC = CameraCollisionModule.ROOF_ATTACK_SEC
		local ROOFRELEASESEC = CameraCollisionModule.ROOF_RELEASE_SEC
		p8.roof = Y1 + (Roof - Y1) * math.exp(-(RoofT - RoofT1) / (if Y1 < Roof then ROOFATTACKSEC else ROOFRELEASESEC))
	end
	return p8.roof
end

return CameraCollisionModule