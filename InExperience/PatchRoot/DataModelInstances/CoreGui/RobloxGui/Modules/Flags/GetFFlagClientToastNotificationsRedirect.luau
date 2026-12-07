local _ = require(game:GetService("CorePackages").Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local ClientToastNotificationsRedirect4 = game:DefineFastFlag("ClientToastNotificationsRedirect4", false)
local _ = game:DefineFastString("ClientToastNotificationsRedirectLayerName", "Notification.Toast")
local _ = game:DefineFastString("ClientToastNotificationsRedirectLayerValue", "NotificationRedirect")

return function()
	-- upvalues: ClientToastNotificationsRedirect4 (copy)
	return ClientToastNotificationsRedirect4 or nil
end