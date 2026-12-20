local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local NotificationBadgeData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.notification_badge_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: NotificationBadgeData (copy)
	return require(NotificationBadgeData)
end))