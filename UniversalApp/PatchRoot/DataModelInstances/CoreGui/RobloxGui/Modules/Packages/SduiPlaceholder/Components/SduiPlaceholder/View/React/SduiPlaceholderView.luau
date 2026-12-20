local Parent = script:FindFirstAncestor("Components").Parent.Parent
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), TypedReactModule (copy)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local BackgroundStyle = p1.backgroundStyle or UseTokensResult.Color.Surface.Surface_200
	local CornerRadius = p1.cornerRadius or UDim.new(0, UseTokensResult.Radius.Medium)
	local IsOffsetAbove: boolean = CornerRadius.Offset > 0 or CornerRadius.Scale > 0
	
	return TypedReactModule.createElement("Frame", {
		AnchorPoint = p1.anchorPoint,
		AutomaticSize = p1.automaticSize,
		BackgroundColor3 = BackgroundStyle.Color3,
		BackgroundTransparency = p1.transparencyBinding or 0,
		BorderSizePixel = 0,
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		Size = p1.size or UDim2.fromScale(1, 0),
		ZIndex = p1.zIndex,
		[TypedReactModule.Tag] = if p1.testId then `data-testid={p1.testId}` else nil
	}, {
		Corner = if IsOffsetAbove then TypedReactModule.createElement("UICorner", { CornerRadius = CornerRadius }) else nil
	})
end)