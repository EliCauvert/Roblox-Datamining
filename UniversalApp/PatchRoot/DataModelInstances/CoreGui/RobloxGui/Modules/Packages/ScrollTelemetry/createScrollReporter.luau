local GetRuntimeHostFunction = require(script:FindFirstAncestor("ScrollTelemetry").Parent.Host.RuntimeHost).getRuntimeHost
local FeedScrollModule = require(script.Parent.feedScroll)

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), FeedScrollModule (copy)
	return function(Distance, ScrollDuration, StartPos)
		-- upvalues: p1 (copy), GetRuntimeHostFunction (upval), FeedScrollModule (upval)
		local ScrollingFrame = p1.getScrollingFrame()
		local Collection = p1.getCollection()
		
		if ScrollingFrame == nil or Collection == nil then return end
		local ScrollingDirection = ScrollingFrame.ScrollingDirection
		local X = 0
		
		if ScrollingDirection == Enum.ScrollingDirection.X then
			X = ScrollingFrame.AbsoluteSize.X
		elseif ScrollingDirection == Enum.ScrollingDirection.Y then
			X = ScrollingFrame.AbsoluteSize.Y
		else
			p1.onInvalidDirection(Collection.collectionId, `Direction {ScrollingDirection.Name} is an unsupported option for feedScroll event`)
		end
		local ViewportSize = GetRuntimeHostFunction().getDisplayStore().getViewportSize(false)
		FeedScrollModule(p1.eventContext, ScrollingDirection, {
			gameSetTargetId = nil,
			distance = Distance,
			screenSizeX = ViewportSize.X,
			screenSizeY = ViewportSize.Y,
			scrollAreaSize = X,
			scrollDepth = if X > 0 then Distance / X else nil,
			startDepth = if X > 0 then StartPos / X else nil,
			startPos = StartPos,
			scrollDuration = ScrollDuration,
			sortPos = Collection.collectionPosition,
			gameSetTypeId = tostring(Collection.collectionId)
		})
	end
end