local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local CreatorData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.creator_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: CreatorData (copy)
	return require(CreatorData)
end))