local Parent = script:FindFirstAncestor("TooltipDev").Parent.Parent
local _ = Parent.Tooltip.Components.Tooltip
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local TooltipContentSampleModule = require(script.Parent.TooltipContentSample)

return function()
	-- upvalues: ConstantGetterModule (copy), TooltipContentSampleModule (copy)
	return {
		content = ConstantGetterModule((TooltipContentSampleModule())),
		isOpen = ConstantGetterModule(true),
		anchorRef = ConstantGetterModule(nil),
		inputs = ConstantGetterModule({ title = "" }),
		onAnchorRef = function() end,
		onToggle = function() end,
		onHover = function() end
	}
end