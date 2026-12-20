return function(p1)
	local MessageBusService = game:GetService("MessageBusService")
	MessageBusService:Publish(MessageBusService:GetMessageId("ToastNotifications", "displayToastNotification"), p1)
end