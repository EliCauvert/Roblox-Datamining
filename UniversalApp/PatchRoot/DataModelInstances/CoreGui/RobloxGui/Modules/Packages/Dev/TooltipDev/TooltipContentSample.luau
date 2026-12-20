local Parent = script:FindFirstAncestor("TooltipDev").Parent.Parent
local _ = Parent.Tooltip.Components.TooltipContent
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		content = ConstantGetterModule({
			title = "Robux",
			text = "Robux is the currency used to buy items and upgrades in experiences.",
			mode = "hover",
			onClose = function() end,
			controller = {
				isOpen = ConstantGetterModule(true),
				ref = function() end
			}
		}),
		mode = ConstantGetterModule("hover"),
		contentWidth = ConstantGetterModule(200),
		onClose = function() end,
		onTetheredRef = function() end
	}
end