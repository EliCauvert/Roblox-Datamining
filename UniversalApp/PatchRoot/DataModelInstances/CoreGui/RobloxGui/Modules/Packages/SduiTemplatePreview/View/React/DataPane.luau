local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local FieldsModule = require(script.Parent.Fields)
local ScrollView = FoundationModule.ScrollView
local Text = FoundationModule.Text
local View = FoundationModule.View
local Scroll = {
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.fromScale(1, 0),
	ScrollingDirection = Enum.ScrollingDirection.Y,
	VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
}

return function(p1)
	-- upvalues: TypedReactModule (copy), ScrollView (copy), Scroll (copy), View (copy), Text (copy), FieldsModule (copy)
	return TypedReactModule.createElement(ScrollView, { tag = "fill size-full-0", scroll = Scroll }, {
		Content = TypedReactModule.createElement(View, { tag = "col gap-large size-full-0 auto-y" }, {
			Reads = TypedReactModule.createElement(View, {
				tag = "col gap-small size-full-0 auto-y",
				LayoutOrder = 1
			}, {
				Label = TypedReactModule.createElement(Text, {
					tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-muted",
					LayoutOrder = 0,
					Text = if p1.hasRows then p1.rowsLabel else p1.emptyLabel
				}),
				Rows = TypedReactModule.createElement(View, {
					tag = "col gap-small size-full-0 auto-y",
					LayoutOrder = 1
				}, p1.children)
			}),
			Editor = TypedReactModule.createElement(FieldsModule.Labeled, { layoutOrder = 2, label = p1.editorLabel }, TypedReactModule.createElement(FieldsModule.JsonField, {
				height = 360,
				text = p1.text,
				parseError = p1.parseError,
				onTextChanged = p1.onTextChanged,
				onTextCommitted = p1.onTextCommitted,
				placeholder = p1.editorPlaceholder
			}))
		})
	})
end