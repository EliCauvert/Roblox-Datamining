local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		testId = "ShellFoundationContainer.SubTabs",
		Size = UDim2.fromScale(1, 1)
	}, {
		Tabs = TypedReactModule.createElement(FoundationModule.Tabs, {
			testId = "--view-switcher",
			tabs = UseViewModelModuleResult(ViewModel.tabs),
			activeTabId = UseViewModelModuleResult(ViewModel.activeId),
			onActivated = ViewModel.onActivated,
			size = FoundationModule.Enums.InputSize.Medium,
			fillBehavior = FoundationModule.Enums.FillBehavior[UseViewModelModuleResult(ViewModel.fillBehavior)]
		})
	})
end