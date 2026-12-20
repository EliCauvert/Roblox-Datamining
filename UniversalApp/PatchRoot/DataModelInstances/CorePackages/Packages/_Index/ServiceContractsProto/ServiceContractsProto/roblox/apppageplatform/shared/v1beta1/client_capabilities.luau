local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local ClientCapabilities = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.client_capabilities

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	actions = require(script.Parent.actions),
	capability = require(script.Parent.capability),
	ui_component_type = require(script.Parent.ui_component_type)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: ClientCapabilities (copy)
	return require(ClientCapabilities)
end))