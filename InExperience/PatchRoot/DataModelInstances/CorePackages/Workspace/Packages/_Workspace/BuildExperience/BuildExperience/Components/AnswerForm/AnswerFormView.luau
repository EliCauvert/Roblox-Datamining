-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Composer = require(Parent.AppBlox).Composer
local List = FoundationModule.List
local View = FoundationModule.View
local Text = FoundationModule.Text
local Divider = FoundationModule.Divider
local IconButton = FoundationModule.IconButton

return function(Frame)
	-- upvalues: FoundationModule (copy), ReactModule (copy), List (copy), View (copy), Divider (copy), IconButton (copy), Composer (copy), Text (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local IsIsReadOnly = Frame.isReadOnly == true
	local IsSubmitting = Frame.isSubmitting or IsIsReadOnly
	local Elements = {}
	
	for LayoutOrder, Option in Frame.options do
		local Element = if Frame.isMultiSelect then ReactModule.createElement(FoundationModule.Checkbox, {
			label = "",
			Selectable = false,
			isChecked = Option.isSelected,
			isDisabled = IsSubmitting,
			onActivated = Option.onActivated
		}) elseif Option.isSelected then ReactModule.createElement(FoundationModule.Icon, {
			name = FoundationModule.Enums.IconName.Check,
			style = UseTokensResult.Color.Content.Emphasis,
			testId = `AnswerForm.OptionSelected.{Option.id}`
		}) else nil
		local Element1 = ReactModule.createElement(List.Item, {
			title = Option.title,
			description = Option.description,
			LayoutOrder = LayoutOrder,
			testId = `AnswerForm.Option.{Option.id}`,
			trailing = Element
		})
		Elements[Option.id] = ReactModule.createElement(View, {
			tag = "col size-full-0 auto-y radius-medium",
			LayoutOrder = LayoutOrder,
			onActivated = Option.onActivated,
			isDisabled = IsSubmitting,
			selection = { Selectable = not IsSubmitting }
		}, {
			Item = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y padding-x-large"
			}, Element1),
			Divider = ReactModule.createElement(Divider, {
				LayoutOrder = 2,
				testId = `AnswerForm.OptionDivider.{Option.id}`
			})
		})
	end
	local Element = ReactModule.createElement(IconButton, {
		LayoutOrder = 2,
		testId = "AnswerForm.Close",
		icon = FoundationModule.Enums.IconName.X,
		size = FoundationModule.Enums.InputSize.Small,
		variant = FoundationModule.Enums.ButtonVariant.Utility,
		isDisabled = IsIsReadOnly,
		onActivated = Frame.onStop
	})
	local Element2 = ReactModule.createElement(Composer, {
		LayoutOrder = 1,
		label = "",
		placeholder = "",
		maxLines = 5,
		testId = "AnswerForm.CustomInput",
		text = Frame.customTextBinding or Frame.customText,
		onChanged = Frame.onCustomChanged,
		isDisabled = IsSubmitting,
		width = UDim.new(1, 0),
		size = FoundationModule.Enums.InputSize.Medium,
		variant = FoundationModule.Enums.InputVariant.Utility
	})
	Elements.Custom = if Frame.isCustom then ReactModule.createElement(View, {
		tag = "size-full-0 auto-y",
		testId = "AnswerForm.CustomRow",
		LayoutOrder = #Frame.options + 1,
		padding = {
			top = UDim.new(0, UseTokensResult.Size.Size_150),
			bottom = UDim.new(0, UseTokensResult.Size.Size_150)
		}
	}, { Input = Element2 }) else ReactModule.createElement(View, {
		tag = "size-full-0 auto-y padding-large",
		testId = "AnswerForm.Custom",
		LayoutOrder = #Frame.options + 1,
		onActivated = Frame.onCustomActivated,
		isDisabled = IsSubmitting
	}, {
		Label = ReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-wrap text-align-x-left text-body-medium content-default",
			Text = Frame.customLabel
		})
	})
	
	return ReactModule.createElement(View, {
		tag = "col size-full-0 auto-y stroke-standard stroke-default radius-large bg-surface-0",
		testId = "AnswerForm",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Header = ReactModule.createElement(View, {
			LayoutOrder = 1,
			testId = "AnswerForm.Header",
			tag = "row align-y-center gap-small size-full-0 auto-y padding-x-large padding-y-small"
		}, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "fill auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
				Text = Frame.title
			}),
			Close = ReactModule.createElement(View, {
				LayoutOrder = 2,
				testId = "AnswerForm.CloseSlot",
				Size = UDim2.fromOffset(UseTokensResult.Size.Size_600, UseTokensResult.Size.Size_800)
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
			testId = "AnswerForm.Body"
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
			testId = "AnswerForm.Error",
			Text = Frame.errorText
		}),
		FooterDivider = ReactModule.createElement(Divider, { LayoutOrder = 5 }),
		Footer = ReactModule.createElement(View, {
			LayoutOrder = 6,
			testId = "AnswerForm.Actions",
			tag = "size-full-1600"
		}, {
			Progress = ReactModule.createElement(Text, {
				tag = "position-center-center anchor-center-center auto-xy text-body-medium content-default",
				Text = Frame.progressText
			}),
			Back = if Frame.showBack then ReactModule.createElement(IconButton, {
				isCircular = true,
				testId = "AnswerForm.Back",
				icon = FoundationModule.Enums.IconName.ArrowLargeLeft,
				size = FoundationModule.Enums.InputSize.Small,
				variant = FoundationModule.Enums.ButtonVariant.Utility,
				Position = UDim2.new(0, Frame.footerInset, 0.5, 0),
				AnchorPoint = Vector2.new(0, 0.5),
				isDisabled = Frame.isBackDisabled,
				onActivated = Frame.onBack
			}) else nil,
			Forward = if Frame.showForward then ReactModule.createElement(IconButton, {
				isCircular = true,
				testId = "AnswerForm.Forward",
				icon = {
					name = FoundationModule.Enums.IconName.ArrowMediumRight,
					variant = FoundationModule.Enums.IconVariant.Filled
				},
				size = FoundationModule.Enums.InputSize.Small,
				variant = if Frame.isForwardDisabled then FoundationModule.Enums.ButtonVariant.Standard else FoundationModule.Enums.ButtonVariant.Emphasis,
				Position = UDim2.new(1, -Frame.footerInset, 0.5, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				isDisabled = Frame.isForwardDisabled,
				onActivated = Frame.onForward
			}) else nil
		})
	})
end