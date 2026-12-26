-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return {
	IsPointInRect = function(p1, Vector): boolean
		local Min = p1.Min
		local Max = p1.Max
		
		return Min.X <= Vector.X and (Min.Y <= Vector.Y and Vector.X <= Max.X) and Vector.Y <= Max.Y
	end
}