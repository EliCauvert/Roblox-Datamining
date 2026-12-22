local Parent = script:FindFirstAncestor("TetheredPopoverDev").Parent.Parent
local _ = Parent.TetheredPopover.Components.TetheredPopover
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

local function noop() end

return function()
	-- upvalues: ConstantGetterModule (copy), noop (copy)
	return {
		isOpen = ConstantGetterModule(true),
		onToggle = noop,
		onClose = noop,
		onTetheredRef = function(_) end
	}
end