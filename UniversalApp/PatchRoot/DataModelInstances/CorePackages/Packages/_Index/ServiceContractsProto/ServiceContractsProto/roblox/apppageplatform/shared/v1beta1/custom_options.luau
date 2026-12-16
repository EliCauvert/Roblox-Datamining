local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local CustomOptions = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.custom_options

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: CustomOptions (copy)
	return require(CustomOptions)
end))