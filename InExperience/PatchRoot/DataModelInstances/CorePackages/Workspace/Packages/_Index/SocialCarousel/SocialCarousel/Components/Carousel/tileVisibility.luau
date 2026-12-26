-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

return {
	MIN_VISIBLE_FRACTION = 0.7,
	tileVisibilityFraction = function(A: number, B: number, C: number, D: number, E: number): number
		if A < 1 or D <= 0 or C <= 0 then
			return 0
		else
			local F = (A - 1) * (D + E)
			
			return math.max(0, math.min(F + D, B + C) - math.max(F, B)) / D
		end
	end,
	verticalVisibilityFraction = function(A: number, B: number, C: number, D: number): number
		return if B <= 0 or D <= 0 then 0 else math.max(0, math.min(A + B, C + D) - math.max(A, C)) / B
	end,
	isAtLeast70PercentVerticallyVisible = function(A: number, B: number, C: number, D: number): boolean
		return (if B <= 0 or D <= 0 then 0 else math.max(0, math.min(A + B, C + D) - math.max(A, C)) / B) >= 0.7
	end,
	isAtLeast70PercentVisible = function(A: number, B: number, C: number, D: number, E: number): boolean
		local LargestRatio = nil
		if A < 1 or D <= 0 or C <= 0 then
			LargestRatio = 0
		else
			local F = (A - 1) * (D + E)
			LargestRatio = math.max(0, math.min(F + D, B + C) - math.max(F, B)) / D
		end
		return LargestRatio >= 0.7
	end
}