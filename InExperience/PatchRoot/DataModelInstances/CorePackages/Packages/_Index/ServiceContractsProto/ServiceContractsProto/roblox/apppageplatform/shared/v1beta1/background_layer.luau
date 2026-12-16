local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local BackgroundLayer = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.background_layer

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), { prop_condition = require(script.Parent.prop_condition) }, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: BackgroundLayer (copy)
	return require(BackgroundLayer)
end))