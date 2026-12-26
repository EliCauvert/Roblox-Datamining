-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Vector, Frame)
	local CanvasPosition = Frame.CanvasPosition
	local NewFlooredX = math.floor((CanvasPosition.X + Frame.AbsoluteSize.X / 2) / Vector.X) + 1
	
	return NewFlooredX, (math.abs(CanvasPosition.X - (NewFlooredX - 1) * Vector.X))
end