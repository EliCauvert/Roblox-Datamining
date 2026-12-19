local TypedReactModule = require(script:FindFirstAncestor("SduiRenderer").Parent.TypedReact.TypedReact)

return function(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(0, 100, 0, 100)
	})
end