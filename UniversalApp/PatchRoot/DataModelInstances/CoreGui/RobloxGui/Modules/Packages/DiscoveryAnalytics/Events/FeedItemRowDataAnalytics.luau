local FeedItemRowDataTelemetryModule = require(script.Parent.Parent.Generated.FeedItemRowDataTelemetry)

return table.freeze({
	logFeedItemRowDataHit = FeedItemRowDataTelemetryModule.sendFeedItemRowDataHitCounter,
	logFeedItemRowDataMissing = FeedItemRowDataTelemetryModule.sendFeedItemRowDataMissingCounter
})