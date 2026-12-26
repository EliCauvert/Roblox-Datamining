-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	Landscape = 1.3333333333333333,
	Portrait = 0.75,
	Square = 1,
	fit = function(A: number): number
		if not (A > 0 and A < math.huge) then
			error(`TileAspectRatio.fit needs a positive, finite aspect ratio, got {A}`)
		elseif A > 1.05 then
			return 1.3333333333333333
		elseif A < 0.95 then
			return 0.75
		end
		return 1
	end
}