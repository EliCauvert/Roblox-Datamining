local GetPlaySessionIdModule = require(script:FindFirstAncestor("ToastNotifications").Parent.TelemetryFields.getPlaySessionId)
local SendToastNotificationClientEventFunction = require(script.Parent.Generated.ToastNotificationTelemetry).sendToastNotificationClientEvent

return table.freeze({
	logToastNotificationEvent = function(p1)
		-- upvalues: GetPlaySessionIdModule (copy), SendToastNotificationClientEventFunction (copy)
		local config = {
			delivery_channel = "Toast",
			client_destination = "InApp",
			snoozed = false,
			action_type = p1.actionType,
			notification_type = p1.notificationType,
			notification_id = p1.notificationId,
			recipient_userid = p1.recipientUserId,
			deliver_timestamp = p1.deliverTimestamp,
			time_to_action_timestamp = p1.timeToActionMs,
			playSessionId = GetPlaySessionIdModule()
		}
		local ClientEventsPayload = p1.clientEventsPayload or {}
		for i, value in ClientEventsPayload do
			if i ~= "playSessionId" then
				rawset(config, i, value)
			end
		end
		SendToastNotificationClientEventFunction(config)
	end
})