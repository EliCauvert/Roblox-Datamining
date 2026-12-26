-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Vector, Vector1): UDim2
	if Vector.X == 0 or Vector.Y == 0 or Vector1.X == 0 or Vector1.Y == 0 then
		return UDim2.fromScale(1, 1)
	end
	local XRatio = Vector.X / Vector.Y
	local XRatio1 = Vector1.X / Vector1.Y
	local YScale = XRatio / XRatio1
	
	if YScale >= 1 then
		return UDim2.fromScale(1, YScale)
	else
		return UDim2.fromScale(XRatio1 / XRatio, 1)
	end
end