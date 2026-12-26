-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(A: number)
	if A < 0.5 then
		local LargestRatio = math.max(A, 0) / 0.5
		
		return {
			yOffset = 0,
			transparency = 0,
			isComplete = false,
			scale = if LargestRatio < 0.6 then LargestRatio * 1.2 / 0.6 else 1.2 - (LargestRatio - 0.6) * 0.19999999999999996 / 0.4
		}
	elseif A < 2.9 then
		return {
			scale = 1,
			transparency = 0,
			isComplete = false,
			yOffset = math.sin((A - 0.5) * 2 * math.pi * 1.25) * -6
		}
	else
		local Smallest = math.min((A - 2.9) / 0.5, 1)
		local ScaledSmallest = Smallest * Smallest
		
		return {
			scale = 1,
			yOffset = ScaledSmallest * -24,
			transparency = ScaledSmallest,
			isComplete = A >= 3.4
		}
	end
end