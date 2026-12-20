local Parent = script:FindFirstAncestor("NotInterestedFeedback").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local Elements = {}
	
	for LayoutOrder, value in UseViewModelModuleResult(ViewModel.items) do
		Elements[value.id] = TypedReactModule.createElement(FoundationModule.Checkbox, {
			label = value.text,
			isChecked = value.isChecked,
			LayoutOrder = LayoutOrder,
			onActivated = function()
				-- upvalues: ViewModel (copy), value (copy)
				ViewModel.onItemToggled(value.id)
			end,
			testId = `NotInterestedFeedbackItem-{value.id}`
		})
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-xlarge data-testid=NotInterestedFeedbackView"
	}, {
		Text = TypedReactModule.createElement(FoundationModule.Dialog.Text, {
			LayoutOrder = 1,
			Text = UseViewModelModuleResult(ViewModel.dialogText)
		}),
		CheckboxList = TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y col gap-medium",
			LayoutOrder = 2
		}, {
			Title = TypedReactModule.createElement(FoundationModule.Text, {
				tag = "size-full-0 auto-y text-title-large content-default text-wrap text-align-x-left",
				LayoutOrder = 0,
				Text = UseViewModelModuleResult(ViewModel.checkboxListTitle)
			}),
			Items = TypedReactModule.createElement(FoundationModule.View, {
				tag = "size-full-0 auto-y col gap-medium",
				LayoutOrder = 1
			}, Elements)
		}),
		TextResponse = if UseViewModelModuleResult(ViewModel.isOtherSelected) then TypedReactModule.createElement(FoundationModule.TextArea, {
			label = "",
			LayoutOrder = 3,
			testId = "NotInterestedFeedbackTextResponse",
			width = UDim.new(1, 0),
			text = UseViewModelModuleResult(ViewModel.textResponse),
			placeholder = UseViewModelModuleResult(ViewModel.placeholderText),
			onChanged = ViewModel.onTextResponseChanged
		}) else nil,
		Actions = TypedReactModule.createElement(FoundationModule.Dialog.Actions, {
			LayoutOrder = 4,
			actions = UseViewModelModuleResult(ViewModel.actions)
		})
	})
end