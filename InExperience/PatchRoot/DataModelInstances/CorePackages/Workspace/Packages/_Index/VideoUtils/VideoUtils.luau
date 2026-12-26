-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local _ = require(script.Analytics.VideoAnalyticsTypes)
local FFlagPromptsVideoSheetSupport = require(script.Parent.SharedFlags).FFlagPromptsVideoSheetSupport

return {
	FeedVideoPlaybackContext = require(script.FeedVideoPlaybackContext),
	VideoPlaybackCoordinator = require(script.VideoPlaybackCoordinator),
	ViewportVideoAutoplayMode = require(script.ViewportVideoAutoplayMode),
	VideoPlaybackDetectionMethod = require(script.VideoPlaybackDetectionMethod),
	VideoPlaybackDetector = require(script.VideoPlaybackDetector),
	ViewportVideoAutoplayController = require(script.ViewportVideoAutoplayController),
	ViewportVideoAutoplaySync = require(script.ViewportVideoAutoplaySync),
	VideoPlayer = require(script.VideoPlayer),
	AnalyticsEnums = require(script.Analytics.Enums),
	VideoLogger = require(script.Analytics.VideoLogger),
	getIsInstanceVisible = require(script.getIsInstanceVisible),
	getPlaybackDetectionMethod = require(script.getPlaybackDetectionMethod),
	isVideoEligibleForPlayability = require(script.isVideoEligibleForPlayability),
	RoundIconButton = require(script.RoundIconButton),
	useCanDevicePlayVideoPreview = require(script.useCanDevicePlayVideoPreview),
	useExclusiveVideoPlayback = if FFlagPromptsVideoSheetSupport then require(script.useExclusiveVideoPlayback) else nil,
	useFeedVideoPlaybackContext = require(script.useFeedVideoPlaybackContext),
	useTagAsViewportAutoplayCandidate = require(script.useTagAsViewportAutoplayCandidate),
	ReadingOrderPosition = require(script.ReadingOrderPosition),
	ViewportAutoplayAnchorTileTag = require(script.ViewportAutoplayAnchorTileTag),
	getViewportAutoplayAnchorTileTag = require(script.getViewportAutoplayAnchorTileTag),
	ViewportAutoplayGridCellTag = require(script.ViewportAutoplayGridCellTag),
	ViewportAutoplayColSpanAttribute = require(script.ViewportAutoplayColSpanAttribute),
	ViewportAutoplayCellHorizontalPaddingAttribute = require(script.ViewportAutoplayCellHorizontalPaddingAttribute),
	EdpVideoBlockingConfig = require(script.EdpVideoBlockingConfig),
	VideoBlockingHelpers = require(script.VideoBlockingHelpers),
	["jest.config"] = script["jest.config"]
}