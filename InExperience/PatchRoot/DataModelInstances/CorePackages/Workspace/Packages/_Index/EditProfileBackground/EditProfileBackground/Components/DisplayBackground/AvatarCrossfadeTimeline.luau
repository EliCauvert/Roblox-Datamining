-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local TweenService = game:GetService("TweenService")

local function ease(Value: number)
	-- upvalues: TweenService (copy)
	return TweenService:GetValue(math.clamp(Value, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end

local function getStandInTransparencyWhileLoading(p1: number, p2): number --[[ Line: 23 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: TweenService (copy)
	local A = p1 - 0.15
	
	if A <= 0 then
		return 1
	end
	local NewCosine = 0.2
	
	if not p2 then
		NewCosine += (0.5 - math.cos(math.tau * A / 1.6) * 0.5) * 0.25
	end
	return (NewCosine - 1) * TweenService:GetValue(math.clamp(A / 0.25, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out) + 1
end

return {
	sample = function(p1: number, p2: number, p3)
		-- upvalues: TweenService (copy), getStandInTransparencyWhileLoading (copy)
		if p2 == nil then
			local Config = { avatarTransparency = 1, isSettled = false }
			local StandInTransparencyWhileLoading: number = getStandInTransparencyWhileLoading(p1, p3)
			Config.standInTransparency = StandInTransparencyWhileLoading
			
			return Config
		else
			local StandInTransparencyWhileLoading1: number = getStandInTransparencyWhileLoading(p2, p3)
			local A = p1 - p2
			local B: number = if StandInTransparencyWhileLoading1 >= 1 then 0 else 0.1
			
			return {
				avatarTransparency = 1 - TweenService:GetValue(math.clamp((A - B) / 0.2, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
				standInTransparency = StandInTransparencyWhileLoading1 + (1 - StandInTransparencyWhileLoading1) * TweenService:GetValue(math.clamp(A / 0.1, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
				isSettled = B + 0.2 <= A
			}
		end
	end,
	STAND_IN_DELAY_SECONDS = 0.15,
	STAND_IN_FADE_OUT_SECONDS = 0.1,
	AVATAR_FADE_IN_SECONDS = 0.2
}