local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TemplateEntry = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.template_entry

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	ui_component_schema = require(script.Parent.ui_component_schema)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: TemplateEntry (copy)
	return require(TemplateEntry)
end))