return function(Object)
	for _, Gui in Object:GetDescendants() do
		if Gui:IsA("GuiObject") and Gui.Visible and Gui.AbsoluteSize.X == 0 then
			Gui.Size = UDim2.fromOffset(100, 30)
		end
	end
end