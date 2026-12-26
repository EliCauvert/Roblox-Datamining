-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(Vector, p1, Vector1)
	local X = if p1 == 0 then Vector.X else Vector.X / p1
	local Y = if p1 == 0 then Vector.Y else Vector.Y / p1
	
	return {
		offset = Vector2.new((Vector.X - X) * (if Vector1 then Vector1.X else 0.5), (Vector.Y - Y) * (if Vector1 then Vector1.Y else 0.5)),
		size = Vector2.new(X, Y)
	}
end