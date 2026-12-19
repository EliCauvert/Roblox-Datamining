local Parent = script:FindFirstAncestor("MockNonDismissibleDialog").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockNonDismissibleDialogView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Non-dismissible Dialog: an app-wide gate. It is a routed Foundation Dialog without onClose (a gate is app-wide unless its route says otherwise), so it draws no close affordance and its backdrop does nothing; system Back, B and Escape are consumed without dismissing it. It hides the NavigationBar, so bumpers cannot switch tabs under it. Only its owner closes it, here with Continue. It stays open across Screen Switching. A routed Dialog presented while it is open waits and is presented when the gate leaves (Interruptive Queueing). A host.showDialog(request) made now queues behind the gate too, so it is seen after Continue. \"Switch tab in 2 s\" simulates a deep link or an async navigate that lands while the gate is open: the gate stays.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockNonDismissibleDialogBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		PresentAnother = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Present another",
			LayoutOrder = 2,
			onActivated = ViewModel.onPresentAnother
		}),
		PresentRouted = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Present routed Dialog",
			LayoutOrder = 3,
			onActivated = ViewModel.onPresentRouted
		}),
		SwitchTab = TypedReactModule.createElement(FoundationModule.Button, {
			text = "Switch tab in 2 s",
			LayoutOrder = 4,
			onActivated = ViewModel.onSwitchTab
		}),
		Actions = TypedReactModule.createElement(FoundationModule.Dialog.Actions, {
			LayoutOrder = 5,
			actions = UseViewModelModule(ViewModel)(ViewModel.continueActions)
		})
	})
end