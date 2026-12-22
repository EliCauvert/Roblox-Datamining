local Parent = script:FindFirstAncestor("InteractionFeedback").Parent
local Tbl = {
	eventName = "hapticTriggerAttempt",
	description = "User has taken an action that may have triggered haptic feedback",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 25, 10, 21 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
})

return table.freeze({
	hapticTriggerAttemptConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntHapticTriggerAttemptThrottleHundredthsPercent
		
		return Copy
	end,
	sendHapticTriggerAttempt = function(EventContext, CustomFields, p1)
		-- upvalues: Parent (copy), Tbl (copy), Frozen (copy)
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
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntHapticTriggerAttemptThrottleHundredthsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields1
		})
	end,
	eventNames = table.freeze({ hapticTriggerAttempt = "hapticTriggerAttempt" })
})