local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local CommunityUserMembershipData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.community_user_membership_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: CommunityUserMembershipData (copy)
	return require(CommunityUserMembershipData)
end))