local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local SocialLinkData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.social_link_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: SocialLinkData (copy)
	return require(SocialLinkData)
end))