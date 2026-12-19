local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), TypedReactModule (copy)
	local Default = TypedFoundationHooksReactModule.useTokens().Color.Stroke.Default
	
	return TypedReactModule.createElement("Frame", {
		Size = p1.size or UDim2.new(1, 0, 0, 1),
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		AnchorPoint = p1.anchorPoint,
		BackgroundColor3 = p1.backgroundColor3 or Default.Color3,
		BackgroundTransparency = Default.Transparency,
		BorderSizePixel = 0,
		[TypedReactModule.Tag] = "data-testid=--sdui-divider"
	})
end)