-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Analytics.uiStatusBarTappedEvent)

return {
	["jest.config"] = script["jest.config"],
	useLogInputTypeChanged = require(script.Hooks.useLogInputTypeChanged),
	useLogFocusNavigationTelemetry = require(script.Hooks.useLogFocusNavigationTelemetry),
	useLogKeyboardFocusModeEntered = require(script.Hooks.useLogKeyboardFocusModeEntered),
	useLogOrientationChanged = require(script.Hooks.useLogOrientationChanged),
	useLogStatusBarTapped = require(script.Hooks.useLogStatusBarTapped),
	switchAccountScrimError = require(script.Analytics.switchAccountScrimError),
	createAppLaunchReactProfilerLogger = require(script.createAppLaunchReactProfilerLogger)
}