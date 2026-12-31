local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local UiComponentType = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.ui_component_type

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "", function()
	-- upvalues: UiComponentType (copy)
	return require(UiComponentType)
end))