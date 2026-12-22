local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local HubJsonReadsModule = require(script.Parent.HubJsonReads)
local TranslationMapKeysModule = require(script.Parent.TranslationMapKeys)

local function decodeUiComponentSchema(p1)
	-- upvalues: Parent (copy)
	return require(Parent.ServiceContractsProto).apppageplatform.shared.ui_component_schema.UiComponentSchema.jsonDecode(p1)
end

return table.freeze({
	decodeUiComponentSchema = decodeUiComponentSchema,
	decodeEdited = function(p1)
		-- upvalues: TranslationMapKeysModule (copy), decodeUiComponentSchema (copy), HubJsonReadsModule (copy)
		local FillResult = TranslationMapKeysModule.fill(p1)
		local Success, Result = pcall(decodeUiComponentSchema, FillResult)
		
		return if Success then if HubJsonReadsModule.field(Result, "kind") == nil then {
			schema = nil,
			error = "no component: the root key must be a component, e.g. { text = { props, shared } }",
			hub = FillResult
		} else { error = nil, hub = FillResult, schema = Result } else { schema = nil, hub = FillResult, error = tostring(Result) }
	end
})