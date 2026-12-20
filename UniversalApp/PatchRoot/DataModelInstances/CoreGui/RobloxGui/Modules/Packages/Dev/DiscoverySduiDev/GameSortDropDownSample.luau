local Parent = script:FindFirstAncestor("DiscoverySduiDev").Parent.Parent
local _ = Parent.DiscoverySdui.Components.GameSortDropDown
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		estimatedListHeight = ConstantGetterModule(36),
		items = ConstantGetterModule({
			{ id = "popular", text = "Popular" },
			{ id = "top-rated", text = "Top rated" },
			{ id = "new", text = "New" }
		}),
		selectedSortId = ConstantGetterModule("popular"),
		shouldUsePeekView = ConstantGetterModule(false),
		selectedSortText = ConstantGetterModule("Popular"),
		isSheetOpen = ConstantGetterModule(false),
		width = ConstantGetterModule(nil),
		maxHeight = ConstantGetterModule(360),
		instanceKey = ConstantGetterModule(1),
		onMenuScroller = function(_) end,
		onControlRef = function(_) end,
		onItemChanged = function(_) end,
		onOpenSheetMenu = function() end
	}
end