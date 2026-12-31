return {
	KEPT_SLOT = "collectionViews.carouselScrollPositions",
	POSITION_TOLERANCE = 1,
	getMaxScroll = function(ScrollFrame): number
		return (math.max(0, ScrollFrame.AbsoluteCanvasSize.X - ScrollFrame.AbsoluteWindowSize.X))
	end,
	isPulledBackToEnd = function(ScrollFrame, p1): boolean
		local X = ScrollFrame.CanvasPosition.X
		
		return X < p1 and math.abs(X - math.max(0, ScrollFrame.AbsoluteCanvasSize.X - ScrollFrame.AbsoluteWindowSize.X)) < 1
	end
}