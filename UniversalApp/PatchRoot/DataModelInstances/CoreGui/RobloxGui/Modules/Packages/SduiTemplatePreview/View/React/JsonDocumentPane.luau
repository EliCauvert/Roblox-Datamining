local _ = script:FindFirstAncestor("SduiTemplatePreview")
local TypedReactModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.TypedReact.TypedReact)
local DataPaneModule = require(script.Parent.DataPane)
local StatusRowModule = require(script.Parent.StatusRow)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), StatusRowModule (copy), DataPaneModule (copy)
	local Elements = {}
	
	for LayoutOrder, row in p1.rows do
		local IsKeyMatch = row.key == p1.editedRowKey
		Elements[row.key] = TypedReactModule.createElement(StatusRowModule, {
			text = row.text,
			detail = row.detail,
			isOk = row.isOk,
			actionText = if IsKeyMatch then "Reset" else nil,
			onAction = if IsKeyMatch then p1.onReset else nil,
			layoutOrder = LayoutOrder
		})
	end
	return TypedReactModule.createElement(DataPaneModule, {
		rowsLabel = p1.rowsLabel,
		emptyLabel = p1.emptyLabel,
		hasRows = #p1.rows > 0,
		editorLabel = p1.editorLabel,
		editorPlaceholder = p1.placeholder,
		text = p1.text,
		parseError = p1.parseError,
		onTextChanged = p1.onTextChanged,
		onTextCommitted = p1.onTextCommitted
	}, Elements)
end)