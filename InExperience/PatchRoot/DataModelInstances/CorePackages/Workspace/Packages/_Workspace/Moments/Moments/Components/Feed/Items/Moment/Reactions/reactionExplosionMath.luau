-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local function clamp(p1: number, p2: number, p3: number): number --[[ Line: 52 | Recovered 3 calls inlined by the compiler ]]
	return (math.max(p2, (math.min(p3, p1))))
end

local function lerp(p1, p2, Alpha)
	return p1 + (p2 - p1) * Alpha
end

local function easeOutQuint(A: number): number --[[ Line: 60 | Recovered 1 call inlined by the compiler ]]
	return 1 - (1 - A) ^ 5
end

local function easeOutQuad(A: number): number --[[ Line: 64 | Recovered 2 calls inlined by the compiler ]]
	return 1 - (1 - A) ^ 2
end

local function easeInQuad(Scale)
	return Scale * Scale
end

local function popScale(A: number): number --[[ Line: 73 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: easeOutQuad (copy)
	return if A <= 0 then 0 elseif A < 0.15 then easeOutQuad(A / 0.15) * 1.15 + 0 elseif A < 0.35 then (A - 0.15) / 0.19999999999999998 * -0.1499999999999999 + 1.15 else 1
end

local function fadeTransparency(A: number): number --[[ Line: 85 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: clamp (copy)
	if A <= 0.55 then
		return 0
	else
		local B = (A - 0.55) / 0.44999999999999996
		
		return clamp(B * B, 0, 1)
	end
end

return {
	DURATION = 0.8,
	MAX_REACH = 110,
	REACH_MIN_FACTOR = 0.7,
	REACH_RANGE = 0.3,
	GRAVITY = 170,
	X_STRETCH = 1.4,
	Y_SQUASH_UP = 0.6,
	Y_STRETCH_DOWN = 1.5,
	ANGLE_JITTER = 0.5,
	SPIN_MIN = 90,
	SPIN_RANGE = 110,
	SIZE_MIN = 0.85,
	SIZE_RANGE = 0.3,
	MIN_PARTICLES = 12,
	MAX_PARTICLES = 16,
	FADE_START = 0.55,
	OVERSHOOT = 1.15,
	solveParticle = function(p1: number, p2)
		-- upvalues: clamp (copy), easeOutQuint (copy), easeOutQuad (copy), fadeTransparency (copy), popScale (copy)
		local ClampResult: number = clamp(p1, 0, 1)
		local ScaledReach = p2.reach * easeOutQuint(ClampResult)
		local ScaledSine = math.sin(p2.angle) * ScaledReach
		local Data = {
			x = math.cos(p2.angle) * ScaledReach * 1.4,
			y = ScaledSine * (if ScaledSine >= 0 then 1.5 else 0.6) + ClampResult * 170 * ClampResult,
			rotation = p2.spin * ClampResult,
			scale = p2.sizeScale * popScale(ClampResult)
		}
		local FadeTransparencyResult: number = fadeTransparency(ClampResult)
		Data.transparency = FadeTransparencyResult
		
		return Data
	end
}