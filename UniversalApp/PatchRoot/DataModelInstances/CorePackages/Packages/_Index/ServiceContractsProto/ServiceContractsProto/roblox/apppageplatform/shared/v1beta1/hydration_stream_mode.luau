local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local HydrationStreamMode = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.hydration_stream_mode

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "", function()
	-- upvalues: HydrationStreamMode (copy)
	return require(HydrationStreamMode)
end))