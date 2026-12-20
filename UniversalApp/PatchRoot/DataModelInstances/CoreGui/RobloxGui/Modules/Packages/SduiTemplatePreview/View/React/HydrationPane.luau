local _ = script:FindFirstAncestor("SduiTemplatePreview")
local TypedReactModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.TypedReact.TypedReact)
local DataPaneModule = require(script.Parent.DataPane)
local StatusRowModule = require(script.Parent.StatusRow)

local function _(p1): string
	return if p1.status == "present" then "present" elseif p1.status == "missing" then "missing" elseif p1.status == "perItem" then `{p1.entityCount} in data` elseif p1.idSource == "no default id path" then "no id path" else "id not set"
end

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), StatusRowModule (copy), DataPaneModule (copy)
	local OnReadAddedFunction = p1.onReadAdded
	local Elements = {}
	
	for LayoutOrder, read in p1.reads do
		local Id = read.id
		local HasId: boolean = read.status == "missing" and Id ~= nil
		Elements[`read-{LayoutOrder}`] = TypedReactModule.createElement(StatusRowModule, {
			text = `{read.mapKey}[{if Id == nil then "…" else `"{Id}"`}]: {if read.status == "present" then "present" elseif read.status == "missing" then "missing" elseif read.status == "perItem" then `{read.entityCount} in data` elseif read.idSource == "no default id path" then "no id path" else "id not set"}`,
			detail = `read by {read.readBy}, {read.idSource}`,
			isOk = read.status == "present" or read.status == "perItem",
			actionText = if read.status == "missing" then "Add" else nil,
			onAction = if HasId then function()
				-- upvalues: OnReadAddedFunction (copy), read (copy), Id (copy)
				OnReadAddedFunction(read.jsonKey, Id)
			end else nil,
			layoutOrder = LayoutOrder
		})
	end
	return TypedReactModule.createElement(DataPaneModule, {
		rowsLabel = "Hydration the templates read",
		emptyLabel = "These templates read no hydration data.",
		editorLabel = "Hydration data (JSON): { <mapKeyCamel> = { [id] = entity } }",
		hasRows = #p1.reads > 0,
		text = p1.text,
		parseError = p1.parseError,
		onTextChanged = p1.onTextChanged,
		onTextCommitted = p1.onTextCommitted
	}, Elements)
end)