-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local TweenService = game:GetService("TweenService")

local function linearInterpolate(p1, p2, Alpha) --[[ Line: 3 | Recovered 1 call inlined by the compiler ]]
	return p1 + (p2 - p1) * Alpha
end

return function(p1, p2, p3, EasingStyle, EasingDirection)
	-- upvalues: TweenService (copy), linearInterpolate (copy)
	local Keypoints = {}
	
	for i = 0, p3 do
		local IRatio = i / p3
		table.insert(Keypoints, (NumberSequenceKeypoint.new(IRatio, linearInterpolate(p1, p2, TweenService:GetValue(IRatio, EasingStyle, EasingDirection)))))
	end
	return Keypoints
end