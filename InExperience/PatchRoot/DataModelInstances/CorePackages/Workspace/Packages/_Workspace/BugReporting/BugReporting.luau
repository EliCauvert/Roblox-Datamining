-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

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