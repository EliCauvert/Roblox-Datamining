-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	smoothstep = function(p1, p2, p3): number
		local ClampedValue = math.clamp((p3 - p1) / (p2 - p1), 0, 1)
		
		return ClampedValue * ClampedValue * (3 - ClampedValue * 2)
	end
}