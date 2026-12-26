-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("GenericAbuseReporting").Parent.React)

return (ReactModule.forwardRef(function(Frame: Frame, Ref)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		AutomaticSize = Frame.AutomaticSize or Enum.AutomaticSize.XY,
		BackgroundColor3 = Frame.BackgroundColor3,
		BackgroundTransparency = Frame.BackgroundTransparency or 1,
		LayoutOrder = Frame.LayoutOrder,
		Position = Frame.Position,
		Size = Frame.Size or UDim2.fromScale(1, 1),
		ZIndex = Frame.ZIndex,
		children = Frame.children,
		ref = Ref
	})
end))