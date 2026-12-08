local TweenService = game:GetService("TweenService")

local function _(Value: number)
	-- upvalues: TweenService (copy)
	return TweenService:GetValue(math.clamp(Value, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end

local _ = function(p1: number, p2): number
	-- upvalues: TweenService (copy)
	local v1 = p1 - 0.15
	
	if v1 <= 0 then
		return 1
	end
	local NewCosine = 0.2
	
	if not p2 then
		NewCosine += (0.5 - math.cos(6.283185307179586 * v1 / 1.6) * 0.5) * 0.25
	end
	return (NewCosine - 1) * TweenService:GetValue(math.clamp(v1 / 0.25, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out) + 1
end

return {
	sample = function(p1: number, p2: number, p3)
		-- upvalues: TweenService (copy)
		if p2 == nil then
			local config = { avatarTransparency = 1, isSettled = false }
			local v1 = p1 - 0.15
			local NewValue = nil
			
			if v1 <= 0 then
				NewValue = 1
			else
				local NewCosine = 0.2
				
				if not p3 then
					NewCosine += (0.5 - math.cos(6.283185307179586 * v1 / 1.6) * 0.5) * 0.25
				end
				NewValue = (NewCosine - 1) * TweenService:GetValue(math.clamp(v1 / 0.25, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out) + 1
			end
			config.standInTransparency = NewValue
			
			return config
		else
			local v2 = p2 - 0.15
			local NewValue = nil
			
			if v2 <= 0 then
				NewValue = 1
			else
				local NewCosine = 0.2
				
				if not p3 then
					NewCosine += (0.5 - math.cos(6.283185307179586 * v2 / 1.6) * 0.5) * 0.25
				end
				NewValue = (NewCosine - 1) * TweenService:GetValue(math.clamp(v2 / 0.25, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out) + 1
			end
			local v3 = p1 - p2
			local v4: number = if NewValue >= 1 then 0 else 0.1
			
			return {
				avatarTransparency = 1 - TweenService:GetValue(math.clamp((v3 - v4) / 0.2, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
				standInTransparency = NewValue + (1 - NewValue) * TweenService:GetValue(math.clamp(v3 / 0.1, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
				isSettled = v4 + 0.2 <= v3
			}
		end
	end,
	STAND_IN_DELAY_SECONDS = 0.15,
	STAND_IN_FADE_OUT_SECONDS = 0.1,
	AVATAR_FADE_IN_SECONDS = 0.2
}