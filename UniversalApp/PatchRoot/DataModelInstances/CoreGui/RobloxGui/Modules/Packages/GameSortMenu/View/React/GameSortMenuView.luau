local Parent = script:FindFirstAncestor("GameSortMenu").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local RadioGroup = FoundationModule.RadioGroup
local Text = FoundationModule.Text
local View = FoundationModule.View
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseTokensFunction (copy), TypedReactModule (copy), RadioGroup (copy), Text (copy), View (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseTokensResult = UseTokensFunction()
	local Elements = {}
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.selectedSortId)
	
	for LayoutOrder, value in UseViewModelModuleResult(ViewModel.items) do
		Elements[`Sort{LayoutOrder}`] = TypedReactModule.createElement(RadioGroup.Item, {
			value = value.id,
			LayoutOrder = LayoutOrder,
			label = TypedReactModule.createElement(Text, {
				tag = "auto-xy size-0 text-title-medium text-truncate-split text-align-x-left text-align-y-center shrink text-wrap",
				Text = value.text,
				textStyle = if UseViewModelModuleResultResult == value.id then UseTokensResult.Color.Content.Emphasis else UseTokensResult.Color.Content.Default
			})
		})
	end
	return TypedReactModule.createElement(View, {
		tag = "size-full-0 auto-y padding-y-medium padding-x-xxlarge data-testid=--game-sort-dropdown--menu"
	}, {
		Group = TypedReactModule.createElement(RadioGroup.Root, {
			value = UseViewModelModuleResultResult,
			onValueChanged = ViewModel.onItemChanged
		}, Elements)
	})
end