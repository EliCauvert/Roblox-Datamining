-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return {
	isPointInsideBounds = function(Vector, Vector1, Vector3): boolean
		return Vector1.X <= Vector.X and (Vector.X <= Vector1.X + Vector3.X and Vector1.Y <= Vector.Y) and Vector.Y <= Vector1.Y + Vector3.Y
	end,
	getInputPosition = function(p1): Vector2
		return Vector2.new(p1.Position.X, p1.Position.Y)
	end,
	isPressInput = function(Input): boolean
		return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
	end
}