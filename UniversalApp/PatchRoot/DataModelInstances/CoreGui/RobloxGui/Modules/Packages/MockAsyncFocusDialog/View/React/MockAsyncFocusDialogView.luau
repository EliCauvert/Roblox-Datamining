local Parent = script:FindFirstAncestor("MockAsyncFocusDialog").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium data-testid=MockAsyncFocusDialogView"
	}, {
		Blurb = TypedReactModule.createElement(FoundationModule.Text, {
			Text = "Async focus Dialog: its only action arrives 2 s after it opens. Until then the close X is the only selectable control and takes the selection. When the action arrives the X is hidden while gamepad input is the last input (a mouse brings it back) and the selection moves to the action, but only if you have not moved it.",
			tag = "size-full-0 auto-y text-body-medium content-default data-testid=MockAsyncFocusDialogBlurb",
			TextWrapped = true,
			LayoutOrder = 1,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		Actions = if UseViewModelModuleResult(ViewModel.actionReady) then TypedReactModule.createElement(FoundationModule.Dialog.Actions, {
			LayoutOrder = 2,
			actions = UseViewModelModuleResult(ViewModel.closeActions)
		}) else nil
	})
end