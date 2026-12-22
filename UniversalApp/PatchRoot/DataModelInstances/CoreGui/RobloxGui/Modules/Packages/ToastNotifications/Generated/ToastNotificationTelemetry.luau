local Parent = script:FindFirstAncestor("ToastNotifications").Parent
local config = {
	eventName = "toastNotificationClientEvent",
	throttlingPercentage = 10000,
	description = "Lifecycle of a ToastNotification the user sees: displayed, update, hoverOver, dismissed, ignored, and a body or button eventName.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 9 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	sendToastNotificationClientEvent = function(CustomFields, p1)
		-- upvalues: Parent (copy), config (copy), Frozen (copy)
		local CustomFields1 = CustomFields
		
		if p1 ~= nil then
			local t = {}
			
			for _, value in { p1, CustomFields } do
				for i, value1 in value do
					t[i] = value1
				end
			end
			CustomFields1 = t
		end
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, {
			eventContext = "ToastNotification",
			standardizedFields = Frozen,
			customFields = CustomFields1,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	eventNames = table.freeze({
		toastNotificationClientEvent = "toastNotificationClientEvent"
	})
})