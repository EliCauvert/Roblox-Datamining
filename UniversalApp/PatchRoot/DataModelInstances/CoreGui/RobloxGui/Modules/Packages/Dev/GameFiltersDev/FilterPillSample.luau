local Parent = script:FindFirstAncestor("GameFiltersDev").Parent.Parent
local _ = Parent.GameFilters.Components.FilterPill
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		text = ConstantGetterModule("All"),
		isHighlighted = ConstantGetterModule(false),
		shouldUsePeekView = ConstantGetterModule(false),
		dropdownItems = ConstantGetterModule({
			{ id = "all", text = "All" },
			{ id = "teen", text = "9+" },
			{ id = "mature", text = "13+" }
		}),
		dropdownValue = ConstantGetterModule("all"),
		dropdownMaxHeight = ConstantGetterModule(360),
		onDropdownItemChanged = function(_) end,
		instanceKey = ConstantGetterModule(1),
		onMenuScroller = function(_) end,
		onDropdownRef = function(_) end,
		onChipRef = function(_) end,
		impressionStamp = ConstantGetterModule(nil),
		impressionIndex = ConstantGetterModule(1),
		onOpenSheetMenu = function() end
	}
end