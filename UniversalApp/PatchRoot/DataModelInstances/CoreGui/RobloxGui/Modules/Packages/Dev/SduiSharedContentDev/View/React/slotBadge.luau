local TypedReactModule = require(script:FindFirstAncestor("SduiSharedContentDev").Parent.Parent.TypedReact.TypedReact)

return function(Name, BackgroundColor3)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		Name = Name,
		Size = UDim2.fromOffset(32, 32),
		BackgroundColor3 = BackgroundColor3
	})
end