local FocusTelemetryModule = require(script.Parent.Generated.FocusTelemetry)
local SendFocusNavShortcutToggleCounterFunction = FocusTelemetryModule.sendFocusNavShortcutToggleCounter
local SendFocusNavShortcutTogglePointsFunction = FocusTelemetryModule.sendFocusNavShortcutTogglePoints
local SendFocusNavToggledCounterFunction = FocusTelemetryModule.sendFocusNavToggledCounter
local SendFocusNavToggledEventFunction = FocusTelemetryModule.sendFocusNavToggledEvent
local SendFocusNavToggledPointsFunction = FocusTelemetryModule.sendFocusNavToggledPoints
local SendGlobalAutoFocusFailureCounterFunction = FocusTelemetryModule.sendGlobalAutoFocusFailureCounter
local SendGlobalAutoFocusFailureEventFunction = FocusTelemetryModule.sendGlobalAutoFocusFailureEvent
local SendGlobalAutoFocusRecoveryCounterFunction = FocusTelemetryModule.sendGlobalAutoFocusRecoveryCounter
local SendKeyboardFocusModeEnteredCounterFunction = FocusTelemetryModule.sendKeyboardFocusModeEnteredCounter
local SendKeyboardFocusModeEnteredEventFunction = FocusTelemetryModule.sendKeyboardFocusModeEnteredEvent
local SendShortcutBarToggleFunction = FocusTelemetryModule.sendShortcutBarToggle

return table.freeze({
	logAutoFocusFailureCounter = function(FailureReason)
		-- upvalues: SendGlobalAutoFocusFailureCounterFunction (copy)
		SendGlobalAutoFocusFailureCounterFunction({ FailureReason = FailureReason })
	end,
	logAutoFocusRecoveryCounter = function()
		-- upvalues: SendGlobalAutoFocusRecoveryCounterFunction (copy)
		SendGlobalAutoFocusRecoveryCounterFunction()
	end,
	logAutoFocusFailureEvent = function(p1)
		-- upvalues: SendGlobalAutoFocusFailureEventFunction (copy)
		SendGlobalAutoFocusFailureEventFunction(p1)
	end,
	logKeyboardFocusModeEntered = function()
		-- upvalues: SendKeyboardFocusModeEnteredEventFunction (copy), SendKeyboardFocusModeEnteredCounterFunction (copy)
		SendKeyboardFocusModeEnteredEventFunction({})
		SendKeyboardFocusModeEnteredCounterFunction()
	end,
	logFocusNavToggled = function(p1)
		-- upvalues: SendFocusNavToggledEventFunction (copy), SendFocusNavToggledPointsFunction (copy), SendFocusNavToggledCounterFunction (copy)
		SendFocusNavToggledEventFunction(p1)
		SendFocusNavToggledPointsFunction(p1)
		SendFocusNavToggledCounterFunction({ entry = p1.entry, input_type = p1.input_type })
	end,
	logFocusNavShortcutToggle = function(p1)
		-- upvalues: SendShortcutBarToggleFunction (copy), SendFocusNavShortcutTogglePointsFunction (copy), SendFocusNavShortcutToggleCounterFunction (copy)
		SendShortcutBarToggleFunction(p1)
		SendFocusNavShortcutTogglePointsFunction(p1)
		SendFocusNavShortcutToggleCounterFunction({ action = p1.action, input_type = p1.input_type })
	end
})