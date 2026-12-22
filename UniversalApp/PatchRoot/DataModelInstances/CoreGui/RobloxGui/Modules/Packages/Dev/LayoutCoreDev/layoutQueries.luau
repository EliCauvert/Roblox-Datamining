local CollectionService = game:GetService("CollectionService")

return {
	findNamed = function(Object, ChildName)
		return Object:FindFirstChild(ChildName, true)
	end,
	findScrollBody = function(Object)
		for _, ScrollingFrame in Object:GetDescendants() do
			if ScrollingFrame:IsA("ScrollingFrame") then
				return ScrollingFrame
			end
		end
		return nil
	end,
	scrollToEnd = function(ScrollFrame)
		ScrollFrame.CanvasPosition = Vector2.new(0, (math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y)))
	end,
	scrollReach = function(Frame: Frame)
		local Largest = 0
		
		for _, Gui in Frame:GetDescendants() do
			if Gui:IsA("GuiObject") and Gui.Visible then
				Largest = math.max(Largest, Gui.AbsolutePosition.Y + Gui.AbsoluteSize.Y)
			end
		end
		return {
			isCanvasCoveringContent = Largest - (Frame.AbsolutePosition.Y - Frame.CanvasPosition.Y) <= Frame.AbsoluteCanvasSize.Y + 1,
			isEndInWindow = Largest <= Frame.AbsolutePosition.Y + Frame.AbsoluteWindowSize.Y + 1
		}
	end,
	testIdEndingWith = function(Object, Segment)
		-- upvalues: CollectionService (copy)
		for _, Gui in Object:GetDescendants() do
			if Gui:IsA("GuiObject") then
				for _, tag in CollectionService:GetTags(Gui) do
					if string.sub(tag, 1, 12) == "data-testid=" and string.sub(tag, -#Segment) == Segment then
						return Gui
					end
				end
			end
		end
		return nil
	end
}