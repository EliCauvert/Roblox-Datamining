local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local Button = FoundationModule.Button
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize

return function(p1)
	-- upvalues: TypedReactModule (copy), View (copy), Text (copy), Button (copy), InputSize (copy), ButtonVariant (copy)
	return TypedReactModule.createElement(View, {
		tag = "row align-y-center gap-small size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder
	}, {
		Text = TypedReactModule.createElement(View, { tag = "col fill size-0-0 auto-y", LayoutOrder = 1 }, {
			Status = TypedReactModule.createElement(Text, {
				LayoutOrder = 1,
				Text = p1.text,
				tag = if p1.isOk then "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-default" else "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-system-alert"
			}),
			Detail = if p1.detail == nil then nil else TypedReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-muted",
				LayoutOrder = 2,
				Text = p1.detail
			})
		}),
		Action = if p1.actionText == nil or p1.onAction == nil then nil else TypedReactModule.createElement(Button, {
			LayoutOrder = 2,
			text = p1.actionText,
			size = InputSize.XSmall,
			variant = ButtonVariant.Standard,
			onActivated = p1.onAction
		})
	})
end