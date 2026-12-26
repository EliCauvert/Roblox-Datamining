-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(p1, p2, Frame: Frame): boolean
	local ScaledAbsoluteSize = 0.5 * Frame.AbsoluteSize
	local Offset = p1 - (Frame.AbsolutePosition + ScaledAbsoluteSize)
	local Magnitude = Offset.Magnitude
	local AngleDelta = math.atan2(Offset.Y, Offset.X) - math.rad(Frame.AbsoluteRotation)
	local ScaledMagnitude = Magnitude * Vector2.new(math.cos(AngleDelta), (math.sin(AngleDelta)))
	
	return -ScaledAbsoluteSize.X <= ScaledMagnitude.X - p2 and (ScaledMagnitude.X + p2 <= ScaledAbsoluteSize.X and -ScaledAbsoluteSize.Y <= ScaledMagnitude.Y - p2) and ScaledMagnitude.Y + p2 <= ScaledAbsoluteSize.Y
end