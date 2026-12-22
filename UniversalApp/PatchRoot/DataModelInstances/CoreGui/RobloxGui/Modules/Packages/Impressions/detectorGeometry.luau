local AssertFunction = require(script:FindFirstAncestor("Impressions").Parent.ArgCheck.argCheck).assert

local function boundingBoxIntersectsView(Frame: Frame, ViewPortBounds): boolean
	-- upvalues: AssertFunction (copy)
	if not Frame then
		return false
	end
	AssertFunction(ViewPortBounds ~= nil)
	
	if ViewPortBounds then
		local AbsolutePosition = Frame.AbsolutePosition
		local NewAbsolutePosition = AbsolutePosition + Frame.AbsoluteSize
		local IsYBelow: boolean = ViewPortBounds.min.Y < NewAbsolutePosition.Y and AbsolutePosition.Y < ViewPortBounds.max.Y
		
		return ViewPortBounds.min.X < NewAbsolutePosition.X and AbsolutePosition.X < ViewPortBounds.max.X and IsYBelow
	else
		return false
	end
end

return table.freeze({
	boundingBoxIntersectsView = boundingBoxIntersectsView,
	isInstanceVisible = function(Frame: Frame, p1): boolean
		-- upvalues: boundingBoxIntersectsView (copy), AssertFunction (copy)
		local ViewPortBounds = p1.viewPortBounds
		
		if not boundingBoxIntersectsView(Frame, ViewPortBounds) then
			return false
		end
		AssertFunction(ViewPortBounds ~= nil)
		local ViewPortFillBounds = p1.viewPortFillBounds or ViewPortBounds
		local MaxDelta = ViewPortFillBounds.max - ViewPortFillBounds.min
		
		if MaxDelta.X <= 0 or MaxDelta.Y <= 0 then
			return false
		end
		local ScaledMaxDelta = MaxDelta * p1.viewFillPercent
		AssertFunction(ScaledMaxDelta.X > 0 and ScaledMaxDelta.Y > 0)
		
		if ScaledMaxDelta.X <= 0 or ScaledMaxDelta.Y <= 0 then
			return false
		end
		local AbsolutePosition: number = Frame.AbsolutePosition
		local AbsoluteSize: number = Frame.AbsoluteSize
		
		if p1.shouldSkipZeroSizes and (AbsoluteSize.X == 0 or AbsoluteSize.Y == 0) then
			return false
		end
		local NewAbsolutePosition = AbsolutePosition + AbsoluteSize / 2
		local IsXBelow: boolean = ViewPortBounds.min.X < NewAbsolutePosition.X and NewAbsolutePosition.X < ViewPortBounds.max.X
		local IsYBelow: boolean = ViewPortBounds.min.Y < NewAbsolutePosition.Y and NewAbsolutePosition.Y < ViewPortBounds.max.Y
		
		if IsXBelow and IsYBelow then
			return true
		end
		local NewAbsolutePosition1 = AbsolutePosition + AbsoluteSize
		local SmallestDelta = math.min(NewAbsolutePosition1.Y, ViewPortBounds.max.Y) - math.max(AbsolutePosition.Y, ViewPortBounds.min.Y)
		local IsSmallestAbove = math.min(NewAbsolutePosition1.X, ViewPortBounds.max.X) - math.max(AbsolutePosition.X, ViewPortBounds.min.X) >= ScaledMaxDelta.X
		
		if IsYBelow and IsSmallestAbove then
			return true
		else
			local IsSmallestDeltaAbove = SmallestDelta >= ScaledMaxDelta.Y
			
			return if IsXBelow and IsSmallestDeltaAbove then true else IsSmallestAbove and IsSmallestDeltaAbove
		end
	end
})