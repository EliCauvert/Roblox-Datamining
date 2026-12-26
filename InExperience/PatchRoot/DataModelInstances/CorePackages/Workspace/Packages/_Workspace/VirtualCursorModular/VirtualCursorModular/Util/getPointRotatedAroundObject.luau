-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1, Frame: Frame): Vector2
	local NewAbsolutePosition = Frame.AbsolutePosition + Frame.AbsoluteSize / 2
	
	return Vector2.new(math.cos((math.rad(Frame.AbsoluteRotation))) * (p1 - NewAbsolutePosition).Magnitude + NewAbsolutePosition.X, math.sin((math.rad(Frame.AbsoluteRotation))) * (p1 - NewAbsolutePosition).Magnitude + NewAbsolutePosition.Y)
end