local ChatConstantsModule = require(script.Parent.chatConstants)

return {
	getBottomCanvasPosition = function(ScrollFrame): number
		return (math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y))
	end,
	getDistanceFromBottom = function(ScrollFrame): number
		return (math.max(0, math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y) - ScrollFrame.CanvasPosition.Y))
	end,
	getOffsetInViewport = function(Frame, Frame1)
		return Frame1.AbsolutePosition.Y - Frame.AbsolutePosition.Y
	end,
	isScrolledToBottom = function(ScrollFrame): boolean
		-- upvalues: ChatConstantsModule (copy)
		return math.max(0, math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y) - ScrollFrame.CanvasPosition.Y) <= ChatConstantsModule.BOTTOM_SCROLL_THRESHOLD
	end,
	isScrolledToTop = function(ScrollFrame): boolean
		return ScrollFrame.CanvasPosition.Y <= 0
	end,
	isScrolledNearTop = function(ScrollFrame): boolean
		-- upvalues: ChatConstantsModule (copy)
		return if ScrollFrame.AbsoluteWindowSize.Y <= 0 then ScrollFrame.CanvasPosition.Y <= 0 else ScrollFrame.CanvasPosition.Y / ScrollFrame.AbsoluteWindowSize.Y <= ChatConstantsModule.HISTORY_LOAD_TRIGGER_VIEWPORT_HEIGHT_RATIO
	end,
	scrollToBottom = function(ScrollFrame)
		ScrollFrame.CanvasPosition = Vector2.new(0, (math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y)))
	end,
	syncScrollFromBottom = function(ScrollFrame, p1: number)
		-- upvalues: ChatConstantsModule (copy)
		local Largest = math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y)
		
		if p1 <= ChatConstantsModule.BOTTOM_SCROLL_THRESHOLD then
			ScrollFrame.CanvasPosition = Vector2.new(0, Largest)
			
			return
		else
			ScrollFrame.CanvasPosition = Vector2.new(0, (math.max(0, Largest - p1)))
		end
	end
}