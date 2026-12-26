-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	shouldShowGradientsForScrollingFrame = function(ScrollFrame)
		local X: number = ScrollFrame.AbsoluteSize.X
		local Offset: number = ScrollFrame.CanvasSize.X.Offset
		local X1: number = ScrollFrame.CanvasPosition.X
		
		return X < Offset, X1 > 20, X1 + X < Offset - 20
	end
}