-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Vector, Vector1, Vector2): boolean
	return math.clamp(Vector.X, Vector1.X, Vector1.X + Vector2.X) == Vector.X and math.clamp(Vector.Y, Vector1.Y, Vector1.Y + Vector2.Y) == Vector.Y
end