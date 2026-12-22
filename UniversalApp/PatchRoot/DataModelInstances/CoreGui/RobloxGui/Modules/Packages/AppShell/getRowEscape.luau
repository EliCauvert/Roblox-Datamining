return function(Frame: Frame, Frames, p1): boolean
	local Y = Frame.AbsolutePosition.Y
	local NewY = Y + Frame.AbsoluteSize.Y
	local X: number = Frame.AbsolutePosition.X
	
	for _, frame in Frames do
		if frame ~= Frame and frame:IsA("GuiObject") and frame.Selectable and frame.Visible then
			local X1 = frame.AbsolutePosition.X
			local Y1 = frame.AbsolutePosition.Y
			
			if Y < Y1 + frame.AbsoluteSize.Y and NewY > Y1 and (if p1 == "right" then X + 2 < X1 else X1 < X - 2) then
				return false
			end
		end
	end
	return true
end