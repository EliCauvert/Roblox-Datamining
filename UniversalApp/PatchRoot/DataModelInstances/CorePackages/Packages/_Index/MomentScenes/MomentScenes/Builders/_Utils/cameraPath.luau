-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local function wrap01(Value: number): number --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
	return if Value < 0 then 0 elseif Value > 1 then Value - math.floor(Value) else Value
end

local function catmull(PitchDegrees: number, PitchDegrees1: number, PitchDegrees2: number, PitchDegrees3, Scale): number --[[ Line: 31 | Recovered 2 calls inlined by the compiler ]]
	local ScaledScale = Scale * Scale
	
	return (PitchDegrees1 * 2 + (-PitchDegrees + PitchDegrees2) * Scale + (PitchDegrees * 2 - PitchDegrees1 * 5 + PitchDegrees2 * 4 - PitchDegrees3) * ScaledScale + (-PitchDegrees + PitchDegrees1 * 3 - PitchDegrees2 * 3 + PitchDegrees3) * (ScaledScale * Scale)) * 0.5
end

local function wrappedKey(p1, p2: number) --[[ Line: 37 | Recovered 2 calls inlined by the compiler ]]
	return p1[(p2 - 1) % #p1 + 1]
end

local function sampleSegment(p1, Count: number, p2: number, AlphaRatio)
	-- upvalues: catmull (copy), wrappedKey (copy)
	local CountP7 = #p1
	local WrappedKeyResult = if CountP7 >= 3 then wrappedKey(p1, Count - 1) else p1[Count]
	local v1 = p1[Count]
	local v2 = p1[p2]
	local WrappedKeyResult1 = if CountP7 >= 3 then wrappedKey(p1, p2 + 1) else p1[p2]
	local YawDegrees: number = WrappedKeyResult.yawDegrees
	local YawDegrees1: number = v1.yawDegrees
	local YawDegrees2: number = v2.yawDegrees
	local YawDegrees3 = WrappedKeyResult1.yawDegrees
	local CatmullResult = catmull(YawDegrees, YawDegrees1, YawDegrees2, YawDegrees3, AlphaRatio)
	local PitchDegrees: number = WrappedKeyResult.pitchDegrees
	local PitchDegrees1: number = v1.pitchDegrees
	local PitchDegrees2: number = v2.pitchDegrees
	local PitchDegrees3 = WrappedKeyResult1.pitchDegrees
	
	return CatmullResult, catmull(PitchDegrees, PitchDegrees1, PitchDegrees2, PitchDegrees3, AlphaRatio)
end

local function sampleKeys(Entry, A: number)
	-- upvalues: sampleSegment (copy), wrap01 (copy)
	if #Entry == 0 then
		return 0, 0
	end
	if #Entry == 1 then
		return Entry[1].yawDegrees, Entry[1].pitchDegrees
	end
	local WrapResult = wrap01(A)
	local Entry1 = Entry[1]
	local Entry2 = Entry[#Entry]
	
	if WrapResult <= Entry1.alpha then
		return Entry1.yawDegrees, Entry1.pitchDegrees
	end
	if Entry2.alpha <= WrapResult then
		local B = 1 - Entry2.alpha
		
		if B <= 0 then
			return Entry2.yawDegrees, Entry2.pitchDegrees
		else
			return sampleSegment(Entry, #Entry, 1, (WrapResult - Entry2.alpha) / B)
		end
	else
		local Entry3 = nil
		local Entry4 = nil
		for i = 1, #Entry - 1 do
			Entry3 = Entry[i]
			Entry4 = Entry[i + 1]
			
			if WrapResult <= Entry4.alpha then
				local AlphaDelta = Entry4.alpha - Entry3.alpha
				
				return sampleSegment(Entry, i, i + 1, if AlphaDelta > 0 then (WrapResult - Entry3.alpha) / AlphaDelta else 0)
			end
		end
		return Entry2.yawDegrees, Entry2.pitchDegrees
	end
end

local function cframeAroundLookAt(Target, Z, Degrees: number, Degrees1: number): CFrame
	return CFrame.lookAt(Target + (CFrame.Angles(0, math.rad(Degrees), 0) * CFrame.Angles(-math.rad(Degrees1), 0, 0)):VectorToWorldSpace((Vector3.new(0, 0, Z))), Target)
end

local function cframeAroundCamera(CF, Scale, Degrees: number, Degrees1: number): CFrame
	local NewPosition = CF.Position + CF.LookVector * Scale
	local _CFrame = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), (math.rad(Degrees)))
	local v1: CFrame = CFrame.fromAxisAngle(_CFrame:VectorToWorldSpace(CF.RightVector), -math.rad(Degrees1)) * _CFrame
	
	return CFrame.new(NewPosition) * v1 * CFrame.new(-NewPosition) * CF
end

local Closeup = {
	{ alpha = 0, yawDegrees = 0, pitchDegrees = 0 },
	{ alpha = 0.35, yawDegrees = 8, pitchDegrees = 4 },
	{ alpha = 0.7, yawDegrees = -6, pitchDegrees = 2 },
	{ alpha = 1, yawDegrees = 0, pitchDegrees = 0 }
}
local FullOrbit = {
	{ alpha = 0, yawDegrees = 0, pitchDegrees = 12 },
	{ alpha = 1, yawDegrees = 360, pitchDegrees = 12 }
}
local Static = { { alpha = 0, yawDegrees = 0, pitchDegrees = 0 } }
local Data = {
	static = Static,
	subtle = Closeup,
	closeup = Closeup,
	fullOrbit = FullOrbit
}

return {
	eval = function(p1, p2, p3, p4)
		-- upvalues: sampleKeys (copy), cframeAroundLookAt (copy)
		local SampleKeysResult, SampleKeysResult2 = sampleKeys(p3, p4)
		
		return cframeAroundLookAt(p1, p2, SampleKeysResult, SampleKeysResult2)
	end,
	evalAroundCamera = function(CF, p1, p2, p3)
		-- upvalues: sampleKeys (copy), cframeAroundCamera (copy)
		local SampleKeysResult, SampleKeysResult2 = sampleKeys(p2, p3)
		
		return (cframeAroundCamera(CF, p1, SampleKeysResult, SampleKeysResult2))
	end,
	cframeAroundLookAt = cframeAroundLookAt,
	cframeAroundCamera = cframeAroundCamera,
	sampleKeys = sampleKeys,
	resolve = function(p1)
		-- upvalues: Data (copy), Closeup (copy)
		return if p1 == "static" or p1 == "subtle" or p1 == "closeup" or p1 == "fullOrbit" then Data[p1] else Closeup
	end,
	framingFor = function(p1): string
		return if p1 == "closeup" then "face" else "standing"
	end,
	EMOTE_ORBIT = Closeup,
	FULL_ORBIT = FullOrbit,
	STATIC = Static
}