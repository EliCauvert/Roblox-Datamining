local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local Actions = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.actions

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	experimental_prop_types = require(script.Parent.experimental_prop_types),
	prop_condition = require(script.Parent.prop_condition),
	prop_types = require(script.Parent.prop_types),
	prop_types_engine = require(script.Parent.prop_types_engine),
	share_link_data = require(script.Parent.share_link_data)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: Actions (copy)
	return require(Actions)
end))