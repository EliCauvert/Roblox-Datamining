local Parent = script:FindFirstAncestor("SearchHeaderWidgetDev").Parent.Parent
local _ = Parent.SearchHeaderWidget.Components.SearchHeaderWidget
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

local function noop() end

return function()
	-- upvalues: ConstantGetterModule (copy), noop (copy)
	return {
		isWide = ConstantGetterModule(false),
		text = ConstantGetterModule(""),
		onActivated = noop,
		onFocusGained = noop,
		onTextChanged = function(_) end,
		onFocused = noop
	}
end