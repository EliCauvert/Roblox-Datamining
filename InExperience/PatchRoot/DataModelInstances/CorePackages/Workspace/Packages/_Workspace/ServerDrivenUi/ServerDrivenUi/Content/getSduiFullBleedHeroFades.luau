-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local FFlagLuaAppSduiFullBleedHeroThemeBackground = require(script:FindFirstAncestor("ServerDrivenUi").Parent.SharedFlags).FFlagLuaAppSduiFullBleedHeroThemeBackground
local v1 = if FFlagLuaAppSduiFullBleedHeroThemeBackground then 1 else nil

local function fadeOpacity(Value: number, p1: number): number --[[ Line: 15 | Recovered 3 calls inlined by the compiler ]]
	return math.clamp(Value, 0, 1) ^ p1
end

local function buildTransparencySequence(Callback): NumberSequence
	local Keypoints = {}
	
	for i = 0, 19 do
		local IRatio = i / 19
		table.insert(Keypoints, NumberSequenceKeypoint.new(IRatio, 1 - Callback(IRatio)))
	end
	return NumberSequence.new(Keypoints)
end

local function resolveExponent(p1: number, p2) --[[ Line: 29 | Recovered 3 calls inlined by the compiler ]]
	return if p1 == nil or p1 ~= p1 or p1 <= 0 or p1 == math.huge then p2 else p1
end

return function(A: number, B: number, C: number)
	-- upvalues: FFlagLuaAppSduiFullBleedHeroThemeBackground (copy), v1 (copy), buildTransparencySequence (copy), resolveExponent (copy), fadeOpacity (copy)
	local ResolveExponentResult = resolveExponent(A, 2.5)
	local ResolveExponentResult1 = resolveExponent(B, 1.5)
	local ResolveExponentResult2 = if FFlagLuaAppSduiFullBleedHeroThemeBackground then resolveExponent(C, v1) else nil
	
	return {
		bottomFadeTransparency = buildTransparencySequence(function(A: number): number
			-- upvalues: ResolveExponentResult (copy), fadeOpacity (upval)
			return fadeOpacity(A, ResolveExponentResult)
		end),
		cornerScrimTransparency = buildTransparencySequence(function(A: number): number
			-- upvalues: ResolveExponentResult1 (copy), fadeOpacity (upval)
			return fadeOpacity(1 - A, ResolveExponentResult1)
		end),
		themeFadeTransparency = if FFlagLuaAppSduiFullBleedHeroThemeBackground and ResolveExponentResult2 then buildTransparencySequence(function(A: number): number
			-- upvalues: ResolveExponentResult2 (copy), fadeOpacity (upval)
			return fadeOpacity(1 - A, ResolveExponentResult2)
		end) else nil
	}
end