local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.Text, {
		AnchorPoint = p1.anchorPoint,
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		Size = p1.size,
		onActivated = p1.onActivated,
		Text = p1.text,
		RichText = p1.richText,
		fontStyle = p1.fontStyle,
		TextTruncate = p1.textTruncate,
		TextXAlignment = p1.textXAlignment,
		TextYAlignment = p1.textYAlignment,
		AutomaticSize = p1.automaticSize,
		tag = p1.tag,
		textStyle = p1.textStyle,
		TextWrapped = p1.textWrapped,
		aspectRatio = p1.aspectRatio,
		backgroundStyle = p1.backgroundStyle,
		cornerRadius = p1.cornerRadius,
		cursor = p1.cursorType,
		isDisabled = p1.isDisabled,
		onSecondaryActivated = p1.onSecondaryActivated,
		padding = p1.padding,
		Rotation = p1.rotation,
		scale = p1.scale,
		selection = if p1.selectable == nil then nil else { Selectable = p1.selectable },
		SizeConstraint = p1.sizeConstraint,
		testId = p1.testId,
		Visible = p1.visible,
		ZIndex = p1.zIndex
	}, p1.children)
end)