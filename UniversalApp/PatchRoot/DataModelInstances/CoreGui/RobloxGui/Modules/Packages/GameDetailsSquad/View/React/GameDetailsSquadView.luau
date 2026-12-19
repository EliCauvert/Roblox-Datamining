local Parent = script:FindFirstAncestor("GameDetailsSquad").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local Elements = {}
	
	for LayoutOrder, value in UseViewModelModule(ViewModel)(ViewModel.items) do
		Elements[value.id] = TypedReactModule.createElement(FoundationModule.List.Item, {
			input = "None",
			title = value.text,
			LayoutOrder = LayoutOrder,
			onActivated = function()
				-- upvalues: ViewModel (copy), value (copy)
				ViewModel.onItemActivated(value.id)
			end
		})
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y data-testid=GameDetailsSquadView"
	}, {
		Menu = TypedReactModule.createElement(FoundationModule.List.Root, { hasDivider = false }, Elements)
	})
end