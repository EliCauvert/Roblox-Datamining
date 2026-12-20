local Parent = script:FindFirstAncestor("PlayButtonUpsellDialog").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-xlarge data-testid=PlayButtonUpsellDialogView"
	}, {
		Title = TypedReactModule.createElement(FoundationModule.Dialog.Title, {
			LayoutOrder = 1,
			text = UseViewModelModuleResult(ViewModel.titleText)
		}),
		Body = TypedReactModule.createElement(FoundationModule.Text, {
			RichText = true,
			tag = "size-full-0 auto-y text-body-large content-emphasis text-wrap text-align-x-left text-align-y-center",
			LayoutOrder = 2,
			testId = "PlayButtonUpsellDialogBody",
			Text = UseViewModelModuleResult(ViewModel.bodyText),
			onActivated = if UseViewModelModuleResult(ViewModel.hasLink) then ViewModel.onLinkActivated else nil
		}),
		Actions = TypedReactModule.createElement(FoundationModule.Dialog.Actions, {
			LayoutOrder = 3,
			actions = UseViewModelModuleResult(ViewModel.actions)
		})
	})
end