local ReactModule = require(script.Parent.Parent.Parent.Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		ZIndex = p1.ZIndex,
		ref = p1.holeRef
	}, {
		Thumbnail = ReactModule.createElement("ImageLabel", {
			BackgroundTransparency = 1,
			Image = if typeof(p1.thumbnail) == "string" then p1.thumbnail else nil,
			ImageContent = if typeof(p1.thumbnail) == "Content" then p1.thumbnail else nil,
			ScaleType = Enum.ScaleType.Fit,
			Size = UDim2.fromScale(1, 1),
			Visible = not p1.isBuilt
		})
	})
end