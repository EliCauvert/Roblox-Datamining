-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Vector, p1)
	if p1 == nil then
		return Vector
	elseif typeof(Vector) == "number" then
		return Vector * p1
	elseif typeof(Vector) == "UDim" then
		return UDim.new(Vector.Scale, Vector.Offset * p1)
	elseif typeof(Vector) == "UDim2" then
		return UDim2.new(Vector.X.Scale, Vector.X.Offset * p1, Vector.Y.Scale, Vector.Y.Offset * p1)
	else
		return Vector
	end
end