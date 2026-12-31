local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local _ = require(script.Parent.custom_options)
local GamePassData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.game_pass_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	timestamp = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.timestamp)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: GamePassData (copy)
	return require(GamePassData)
end))