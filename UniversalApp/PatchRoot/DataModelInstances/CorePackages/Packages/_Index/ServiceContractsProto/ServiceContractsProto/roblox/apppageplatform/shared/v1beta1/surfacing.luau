local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local Surfacing = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.surfacing

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: Surfacing (copy)
	return require(Surfacing)
end))