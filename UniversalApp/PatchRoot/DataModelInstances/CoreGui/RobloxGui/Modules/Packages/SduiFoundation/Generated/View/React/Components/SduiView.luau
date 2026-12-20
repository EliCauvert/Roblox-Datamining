local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		AnchorPoint = p1.anchorPoint,
		ClipsDescendants = p1.clipsDescendants,
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		Size = p1.size,
		onActivated = p1.onActivated,
		onSecondaryActivated = p1.onSecondaryActivated,
		tag = p1.tag,
		Visible = p1.visible,
		isDisabled = p1.isDisabled,
		selection = if p1.selectable == nil then nil else { Selectable = p1.selectable },
		selectionGroup = p1.selectionGroup,
		Rotation = p1.rotation,
		scale = p1.scale,
		GroupTransparency = p1.groupTransparency,
		backgroundStyle = p1.backgroundStyle,
		cornerRadius = p1.cornerRadius,
		cursor = p1.cursorType,
		aspectRatio = p1.aspectRatio,
		SizeConstraint = p1.sizeConstraint,
		AutomaticSize = p1.automaticSize,
		padding = p1.padding,
		ZIndex = p1.zIndex,
		stateLayer = if p1.stateLayerAffordance == nil then nil else { affordance = p1.stateLayerAffordance },
		ref = p1.containerRef,
		testId = p1.testId
	}, p1.children)
end)