local ShellEventsTelemetryModule = require(script.Parent.Generated.ShellEventsTelemetry)

return table.freeze({
	sendInputTypeChanged = ShellEventsTelemetryModule.sendInputTypeChanged,
	sendUiShellOrientationChanged = ShellEventsTelemetryModule.sendUiShellOrientationChanged,
	sendUiShellStatusBarTapped = ShellEventsTelemetryModule.sendUiShellStatusBarTapped
})