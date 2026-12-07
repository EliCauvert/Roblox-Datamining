local _ = require(script.BugReporterTypes)
local FFlagInAppBugReporterReportMenuEntry = require(script.Parent.SharedFlags).FFlagInAppBugReporterReportMenuEntry

return {
	BugReporterEventReceiver = require(script.BugReporterEventReceiver),
	BugReporterInExpApp = if FFlagInAppBugReporterReportMenuEntry then require(script.BugReporterInExpApp) else nil,
	GetInExpBugReportStore = if FFlagInAppBugReporterReportMenuEntry then require(script.Stores.GetInExpBugReportStore) else nil,
	isInAppFeedbackAbuseReportEnabled = require(script.isInAppFeedbackAbuseReportEnabled),
	BugReporterModalContainer = require(script.BugReporterModalContainer),
	["jest.config"] = script["jest.config"]
}