local function _(Frame): boolean
	local AbsoluteSize = Frame.AbsoluteSize
	
	return AbsoluteSize.X > 0 and AbsoluteSize.Y > 0
end

local _ = function(p1): boolean
	local AbsoluteWindowSize = p1.AbsoluteWindowSize
	
	return AbsoluteWindowSize.X > 0 and AbsoluteWindowSize.Y > 0
end

return function(Frame)
	local Gui = Frame
	while Gui ~= nil and not Gui:IsA("LayerCollector") do
		if Gui:IsA("GuiObject") and not Gui.Visible then
			return Gui, "Visible"
		end
		Gui = Gui.Parent
	end
	local AbsoluteSize = Frame.AbsoluteSize
	
	if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
		return Frame, "AbsoluteSize"
	end
	local ScrollingFrame = Frame
	local Frame1 = nil
	while ScrollingFrame ~= nil and not ScrollingFrame:IsA("LayerCollector") do
		if ScrollingFrame:IsA("ScrollingFrame") then
			Frame1 = ScrollingFrame
			local AbsoluteSize1 = Frame1.AbsoluteSize
			
			if AbsoluteSize1.X <= 0 or AbsoluteSize1.Y <= 0 then
				return Frame1, "AbsoluteSize"
			end
			local AbsoluteWindowSize = Frame1.AbsoluteWindowSize
			
			if AbsoluteWindowSize.X <= 0 or AbsoluteWindowSize.Y <= 0 then
				return Frame1, "AbsoluteWindowSize"
			end
		end
		ScrollingFrame = ScrollingFrame.Parent
	end
	return nil, nil
end