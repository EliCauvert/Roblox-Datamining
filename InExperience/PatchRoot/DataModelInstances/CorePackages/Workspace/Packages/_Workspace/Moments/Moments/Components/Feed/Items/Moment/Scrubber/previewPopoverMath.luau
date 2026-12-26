-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return {
	getCenterOffsetX = function(p1): number
		local NewContainerPosition = p1.containerPosition + p1.ratio * p1.containerWidth
		local NewInsetLeft = p1.insetLeft + p1.margin
		local ScreenWidthDelta = p1.screenWidth - p1.insetRight - p1.margin
		local ScreenWidthDeltaDelta = ScreenWidthDelta - NewInsetLeft
		
		if ScreenWidthDeltaDelta <= 0 or p1.popoverWidth <= 0 then
			return NewContainerPosition - p1.containerPosition
		else
			local NewNewInsetLeft = NewInsetLeft + p1.popoverWidth / 2
			local MaxValue = ScreenWidthDelta - p1.popoverWidth / 2
			
			return (if MaxValue < NewNewInsetLeft then NewInsetLeft + ScreenWidthDeltaDelta / 2 else math.clamp(NewContainerPosition, NewNewInsetLeft, MaxValue)) - p1.containerPosition
		end
	end
}