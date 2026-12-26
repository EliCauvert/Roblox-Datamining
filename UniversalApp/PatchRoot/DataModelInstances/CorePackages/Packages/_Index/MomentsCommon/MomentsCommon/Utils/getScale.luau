-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(Vector, Vector1, ScaleType)
	if Vector.X == 0 or Vector.Y == 0 or Vector1.X == 0 or Vector1.Y == 0 then
		return 1
	else
		local XRatio = Vector1.X / Vector1.Y
		local Enabled = (ScaleType == Enum.ScaleType.Fit) == (Vector.X / Vector.Y < XRatio)
		
		return (if Enabled then Vector.X else Vector.Y * XRatio) / 1280
	end
end