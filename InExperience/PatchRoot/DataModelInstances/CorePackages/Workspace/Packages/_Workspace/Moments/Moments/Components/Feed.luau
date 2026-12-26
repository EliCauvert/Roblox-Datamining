-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.FeedTypes)

return {
	Feed = require(script.Feed),
	createFeedStore = require(script.createFeedStore),
	createMockFeedSource = require(script.Sources.createMockFeedSource),
	createSnapshotFeedSource = require(script.Sources.createSnapshotFeedSource),
	createNoopTelemetry = require(script.feedTelemetry).createNoopTelemetry,
	createRecommendationTelemetry = require(script.createRecommendationTelemetry),
	useFeed = require(script.FeedContext).useFeed
}