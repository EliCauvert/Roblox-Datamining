-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return {
	transformTriangleToWorld = function(Scale, Scale1, Scale2, Scale3, Scale4)
		local ScaledScale = Scale3 * (Scale * Scale4)
		local ScaledScale1 = Scale3 * (Scale1 * Scale4)
		local ScaledScale2 = Scale3 * (Scale2 * Scale4)
		
		return ScaledScale, ScaledScale1, ScaledScale2, (ScaledScale1 - ScaledScale):Cross(ScaledScale2 - ScaledScale).Unit
	end
}