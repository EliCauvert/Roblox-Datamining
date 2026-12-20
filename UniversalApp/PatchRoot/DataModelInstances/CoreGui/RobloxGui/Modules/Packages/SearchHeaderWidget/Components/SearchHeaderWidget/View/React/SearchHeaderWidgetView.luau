local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SearchHeaderWidgetButtonModule = require(script.Parent.SearchHeaderWidgetButton)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), SearchHeaderWidgetButtonModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.isWide)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.text)
	
	return if UseViewModelModuleResultResult then TypedReactModule.createElement(FoundationModule.SearchInput, {
		testId = "--topbar-search-input",
		text = UseViewModelModuleResultResult1,
		onChanged = ViewModel.onTextChanged,
		onFocusGained = ViewModel.onFocusGained,
		shape = FoundationModule.Enums.SearchInputShape.Pill,
		size = FoundationModule.Enums.InputSize.Medium,
		width = UDim.new(1, 0)
	}) else TypedReactModule.createElement(SearchHeaderWidgetButtonModule, { onActivated = ViewModel.onActivated })
end