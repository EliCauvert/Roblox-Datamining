local Parent = script:FindFirstAncestor("MockQueuedTransitions").Parent
local FoundationModule = require(Parent.Foundation)
local MarginFixtureModule = require(Parent.MarginFixture.View.React.MarginFixture)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy), MarginFixtureModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockQueuedTransitionsView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Queued Transitions: sequencing of several transient outcomes that one user intent produces. Interruptive Queueing orders blocking outcomes; Ephemeral Queueing orders brief ones such as feedback and notifications. Interruptive: the button below makes one intent call host.showDialog for a non-dismissible gate and then twice for a data-only modal; each waits, first in first out, until the one before it resolves, then shows (one interruptive element at a time). Ephemeral: see Snackbar (host.showSnackbar's queue).",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockQueuedTransitionsBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		MarginFixture = TypedReactModule.createElement(MarginFixtureModule, {
			layoutOrder = 2,
			popover = UseViewModelModuleResult(ViewModel.marginPopover),
			menu = UseViewModelModuleResult(ViewModel.marginMenu)
		}),
		TwoDialogs = TypedReactModule.createElement(FoundationModule.Button, {
			text = "One intent, three dialogs",
			LayoutOrder = 3,
			onActivated = ViewModel.onTwoDialogs
		})
	})
end