local Parent = script:FindFirstAncestor("ProfilePeek").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col padding-medium data-testid=ProfilePeekView"
	}, {
		Summary = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-wrap text-align-x-left text-body-large content-emphasis",
			Text = UseViewModelModule(ViewModel)(ViewModel.summary)
		})
	})
end