local Parent = script:FindFirstAncestor("GameFilterMenuDev").Parent.Parent
local _ = Parent.GameFilterMenu
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

local function noop() end

return function()
	-- upvalues: ConstantGetterModule (copy), noop (copy)
	return {
		menu = ConstantGetterModule({
			title = ConstantGetterModule("Filter by"),
			options = ConstantGetterModule({
				{
					optionId = "all",
					optionDisplayName = "All ratings",
					optionContextTag = nil
				},
				{
					optionId = "everyone",
					optionDisplayName = "Everyone",
					optionContextTag = nil
				},
				{
					optionId = "teen",
					optionDisplayName = "Teen and up",
					optionContextTag = nil
				}
			}),
			selectedOptionId = ConstantGetterModule("all"),
			isApplyEnabled = ConstantGetterModule(true),
			applyText = ConstantGetterModule("Apply"),
			showCloseButton = ConstantGetterModule(true),
			onSelectedOptionChanged = function(_) end,
			onApply = noop,
			onClose = noop
		})
	}
end