local Parent = script:FindFirstAncestor("MockGameInvite").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockGameInviteView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Game Invite (mock): a dismissible transient Dialog route, opened with host.showDialog({ route = \"MockGameInvite\", routeParameters }) from the page that asked, so it belongs to that page's Screen Context (Screen Switching closes it). Back, the backdrop, the close affordance and Close dismiss it. The real content, openers, analytics and special behaviors (ignore while open, Backspace close) are the feature port GI1.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockGameInviteBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		Actions = TypedReactModule.createElement(FoundationModule.Dialog.Actions, {
			LayoutOrder = 2,
			actions = UseViewModelModule(ViewModel)(ViewModel.closeActions)
		})
	})
end