local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseSearchHeaderWidgetViewModelModule = require(Parent.AppChromeContributions.Generated.View.React.useSearchHeaderWidgetViewModel)

return function(p1)
	-- upvalues: Parent (copy), UseSearchHeaderWidgetViewModelModule (copy), TypedReactModule (copy)
	local SearchHeaderWidgetModule = require(Parent.SearchHeaderWidget.Components.SearchHeaderWidget)
	local UseSearchHeaderWidgetViewModelModuleResult = UseSearchHeaderWidgetViewModelModule(p1.widgets.search)
	
	return if UseSearchHeaderWidgetViewModelModuleResult == nil then nil else TypedReactModule.createElement(SearchHeaderWidgetModule.react(), { viewModel = UseSearchHeaderWidgetViewModelModuleResult })
end