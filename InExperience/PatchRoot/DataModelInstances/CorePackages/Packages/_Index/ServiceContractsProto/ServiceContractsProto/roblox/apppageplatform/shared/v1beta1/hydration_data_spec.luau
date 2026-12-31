local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local HydrationDataSpec = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.hydration_data_spec

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	hydration_content_type = require(script.Parent.hydration_content_type)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: HydrationDataSpec (copy)
	return require(HydrationDataSpec)
end))