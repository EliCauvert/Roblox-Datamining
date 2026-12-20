return {
	TOLERANCE = 1,
	styled = function(p1, p2)
		return p1:GetStyled(p2)
	end,
	rectOf = function(Frame: Frame): Rect
		return Rect.new(Frame.AbsolutePosition, Frame.AbsolutePosition + Frame.AbsoluteSize)
	end,
	contains = function(p1, p2): boolean
		return p1.Min.X <= p2.Min.X + 1 and (p1.Min.Y <= p2.Min.Y + 1 and p2.Max.X - 1 <= p1.Max.X) and p2.Max.Y - 1 <= p1.Max.Y
	end,
	hasSize = function(Frame: Frame): boolean
		return Frame.AbsoluteSize.X > 0 and Frame.AbsoluteSize.Y > 0
	end,
	paints = function(Object): boolean
		if Object:GetStyled("BackgroundTransparency") < 1 then
			return true
		end
		if (Object:IsA("TextLabel") or Object:IsA("TextButton") or Object:IsA("TextBox")) and Object.Text ~= "" then
			return true
		end
		if (Object:IsA("ImageLabel") or Object:IsA("ImageButton")) and Object.Image ~= "" and Object:GetStyled("ImageTransparency") < 1 then
			return true
		end
		if Object:IsA("ScrollingFrame") or Object:IsA("ViewportFrame") or Object:IsA("VideoFrame") or Object:GetStyled("ClipsDescendants") then
			return true
		end
		for _, tag in Object:GetTags() do
			if string.sub(tag, 1, 7) == "stroke-" and tag ~= "stroke-none" then
				return true
			end
		end
		for _, UIStroke in Object:GetChildren() do
			if UIStroke:IsA("UIStroke") and UIStroke:GetStyled("Enabled") and UIStroke:GetStyled("Thickness") > 0 and UIStroke:GetStyled("Transparency") < 1 then
				return true
			end
		end
		return false
	end
}