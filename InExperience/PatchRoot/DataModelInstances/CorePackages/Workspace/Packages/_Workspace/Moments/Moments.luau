-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script.Components.MomentSearch.MomentSearchProvider)
local FeedModule = require(script.Components.Feed)
local _ = require(script.MomentsHostContext)

return {
	["jest.config"] = script["jest.config"],
	["jest.main.config"] = script["jest.main.config"],
	["jest.mockDataModel.config"] = script["jest.mockDataModel.config"],
	Constants = require(script.Constants),
	Enums = require(script.Enums),
	Feed = FeedModule.Feed,
	createFeedStore = FeedModule.createFeedStore,
	createMockFeedSource = FeedModule.createMockFeedSource,
	createSnapshotFeedSource = FeedModule.createSnapshotFeedSource,
	useFeed = FeedModule.useFeed,
	MomentItem = require(script.Components.Feed.Items.Moment.MomentItem),
	MomentsTabEntry = require(script.MomentsTabEntry),
	MomentsFeedSurface = require(script.Components.MomentsFeedSurface),
	MomentsBackHeader = require(script.Components.MomentsBackHeader),
	MomentsHostShell = require(script.Components.MomentsHostShell),
	MomentsImmersivePresentation = require(script.Components.MomentsImmersivePresentation),
	reportMoment = require(script.Moderation.reportMoment),
	reportEdpVideo = require(script.Moderation.reportEdpVideo)
}