local Parent = script:FindFirstAncestor("OverflowMenuDev").Parent.Parent
local _ = Parent.OverflowMenu.Components.OverflowMenu
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

local function noop() end

return function()
	-- upvalues: ConstantGetterModule (copy), noop (copy)
	return {
		isVisible = ConstantGetterModule(true),
		isOpen = ConstantGetterModule(true),
		hasOverflowButton = ConstantGetterModule(true),
		anchorPoint = ConstantGetterModule(nil),
		anchorPosition = ConstantGetterModule(nil),
		zIndex = ConstantGetterModule(nil),
		layoutOrder = ConstantGetterModule(nil),
		buttonIcon = ConstantGetterModule("icons/common/more"),
		buttonIconSize = ConstantGetterModule("Medium"),
		buttonVariant = ConstantGetterModule("Standard"),
		buttonIconBackgroundStyle = ConstantGetterModule(nil),
		buttonTag = ConstantGetterModule(nil),
		isButtonCircular = ConstantGetterModule(true),
		menuWidth = ConstantGetterModule((UDim.new(0, 200))),
		popoverAlign = ConstantGetterModule("End"),
		popoverSide = ConstantGetterModule("Bottom"),
		menuItems = ConstantGetterModule({
			{ id = "share", text = "Share", onActivated = noop },
			{ id = "report", text = "Report", onActivated = noop },
			{ id = "block", text = "Block", onActivated = noop }
		}),
		onToggle = noop,
		onClose = noop,
		onTetheredRef = function(_) end
	}
end