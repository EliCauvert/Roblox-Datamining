local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local ShareLinkData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.share_link_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), { prop_types = require(script.Parent.prop_types) }, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: ShareLinkData (copy)
	return require(ShareLinkData)
end))