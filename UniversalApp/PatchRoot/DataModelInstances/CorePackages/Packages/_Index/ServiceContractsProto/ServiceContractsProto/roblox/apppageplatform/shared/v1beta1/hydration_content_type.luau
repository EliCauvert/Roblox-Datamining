local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local HydrationContentType = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.hydration_content_type

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "", function()
	-- upvalues: HydrationContentType (copy)
	return require(HydrationContentType)
end))