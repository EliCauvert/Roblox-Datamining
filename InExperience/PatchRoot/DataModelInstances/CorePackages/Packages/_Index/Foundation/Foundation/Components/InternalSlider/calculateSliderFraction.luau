-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(p1, Frame: Frame, p2): number
	local AbsoluteSize: number = Frame.AbsoluteSize
	local NewAbsolutePosition = Frame.AbsolutePosition + AbsoluteSize * 0.5
	local RadiansAbsoluteRotation = math.rad(Frame.AbsoluteRotation)
	
	return (math.clamp((p1 - NewAbsolutePosition):Dot(if p2 then Vector2.new(math.sin(RadiansAbsoluteRotation), -math.cos(RadiansAbsoluteRotation)) else Vector2.new(math.cos(RadiansAbsoluteRotation), (math.sin(RadiansAbsoluteRotation)))) / (if p2 then AbsoluteSize.Y else AbsoluteSize.X) + 0.5, 0, 1))
end