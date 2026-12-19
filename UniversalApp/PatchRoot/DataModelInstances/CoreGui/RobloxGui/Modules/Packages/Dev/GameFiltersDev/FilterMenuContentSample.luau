local Parent = script:FindFirstAncestor("GameFiltersDev").Parent.Parent
local _ = Parent.GameFilters.Components.FilterMenuContent
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		title = ConstantGetterModule("Age"),
		options = ConstantGetterModule({
			{ optionId = "all", optionDisplayName = "All" },
			{ optionId = "teen", optionDisplayName = "9+" },
			{ optionId = "mature", optionDisplayName = "13+" }
		}),
		selectedOptionId = ConstantGetterModule("all"),
		isApplyEnabled = ConstantGetterModule(false),
		applyText = ConstantGetterModule("Apply"),
		showCloseButton = ConstantGetterModule(true),
		onSelectedOptionChanged = function(_) end,
		onApply = function() end,
		onClose = function() end
	}
end