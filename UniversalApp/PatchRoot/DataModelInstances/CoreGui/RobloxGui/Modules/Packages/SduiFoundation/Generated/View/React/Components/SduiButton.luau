local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.Button, {
		AnchorPoint = p1.anchorPoint,
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		onActivated = p1.onActivated,
		width = p1.width,
		text = p1.text,
		icon = p1.icon,
		variant = p1.variant,
		cursor = p1.cursorType,
		size = p1.size,
		tag = p1.tag,
		isDisabled = p1.isDisabled,
		isLoading = p1.isLoading,
		Selectable = p1.selectable,
		Visible = p1.visible,
		ZIndex = p1.zIndex,
		inputDelay = p1.inputDelay,
		fillBehavior = p1.fillBehavior,
		ref = p1.buttonRef,
		testId = p1.testId
	})
end)