-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local MessageBusService = game:GetService("MessageBusService")

return {
	PROTOCOL_NAME = "ToastNotifications",
	MESSAGE_INIT_TOAST_NOTIF = MessageBusService:GetMessageId("ToastNotifications", "initializeToastNotifications"),
	MESSAGE_GET_TOAST_NOTIF = MessageBusService:GetMessageId("ToastNotifications", "getToastNotification"),
	MESSAGE_UPDATE_TOAST_NOTIF = MessageBusService:GetMessageId("ToastNotifications", "updateToastNotificationState"),
	MESSAGE_DISMISS_TOAST_NOTIF = MessageBusService:GetMessageId("ToastNotifications", "dismissToastNotification"),
	MESSAGE_DISPLAY_TOAST_NOTIF = MessageBusService:GetMessageId("ToastNotifications", "displayToastNotification")
}