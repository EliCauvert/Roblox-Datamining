local _ = script:FindFirstAncestor("SduiTemplatePreview").Parent
local TemplateInspectorModule = require(script.Parent.TemplateInspector)

local function _(p1): string
	return `{p1.namespace}.{p1.key}`
end

return table.freeze({
	build = function(List, p1)
		-- upvalues: TemplateInspectorModule (copy)
		local t = {}
		
		for _, value in List do
			for _, translationRef in TemplateInspectorModule.inspect(value).translationRefs do
				if t[translationRef.mapKey] == nil then
					local Text: string = `{translationRef.namespace}.{translationRef.key}`
					local Success, Result = pcall(p1, Text)
					t[translationRef.mapKey] = if Success and typeof(Result) == "string" and Result ~= "" then Result else Text
				end
			end
		end
		return t
	end
})