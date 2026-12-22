local Parent = script:FindFirstAncestor("MockDialog").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockDialogView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Dialog: a routed transient rendered by Foundation Dialog (Medium) with a backdrop, highest in stacking: it sits above any open Sheet, and one Dialog is open at a time. The title comes from the route header. Back, the backdrop and the close affordance dismiss it. Dialogs opened from the host need no route: host.showDialog(request) draws a data-only confirmation dialog in the page's Screen Context and reports Confirm or Cancel back to the caller; host.showDialog({ route }) shows a Dialog route the same way. A later show replaces the open one, except a gate, which makes it wait. A Snackbar draws above it.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockDialogBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		Result = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockDialogResult",
			TextWrapped = true,
			LayoutOrder = 2,
			Text = "Host dialog result: " .. UseViewModelModuleResult(ViewModel.result),
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		ConfirmHost = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Confirm (host)",
			LayoutOrder = 3,
			onActivated = ViewModel.onConfirmHost
		}),
		OpenAsRoute = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Open as route (host.showDialog)",
			LayoutOrder = 4,
			onActivated = ViewModel.onOpenAsRoute
		}),
		Actions = TypedReactModule.createElement(FoundationModule.Dialog.Actions, {
			LayoutOrder = 5,
			actions = UseViewModelModuleResult(ViewModel.closeActions)
		})
	})
end