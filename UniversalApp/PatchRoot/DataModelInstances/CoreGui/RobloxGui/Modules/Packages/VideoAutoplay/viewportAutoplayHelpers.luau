local VideoAutoplayTagsModule = require(script.Parent.VideoAutoplayTags)

return table.freeze({
	getReadingOrderOffset = function(p1, p2, p3)
		return (p1 - p3.left) / p3.width * p2
	end,
	getReadingOrderPosition = function(p1, p2, p3, p4)
		return p1 + (p2 - p4.left) / p4.width * p3
	end,
	findGridCell = function(Gui, Gui1)
		-- upvalues: VideoAutoplayTagsModule (copy)
		local Gui2 = Gui
		while Gui2 and Gui2 ~= Gui1 do
			if Gui2:IsA("GuiObject") and Gui2:HasTag(VideoAutoplayTagsModule.gridCellTag) then
				return Gui2
			end
			Gui2 = Gui2.Parent
		end
		return nil
	end,
	getTopRowReadingOrderPositions = function(Frame: Frame, p1)
		-- upvalues: VideoAutoplayTagsModule (copy)
		local Attribute: number = Frame:GetAttribute(VideoAutoplayTagsModule.colSpanAttribute)
		local Attribute1 = Frame:GetAttribute(VideoAutoplayTagsModule.cellHorizontalPaddingAttribute)
		
		if typeof(Attribute) ~= "number" or Attribute < 2 or typeof(Attribute1) ~= "number" then
			return nil
		end
		local Floored = math.floor(Attribute)
		local Y = Frame.AbsoluteSize.Y
		local NewX = Frame.AbsoluteSize.X + Attribute1
		local Y1 = Frame.AbsolutePosition.Y
		local t = {}
		
		for i = 0, Floored - 1 do
			local NewX1 = Frame.AbsolutePosition.X + i * NewX
			t[i + 1] = {
				absoluteX = NewX1,
				readingOrderPosition = Y1 + (NewX1 - p1.left) / p1.width * Y
			}
		end
		return t
	end
})