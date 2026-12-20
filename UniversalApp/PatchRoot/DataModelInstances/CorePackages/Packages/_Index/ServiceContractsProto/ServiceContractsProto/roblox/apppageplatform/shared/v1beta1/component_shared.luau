local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local ComponentShared = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.component_shared

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	hydration_data_spec = require(script.Parent.hydration_data_spec),
	ui_component_type = require(script.Parent.ui_component_type),
	analytics_data = require(script.Parent.analytics_data),
	prop_types = require(script.Parent.prop_types)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: ComponentShared (copy)
	return require(ComponentShared)
end))