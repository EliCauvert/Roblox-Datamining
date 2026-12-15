local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local Specs = script.specs

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	background_layer = require(script.Parent.background_layer),
	catalog_sort_data = require(script.Parent.catalog_sort_data),
	hydration_data_spec = require(script.Parent.hydration_data_spec),
	prop_condition = require(script.Parent.prop_condition),
	prop_types = require(script.Parent.prop_types)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: Specs (copy)
	return require(Specs)
end))