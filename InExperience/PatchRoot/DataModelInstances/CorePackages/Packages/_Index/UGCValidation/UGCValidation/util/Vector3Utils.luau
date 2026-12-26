-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

return {
	isInRange = function(Vector, Vector1, Vector2, Enabled): boolean
		return if Enabled == true then Vector1.X < Vector.X and (Vector.X < Vector2.X and (Vector1.Y < Vector.Y and (Vector.Y < Vector2.Y and Vector1.Z < Vector.Z))) and Vector.Z < Vector2.Z else Vector1.X <= Vector.X and (Vector.X <= Vector2.X and (Vector1.Y <= Vector.Y and (Vector.Y <= Vector2.Y and Vector1.Z <= Vector.Z))) and Vector.Z <= Vector2.Z
	end,
	isFirstLessOrEqual = function(Vector, Vector1): boolean
		return Vector.X <= Vector1.X and Vector.Y <= Vector1.Y and Vector.Z <= Vector1.Z
	end
}