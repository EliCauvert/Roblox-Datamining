-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(ScrollFrame, p1): boolean
	return ScrollFrame.AbsoluteWindowSize.Y + (if p1 == nil then 1 else p1) < ScrollFrame.AbsoluteCanvasSize.Y
end