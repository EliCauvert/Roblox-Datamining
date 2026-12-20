local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local UiComponentSchema = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.ui_component_schema

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	actions = require(script.Parent.actions),
	catalog_sort_prop_types = require(script.Parent.catalog_sort_prop_types),
	component_shared = require(script.Parent.component_shared),
	experimental_prop_types = require(script.Parent.experimental_prop_types),
	hydration_data_spec = require(script.Parent.hydration_data_spec),
	page_entry_content = require(script.Parent.page_entry_content),
	prop_condition = require(script.Parent.prop_condition),
	prop_types = require(script.Parent.prop_types),
	prop_types_engine = require(script.Parent.prop_types_engine)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: UiComponentSchema (copy)
	return require(UiComponentSchema)
end))