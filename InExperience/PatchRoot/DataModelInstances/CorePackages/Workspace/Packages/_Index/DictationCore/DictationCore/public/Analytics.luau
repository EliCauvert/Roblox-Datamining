local DictationAnalyticsModule = require(script.Parent.Parent.Analytics.DictationAnalytics)

return {
	createDictationAnalytics = DictationAnalyticsModule.createDictationAnalytics,
	Events = DictationAnalyticsModule.Events,
	Properties = DictationAnalyticsModule.Properties,
	Modes = DictationAnalyticsModule.Modes,
	EntryPoints = DictationAnalyticsModule.EntryPoints,
	TriggerTypes = DictationAnalyticsModule.TriggerTypes,
	PermissionStatuses = DictationAnalyticsModule.PermissionStatuses,
	EditTypes = DictationAnalyticsModule.EditTypes,
	Outcomes = DictationAnalyticsModule.Outcomes,
	DismissReasons = DictationAnalyticsModule.DismissReasons,
	Counters = DictationAnalyticsModule.Counters,
	useDictationTelemetry = require(script.Parent.Parent.Analytics.useDictationTelemetry),
	useDictationSendTelemetry = require(script.Parent.Parent.Analytics.useDictationSendTelemetry),
	reportDictatedMessageSent = require(script.Parent.Parent.Analytics.reportDictatedMessageSent)
}