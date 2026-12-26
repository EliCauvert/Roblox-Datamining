-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local ChatConstantsModule = require(script.Parent.chatConstants)
local BuildHistoryLoadTriggerViewportHeightPercent = game:DefineFastInt("BuildHistoryLoadTriggerViewportHeightPercent", 100)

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
		-- upvalues: BuildHistoryLoadTriggerViewportHeightPercent (copy)
		return ScrollFrame.CanvasPosition.Y / ScrollFrame.AbsoluteWindowSize.Y <= BuildHistoryLoadTriggerViewportHeightPercent / 100
	end,
	scrollToBottom = function(ScrollFrame)
		ScrollFrame.CanvasPosition = Vector2.new(0, (math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y)))
	end,
	syncScrollFromBottom = function(ScrollFrame, A: number)
		-- upvalues: ChatConstantsModule (copy)
		local Largest = math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y)
		
		if A <= ChatConstantsModule.BOTTOM_SCROLL_THRESHOLD then
			ScrollFrame.CanvasPosition = Vector2.new(0, Largest)
		else
			ScrollFrame.CanvasPosition = Vector2.new(0, (math.max(0, Largest - A)))
		end
	end
}