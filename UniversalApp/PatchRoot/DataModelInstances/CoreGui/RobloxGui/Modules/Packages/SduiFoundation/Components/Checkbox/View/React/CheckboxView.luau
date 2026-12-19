local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local _ = Components.Checkbox
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.inputs)
	
	return TypedReactModule.createElement(FoundationModule.Checkbox, {
		label = UseViewModelModuleResultResult.label or "",
		hint = UseViewModelModuleResultResult.hint,
		isChecked = UseViewModelModuleResult(ViewModel.isChecked),
		isIndeterminate = UseViewModelModuleResultResult.isIndeterminate,
		isDisabled = UseViewModelModuleResultResult.isDisabled,
		onActivated = ViewModel.onToggle,
		size = UseViewModelModuleResultResult.size,
		placement = UseViewModelModuleResultResult.placement,
		AnchorPoint = UseViewModelModuleResultResult.anchorPoint,
		Position = UseViewModelModuleResultResult.position,
		LayoutOrder = UseViewModelModuleResultResult.layoutOrder,
		ZIndex = UseViewModelModuleResultResult.zIndex,
		Selectable = UseViewModelModuleResultResult.selectable,
		testId = UseViewModelModuleResultResult.testId or "--sdui-checkbox"
	})
end