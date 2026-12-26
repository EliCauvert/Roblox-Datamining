-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Dropdown = FoundationModule.Dropdown
local TextArea = FoundationModule.TextArea
local Checkbox = FoundationModule.Checkbox
local InputSize = FoundationModule.Enums.InputSize
local InputVariant = FoundationModule.Enums.InputVariant

return function(p1)
	-- upvalues: FoundationModule (copy), ReactModule (copy), View (copy), Text (copy), Dropdown (copy), InputSize (copy), InputVariant (copy), TextArea (copy), Checkbox (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local Labels = p1.labels
	
	return ReactModule.createElement(View, {
		tag = "col gap-medium size-full-0 auto-y",
		LayoutOrder = 1
	}, {
		CategorySection = ReactModule.createElement(View, {
			tag = "col gap-small size-full-0 auto-y",
			LayoutOrder = 1
		}, {
			Label = ReactModule.createElement(Text, {
				tag = "size-0 auto-xy text-title-medium text-wrap text-align-x-left text-align-y-top",
				LayoutOrder = 1,
				Text = Labels.CategoryLabel,
				textStyle = UseTokensResult.Color.Content.Emphasis
			}),
			DropdownBorder = ReactModule.createElement(View, {
				tag = "auto-y radius-medium",
				LayoutOrder = 2,
				Size = UDim2.new(1, -UseTokensResult.Stroke.Standard * 2, 0, 0),
				Position = UDim2.new(0, UseTokensResult.Stroke.Standard, 0, 0),
				stroke = {
					Color = UseTokensResult.Color.Stroke.Default.Color3,
					Thickness = UseTokensResult.Stroke.Standard,
					Transparency = UseTokensResult.Color.Stroke.Default.Transparency
				},
				cornerRadius = UDim.new(0, UseTokensResult.Radius.Medium)
			}, {
				Dropdown = ReactModule.createElement(Dropdown.Root, {
					label = "",
					value = if p1.category == "" then nil else p1.category,
					placeholder = Labels.CategoryPlaceholder,
					items = p1.categoryOptions,
					size = InputSize.Medium,
					variant = InputVariant.Utility,
					width = UDim.new(1, 0),
					onItemChanged = function(p2)
						-- upvalues: p1 (copy)
						p1.setCategory((tostring(p2)))
					end
				})
			})
		}),
		Description = ReactModule.createElement(View, {
			tag = "col gap-small size-full-0 auto-y",
			LayoutOrder = 2,
			GroupTransparency = if p1.category == "" then 0.75 else 0
		}, {
			Label = ReactModule.createElement(Text, {
				tag = "size-0 auto-xy text-title-medium text-wrap text-align-x-left text-align-y-top",
				LayoutOrder = 1,
				Text = Labels.DescriptionLabel,
				textStyle = UseTokensResult.Color.Content.Emphasis
			}),
			InputBorderSlot = ReactModule.createElement(View, { tag = "size-full-0 auto-y", LayoutOrder = 2 }, {
				InputBorder = ReactModule.createElement(View, {
					tag = "auto-y radius-medium",
					Size = UDim2.new(1, -UseTokensResult.Stroke.Standard * 2, 0, 0),
					Position = UDim2.new(0, UseTokensResult.Stroke.Standard, 0, 0),
					stroke = {
						Color = UseTokensResult.Color.Stroke.Default.Color3,
						Thickness = UseTokensResult.Stroke.Standard,
						Transparency = UseTokensResult.Color.Stroke.Default.Transparency
					},
					cornerRadius = UDim.new(0, UseTokensResult.Radius.Medium)
				}, {
					Input = ReactModule.createElement(TextArea, {
						label = "",
						hint = "",
						numLines = 4,
						text = p1.description,
						onChanged = p1.setDescription,
						placeholder = p1.descriptionPlaceholder,
						width = UDim.new(1, 0),
						variant = InputVariant.Utility,
						size = InputSize.Medium,
						isDisabled = p1.category == ""
					})
				})
			}),
			Hint = ReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left text-align-y-top",
				LayoutOrder = 3,
				Text = Labels.DescriptionHint,
				textStyle = UseTokensResult.Color.Content.Emphasis
			})
		}),
		CapturesSection = if p1.captureSection then ReactModule.createElement(View, { tag = "size-full-0 auto-y", LayoutOrder = 3 }, { Content = p1.captureSection }) else nil,
		ShareCheckboxRow = if p1.hideShareUserId then nil else ReactModule.createElement(View, {
			tag = "col gap-xsmall size-full-0 auto-y",
			LayoutOrder = if p1.captureSection then 4 else 3
		}, {
			Checkbox = ReactModule.createElement(Checkbox, {
				LayoutOrder = 1,
				label = if p1.forceShareUserId then Labels.ShareUserIdLabelRequired else Labels.ShareUserIdLabel,
				isChecked = p1.shareUserId,
				isDisabled = p1.forceShareUserId,
				onActivated = p1.setShareUserId,
				size = InputSize.Medium
			}),
			HintRow = ReactModule.createElement(View, {
				tag = "size-full-0 auto-y",
				LayoutOrder = 2,
				padding = {
					left = UDim.new(0, UseTokensResult.Size.Size_600 + UseTokensResult.Gap.Medium)
				}
			}, {
				Hint = ReactModule.createElement(Text, {
					tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted",
					Text = Labels.ShareUserIdHint
				})
			})
		}),
		AllowCreatorReplyRow = if p1.setAllowCreatorReply then ReactModule.createElement(View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = if p1.captureSection then 5 else 4
		}, {
			Checkbox = ReactModule.createElement(Checkbox, {
				label = Labels.AllowCreatorReplyLabel or "",
				isChecked = p1.allowCreatorReply ~= false,
				onActivated = p1.setAllowCreatorReply,
				size = InputSize.Medium
			})
		}) else nil
	})
end