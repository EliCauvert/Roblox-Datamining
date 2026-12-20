local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local _ = require(script.Parent.custom_options)
local BadgeData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.badge_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {
	timestamp = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.timestamp)
}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: BadgeData (copy)
	return require(BadgeData)
end))