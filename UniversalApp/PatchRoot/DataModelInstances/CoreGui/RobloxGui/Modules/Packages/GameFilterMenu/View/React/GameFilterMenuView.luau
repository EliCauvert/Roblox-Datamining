local Parent = script:FindFirstAncestor("GameFilterMenu").Parent
local FilterMenuContentModule = require(Parent.GameFilters.Components.FilterMenuContent)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), FilterMenuContentModule (copy)
	local ViewModel = p1.viewModel
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y data-testid=--game-filter-pill--menu"
	}, {
		Content = TypedReactModule.createElement(FilterMenuContentModule.react(), {
			viewModel = UseViewModelModule(ViewModel)(ViewModel.menu)
		})
	})
end