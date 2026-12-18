local Parent = script:FindFirstAncestor("BuildUI").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ChatDensityContextModule = require(script.Parent.ChatDensityContext)
local Checkbox = FoundationModule.Checkbox
local Composer = FoundationModule.Composer
local Divider = FoundationModule.Divider
local Icon = FoundationModule.Icon
local IconButton = FoundationModule.IconButton
local List = FoundationModule.List
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local IconVariant = FoundationModule.Enums.IconVariant
local InputSize = FoundationModule.Enums.InputSize
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(Frame)
	-- upvalues: UseTokensFunction (copy), ChatDensityContextModule (copy), ReactModule (copy), Checkbox (copy), Icon (copy), IconName (copy), List (copy), View (copy), Divider (copy), IconButton (copy), InputSize (copy), ButtonVariant (copy), Composer (copy), Text (copy), IconVariant (copy)
	local UseTokensResult = UseTokensFunction()
	local UseChatDensityResult = ChatDensityContextModule.useChatDensity()
	local UseChatTypographyTagsResult = ChatDensityContextModule.useChatTypographyTags()
	local IsIsReadOnly = Frame.isReadOnly == true
	local IsSubmitting = Frame.isSubmitting or IsIsReadOnly
	local TestIdPrefix = Frame.testIdPrefix or "ChatUI.AnswerForm"
	local Elements = {}
	
	for LayoutOrder, option in Frame.options do
		Elements[option.id] = ReactModule.createElement(View, {
			tag = "col size-full-0 auto-y radius-medium",
			LayoutOrder = LayoutOrder,
			onActivated = option.onActivated,
			isDisabled = IsSubmitting,
			selection = { Selectable = not IsSubmitting }
		}, {
			Item = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y padding-x-large"
			}, {
				Content = ReactModule.createElement(List.Item, {
					title = option.title,
					description = option.description,
					LayoutOrder = LayoutOrder,
					testId = `{TestIdPrefix}.Option.{option.id}`,
					trailing = if Frame.isMultiSelect then ReactModule.createElement(Checkbox, {
						label = "",
						Selectable = false,
						isChecked = option.isSelected,
						isDisabled = IsSubmitting,
						onActivated = option.onActivated
					}) elseif option.isSelected then ReactModule.createElement(Icon, {
						name = IconName.Check,
						style = UseTokensResult.Color.Content.Emphasis,
						testId = `{TestIdPrefix}.OptionSelected.{option.id}`
					}) else nil
				})
			}),
			Divider = ReactModule.createElement(Divider, {
				LayoutOrder = 2,
				testId = `{TestIdPrefix}.OptionDivider.{option.id}`
			})
		})
	end
	local Element = ReactModule.createElement(IconButton, {
		LayoutOrder = 2,
		icon = IconName.X,
		size = InputSize.Small,
		variant = ButtonVariant.Utility,
		isDisabled = IsIsReadOnly,
		onActivated = Frame.onStop,
		testId = `{TestIdPrefix}.Close`
	})
	local CustomInputName: string = `{TestIdPrefix}.CustomInput`
	local Element1 = if Frame.renderCustomInput == nil then ReactModule.createElement(Composer, {
		LayoutOrder = 1,
		maxLines = 5,
		text = Frame.customTextBinding or Frame.customText,
		placeholder = Frame.customLabel,
		onChanged = Frame.onCustomChanged,
		onReturnPressed = Frame.onForward,
		isDisabled = IsSubmitting,
		width = UDim.new(1, 0),
		density = UseChatDensityResult,
		testId = CustomInputName
	}) else Frame.renderCustomInput({
		LayoutOrder = 1,
		text = Frame.customTextBinding or Frame.customText,
		placeholder = Frame.customLabel,
		onChanged = Frame.onCustomChanged,
		onReturnPressed = Frame.onForward,
		isDisabled = IsSubmitting,
		testId = CustomInputName
	})
	Elements.Custom = if Frame.isCustom then ReactModule.createElement(View, {
		tag = "size-full-0 auto-y",
		LayoutOrder = #Frame.options + 1,
		padding = if Frame.renderCustomInput == nil then {
			top = UDim.new(0, UseTokensResult.Size.Size_150),
			bottom = UDim.new(0, UseTokensResult.Size.Size_150),
			left = UDim.new(0, UseTokensResult.Padding.Large),
			right = UDim.new(0, UseTokensResult.Padding.Large)
		} else {
			top = UDim.new(0, UseTokensResult.Size.Size_150),
			bottom = UDim.new(0, UseTokensResult.Size.Size_150)
		},
		testId = `{TestIdPrefix}.CustomRow`
	}, { Input = Element1 }) else ReactModule.createElement(View, {
		tag = "size-full-0 auto-y padding-large",
		LayoutOrder = #Frame.options + 1,
		onActivated = Frame.onCustomActivated,
		isDisabled = IsSubmitting,
		testId = `{TestIdPrefix}.Custom`
	}, {
		Label = ReactModule.createElement(Text, {
			Text = Frame.customLabel,
			tag = `size-full-0 auto-y text-wrap text-align-x-left {UseChatTypographyTagsResult.body} content-default`
		})
	})
	
	return ReactModule.createElement(View, {
		tag = "col size-full-0 auto-y stroke-standard stroke-default radius-large bg-surface-0",
		LayoutOrder = Frame.LayoutOrder,
		testId = TestIdPrefix
	}, {
		Header = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "row align-y-center gap-small size-full-0 auto-y padding-x-large padding-y-small",
			testId = `{TestIdPrefix}.Header`
		}, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				Text = Frame.title,
				tag = `fill auto-y {UseChatTypographyTagsResult.title} text-wrap text-align-x-left content-emphasis`
			}),
			Close = ReactModule.createElement(View, {
				LayoutOrder = 2,
				Size = UDim2.fromOffset(UseTokensResult.Size.Size_600, UseTokensResult.Size.Size_800),
				testId = `{TestIdPrefix}.CloseSlot`
			}, {
				Button = ReactModule.createElement(View, {
					tag = "position-center-center anchor-center-center",
					Size = UDim2.fromOffset(UseTokensResult.Size.Size_800, UseTokensResult.Size.Size_800)
				}, { Button = Element })
			})
		}),
		HeaderDivider = ReactModule.createElement(Divider, { LayoutOrder = 2 }),
		Body = ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = "col size-full-0 auto-y",
			testId = `{TestIdPrefix}.Body`
		}, {
			Options = ReactModule.createElement(List.Root, {
				LayoutOrder = 1,
				hasDivider = false,
				isContained = { isContained = false, hasMargin = false }
			}, Elements)
		}),
		Error = if Frame.errorText == nil then nil else ReactModule.createElement(Text, {
			LayoutOrder = 4,
			tag = "size-full-0 auto-y padding-x-large text-body-small text-wrap text-align-x-left content-alert",
			Text = Frame.errorText,
			testId = `{TestIdPrefix}.Error`
		}),
		FooterDivider = ReactModule.createElement(Divider, { LayoutOrder = 5 }),
		Footer = ReactModule.createElement(View, {
			LayoutOrder = 6,
			tag = "size-full-1600",
			testId = `{TestIdPrefix}.Actions`
		}, {
			Progress = ReactModule.createElement(Text, {
				Text = Frame.progressText,
				tag = `position-center-center anchor-center-center auto-xy {UseChatTypographyTagsResult.body} content-default`,
				testId = `{TestIdPrefix}.Progress`
			}),
			Back = if Frame.showBack == true and Frame.onBack ~= nil then ReactModule.createElement(IconButton, {
				isCircular = true,
				icon = IconName.ArrowLargeLeft,
				size = InputSize.Small,
				variant = ButtonVariant.Utility,
				Position = UDim2.new(0, Frame.footerInset, 0.5, 0),
				AnchorPoint = Vector2.new(0, 0.5),
				isDisabled = Frame.isBackDisabled == true,
				onActivated = Frame.onBack,
				testId = `{TestIdPrefix}.Back`
			}) else nil,
			Forward = if Frame.showForward then ReactModule.createElement(IconButton, {
				isCircular = true,
				icon = {
					name = IconName.ArrowMediumRight,
					variant = IconVariant.Filled
				},
				size = InputSize.Small,
				variant = if Frame.isForwardDisabled then ButtonVariant.Standard else ButtonVariant.Emphasis,
				Position = UDim2.new(1, -Frame.footerInset, 0.5, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				isDisabled = Frame.isForwardDisabled,
				onActivated = Frame.onForward,
				testId = `{TestIdPrefix}.Forward`
			}) else nil
		})
	})
end