local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local _ = require(script.Parent.custom_options)
local EventData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.event_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: EventData (copy)
	return require(EventData)
end))