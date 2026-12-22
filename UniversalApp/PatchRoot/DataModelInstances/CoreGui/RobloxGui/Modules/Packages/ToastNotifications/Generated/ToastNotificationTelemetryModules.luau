return table.freeze({
	table.freeze({
		domain = "ToastNotification",
		load = function()
			return require(script.Parent.ToastNotificationTelemetry)
		end,
		events = table.freeze({
			toastNotificationClientEvent = table.freeze({
				eventName = "toastNotificationClientEvent",
				trigger = "timer",
				open = true,
				fields = table.freeze({
					action_type = "string",
					client_destination = "string",
					deliver_timestamp = "number?",
					delivery_channel = "string",
					frr_toast_position_variant = "string?",
					notification_id = "string?",
					notification_type = "string?",
					playSessionId = "string",
					recipient_universe_id = "number?",
					recipient_userid = "string|number?",
					snoozed = "boolean",
					time_to_action_timestamp = "number"
				})
			})
		})
	})
})