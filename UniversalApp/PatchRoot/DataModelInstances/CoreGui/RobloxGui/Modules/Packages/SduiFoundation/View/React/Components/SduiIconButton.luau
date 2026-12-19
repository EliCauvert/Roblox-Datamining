local Parent = script:FindFirstAncestor("React").Parent.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local IconButton = require(Parent.Foundation).IconButton

local function v3() end

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), IconButton (copy), v3 (copy)
	return if p1.icon and p1.icon.name then TypedReactModule.createElement(IconButton, {
		icon = p1.icon,
		isCircular = p1.isCircular,
		width = p1.width,
		size = p1.size,
		variant = p1.variant,
		onActivated = p1.onActivated or v3,
		LayoutOrder = p1.layoutOrder,
		AnchorPoint = p1.anchorPoint,
		Position = p1.position,
		Visible = p1.visible,
		ZIndex = p1.zIndex,
		isDisabled = p1.isDisabled,
		testId = p1.testId
	}) else nil
end)