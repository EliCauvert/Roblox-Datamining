local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local Specs = script.specs

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	ui_component_schema = require(script.Parent.ui_component_schema)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: Specs (copy)
	return require(Specs)
end))