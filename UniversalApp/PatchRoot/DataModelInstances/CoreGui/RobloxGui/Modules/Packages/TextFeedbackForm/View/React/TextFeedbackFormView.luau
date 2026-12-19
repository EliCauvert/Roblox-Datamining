local Parent = script:FindFirstAncestor("TextFeedbackForm").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.dialogText)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-xlarge data-testid=TextFeedbackFormView"
	}, {
		Title = TypedReactModule.createElement(FoundationModule.Dialog.Title, {
			LayoutOrder = 1,
			text = UseViewModelModuleResult(ViewModel.dialogTitle)
		}),
		Text = if UseViewModelModuleResultResult == nil then nil else TypedReactModule.createElement(FoundationModule.Dialog.Text, { LayoutOrder = 2, Text = UseViewModelModuleResultResult }),
		TextResponse = TypedReactModule.createElement(FoundationModule.TextArea, {
			label = "",
			LayoutOrder = 3,
			testId = "TextFeedbackFormTextResponse",
			width = UDim.new(1, 0),
			text = UseViewModelModuleResult(ViewModel.textResponse),
			placeholder = UseViewModelModuleResult(ViewModel.placeholderText),
			onChanged = ViewModel.onTextResponseChanged,
			ref = p1.defaultFocusRef
		}),
		Actions = TypedReactModule.createElement(FoundationModule.Dialog.Actions, {
			LayoutOrder = 4,
			actions = UseViewModelModuleResult(ViewModel.actions)
		})
	})
end