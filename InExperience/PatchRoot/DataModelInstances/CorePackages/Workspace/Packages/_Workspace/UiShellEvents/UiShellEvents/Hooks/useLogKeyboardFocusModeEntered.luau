-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("UiShellEvents").Parent
local ReactModule = require(Parent.React)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local TelemetryService = game:GetService("TelemetryService")
local Config = {
	eventName = "KeyboardFocusModeEnteredCounter",
	lastUpdated = "2026-06-22",
	description = "Counts # of sessions that use keyboard mode.",
	backends = { "RobloxTelemetryCounter" }
}
local Config1 = {
	eventName = "KeyboardFocusModeEnteredEvent",
	throttlingPercentage = 10000,
	lastUpdated = "2026-06-22",
	description = "Tracks % of DAUs that use keyboard mode.",
	backends = { "EventIngest" }
}

return function()
	-- upvalues: FocusNavigationUtilsModule (copy), ReactModule (copy), TelemetryService (copy), Config1 (copy), Config (copy)
	local UseLastInputModeResult = FocusNavigationUtilsModule.useLastInputMode()
	local UseLastInputResult = FocusNavigationUtilsModule.useLastInputMethod()
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseLastInputModeResult (copy), UseLastInputResult (copy), TelemetryService (upval), Config1 (upval), Config (upval)
		if not UseRefResult.current and UseLastInputModeResult == "Focus" and UseLastInputResult == "Keyboard" then
			UseRefResult.current = true
			TelemetryService:LogEvent(Config1, {
				customFields = {},
				standardizedFields = {
					Enum.TelemetryStandardizedField.AddOsInfo,
					Enum.TelemetryStandardizedField.AddSessionInfo
				}
			})
			TelemetryService:LogCounter(Config, {
				customFields = {},
				standardizedFields = {
					Enum.TelemetryStandardizedField.AddOsInfo,
					Enum.TelemetryStandardizedField.AddSessionInfo
				}
			})
		end
	end, { UseLastInputModeResult, UseLastInputResult })
end