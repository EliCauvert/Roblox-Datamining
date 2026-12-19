local FeedScrollTelemetryModule = require(script.Parent.Generated.FeedScrollTelemetry)

return table.freeze({
	sendFeedScroll = FeedScrollTelemetryModule.sendFeedScroll,
	feedScrollValidators = FeedScrollTelemetryModule.feedScrollValidators
})