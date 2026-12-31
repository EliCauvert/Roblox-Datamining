local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local PlayabilityData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.playability_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: PlayabilityData (copy)
	return require(PlayabilityData)
end))