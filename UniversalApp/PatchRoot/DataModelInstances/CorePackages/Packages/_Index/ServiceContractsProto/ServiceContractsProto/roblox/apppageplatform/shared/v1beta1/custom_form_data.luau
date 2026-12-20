local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local CustomFormData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.custom_form_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: CustomFormData (copy)
	return require(CustomFormData)
end))