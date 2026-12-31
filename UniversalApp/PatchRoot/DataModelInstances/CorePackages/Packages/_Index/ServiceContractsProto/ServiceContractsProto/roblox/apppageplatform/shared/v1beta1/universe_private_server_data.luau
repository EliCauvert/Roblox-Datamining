local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local UniversePrivateServerData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.universe_private_server_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: UniversePrivateServerData (copy)
	return require(UniversePrivateServerData)
end))