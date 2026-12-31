local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local UserProfileData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.user_profile_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: UserProfileData (copy)
	return require(UserProfileData)
end))