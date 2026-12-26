-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script:FindFirstAncestor("BugReporting").Parent.SystemInfoProtocol)

return {
	BugReporterErrorType = {
		FailedToCaptureScreenshot = "FailedToCaptureScreenshot",
		FailedToUploadScreenshot = "FailedToUploadScreenshot",
		FailedToUploadDeviceLogs = "FailedToUploadDeviceLogs",
		InvalidBugReportMetadata = "InvalidBugReportMetadata",
		FailedToUploadBugReport = "FailedToUploadBugReport",
		UnexpectedResponseBody = "UnexpectedResponseBody",
		UnexpectedResponseCode = "UnexpectedResponseCode"
	},
	BugReporterCounterName = {
		ReportInitiated = "ReportInitiated",
		ReportOpened = "ReportOpened",
		ReportSubmitted = "ReportSubmitted",
		ReportSucceeded = "ReportSucceeded",
		ReportAbandoned = "ReportAbandoned",
		ScreenshotCaptured = "ScreenshotCaptured",
		ScreenshotUploaded = "ScreenshotUploaded"
	}
}