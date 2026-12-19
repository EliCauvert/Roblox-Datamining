local Parent = script:FindFirstAncestor("PortPlaceholder").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col data-testid=PortPlaceholderView"
	}, {
		Text = TypedReactModule.createElement(FoundationModule.Dialog.Text, {
			LayoutOrder = 1,
			Text = UseViewModelModule(ViewModel)(ViewModel.surface)
		})
	})
end