local Parent = script:FindFirstAncestor("MockNavigationDrawer").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local Elements = {}
	
	for LayoutOrder, value in UseViewModelModule(ViewModel)(ViewModel.items) do
		Elements[value.name] = TypedReactModule.createElement(FoundationModule.Button, {
			text = value.label,
			LayoutOrder = LayoutOrder,
			onActivated = function()
				-- upvalues: ViewModel (copy), value (copy)
				ViewModel.onOpen(value.name)
			end
		})
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium padding-medium data-testid=MockNavigationDrawerView"
	}, Elements)
end