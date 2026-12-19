local DiscoveryEventErrorTelemetryModule = require(script.Parent.Parent.Generated.DiscoveryEventErrorTelemetry)
local DiscoveryEventErrorLogger = require(script:FindFirstAncestor("DiscoveryAnalytics").Parent.Host.createLogger)("DiscoveryEventErrorLogger")
local SendDiscoveryEventErrorLoggerErrorCounterFunction = DiscoveryEventErrorTelemetryModule.sendDiscoveryEventErrorLogger_ErrorCounter
local SendDiscoveryEventErrorLoggerErrorDetailsFunction = DiscoveryEventErrorTelemetryModule.sendDiscoveryEventErrorLogger_ErrorDetails

return {
	reportError = function(ErrorType, ErrorMessage, p1)
		-- upvalues: DiscoveryEventErrorLogger (copy), SendDiscoveryEventErrorLoggerErrorCounterFunction (copy), SendDiscoveryEventErrorLoggerErrorDetailsFunction (copy)
		DiscoveryEventErrorLogger.warning(`Error Type: {ErrorType}\nError Message: {ErrorMessage}`, { errorType = ErrorType })
		SendDiscoveryEventErrorLoggerErrorCounterFunction({ errorType = ErrorType })
		SendDiscoveryEventErrorLoggerErrorDetailsFunction({ errorType = ErrorType, errorMessage = ErrorMessage }, p1)
	end
}