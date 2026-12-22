local _ = script:FindFirstAncestor("SduiTemplatePreview")
local TypedReactModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.TypedReact.TypedReact)
local DataPaneModule = require(script.Parent.DataPane)
local StatusRowModule = require(script.Parent.StatusRow)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), StatusRowModule (copy), DataPaneModule (copy)
	local Elements = {}
	
	for LayoutOrder, row in p1.rows do
		Elements[row.key] = TypedReactModule.createElement(StatusRowModule, {
			text = row.text,
			detail = row.detail,
			isOk = row.isOk,
			layoutOrder = LayoutOrder
		})
	end
	return TypedReactModule.createElement(DataPaneModule, {
		rowsLabel = "Binding paths this template reads",
		emptyLabel = "This template reads no input binding paths.",
		editorLabel = "Input data (JSON): { <inputKind> = { ... } }",
		hasRows = #p1.rows > 0,
		text = p1.text,
		parseError = p1.parseError,
		onTextChanged = p1.onTextChanged,
		onTextCommitted = p1.onTextCommitted
	}, Elements)
end)