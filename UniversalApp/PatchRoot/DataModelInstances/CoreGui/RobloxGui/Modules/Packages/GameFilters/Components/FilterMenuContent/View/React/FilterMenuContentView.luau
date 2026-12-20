local Parent = script:FindFirstAncestor("GameFilters").Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local Badge = FoundationModule.Badge
local BadgeVariant = FoundationModule.Enums.BadgeVariant
local Button = FoundationModule.Button
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconButton = FoundationModule.IconButton
local IconSize = FoundationModule.Enums.IconSize
local RadioGroup = FoundationModule.RadioGroup
local Text = FoundationModule.Text
local View = FoundationModule.View
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens

local function renderOption(p1, LayoutOrder, IsOptionIdMatch, p2)
	-- upvalues: TypedReactModule (copy), RadioGroup (copy), View (copy), Text (copy), Badge (copy), BadgeVariant (copy)
	local IsNotOptionContextTagMatch: boolean = p1.optionContextTag ~= nil and p1.optionContextTag ~= ""
	
	return TypedReactModule.createElement(RadioGroup.Item, {
		value = p1.optionId,
		LayoutOrder = LayoutOrder,
		label = TypedReactModule.createElement(View, {
			tag = "size-0 auto-xy row gap-medium flex-between align-y-center fill"
		}, {
			OptionItem = TypedReactModule.createElement(Text, {
				tag = "auto-xy size-0 text-title-medium text-truncate-split text-align-x-left text-align-y-center shrink text-wrap",
				LayoutOrder = 1,
				Text = p1.optionDisplayName,
				textStyle = if IsOptionIdMatch then p2.Color.Content.Emphasis else p2.Color.Content.Default
			}, {
				SizeConstraint = TypedReactModule.createElement("UISizeConstraint", { MaxSize = Vector2.new(p2.Size.Size_3000 * 3, 1e999) })
			}),
			ContextTag = if IsNotOptionContextTagMatch then TypedReactModule.createElement(View, { tag = "auto-xy size-0", LayoutOrder = 2 }, {
				Badge = TypedReactModule.createElement(Badge, {
					variant = BadgeVariant.Neutral,
					text = p1.optionContextTag
				}),
				SizeConstraint = TypedReactModule.createElement("UISizeConstraint", { MaxSize = Vector2.new(p2.Size.Size_3000, 1e999) })
			}) else nil
		})
	})
end

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseTokensFunction (copy), renderOption (copy), TypedReactModule (copy), RadioGroup (copy), View (copy), Text (copy), IconButton (copy), IconSize (copy), Button (copy), ButtonVariant (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseTokensResult = UseTokensFunction()
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.selectedOptionId)
	local t = {}
	
	for i, value in UseViewModelModuleResult(ViewModel.options) do
		t[`Option{i}`] = renderOption(value, i, UseViewModelModuleResultResult == value.optionId, UseTokensResult)
	end
	return TypedReactModule.createElement(View, { tag = "col auto-y", Size = UDim2.fromScale(1, 0) }, {
		Header = TypedReactModule.createElement(View, {
			tag = "row size-full-0 auto-y align-y-center flex-between padding-y-medium padding-x-xxlarge",
			LayoutOrder = 1
		}, {
			Title = TypedReactModule.createElement(Text, {
				tag = "auto-xy shrink text-heading-small content-emphasis text-align-x-left text-align-y-center text-wrap",
				LayoutOrder = 1,
				Text = UseViewModelModuleResult(ViewModel.title)
			}),
			CloseButton = if UseViewModelModuleResult(ViewModel.showCloseButton) then TypedReactModule.createElement(IconButton, {
				LayoutOrder = 2,
				icon = "icons/navigation/close",
				size = IconSize.Small,
				onActivated = ViewModel.onClose
			}) else nil
		}),
		Options = TypedReactModule.createElement(View, {
			tag = "size-full-0 auto-y padding-y-medium padding-x-xxlarge",
			LayoutOrder = 2
		}, {
			Group = TypedReactModule.createElement(RadioGroup.Root, {
				value = UseViewModelModuleResultResult,
				onValueChanged = ViewModel.onSelectedOptionChanged
			}, t)
		}),
		ActionBar = TypedReactModule.createElement(View, {
			tag = "size-full-0 auto-y padding-xxlarge",
			LayoutOrder = 3
		}, {
			ApplyButton = TypedReactModule.createElement(Button, {
				variant = ButtonVariant.Emphasis,
				text = UseViewModelModuleResult(ViewModel.applyText),
				isDisabled = not UseViewModelModuleResult(ViewModel.isApplyEnabled),
				onActivated = ViewModel.onApply,
				fillBehavior = FoundationModule.Enums.FillBehavior.Fill
			})
		})
	})
end