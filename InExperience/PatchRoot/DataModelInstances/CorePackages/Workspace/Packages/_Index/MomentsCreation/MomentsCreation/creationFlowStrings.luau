-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local FFlagMomentsReframeToolModule = require(MomentsCreation.Flags.FFlagMomentsReframeTool)
local FFlagMomentsTextOverlayDragToDeleteRefinementModule = require(MomentsCreation.Flags.FFlagMomentsTextOverlayDragToDeleteRefinement)
local Module = {
	CommunityStandardsText = "Feature.Moments.Description.CommunityStandards",
	CreationTooltip = "Feature.Moments.Disclaimer.EveryoneMoments",
	EditingCtaMusic = "Feature.Moments.Label.Music",
	GeneralAllChipLabel = "Feature.Moments.Label.All",
	GeneralCtaBack = "Feature.Moments.Action.Back",
	GeneralCtaCancel = "Feature.Moments.Action.Cancel",
	GeneralCtaDone = "Feature.Moments.Action.Done",
	GeneralCtaLeave = "Feature.Moments.Action.Leave",
	GeneralCtaOk = "Feature.Moments.Action.Ok",
	GeneralCtaRetry = "Feature.Moments.Action.Retry",
	GeneralCtaReturn = "Feature.Moments.Action.Back",
	GeneralCtaSave = "Feature.Moments.Action.Save",
	GeneralCtaShowMore = "Feature.Moments.Action.ShowMore",
	GeneralEmptyStateText = "Feature.Moments.Description.EmptyCapturesLibrary",
	GeneralPhotosChipLabel = "Feature.Moments.Label.Photos",
	GeneralSearchPlaceholder = "Feature.Moments.Label.Search",
	GeneralVideosChipLabel = "Feature.Moments.Label.Videos",
	GenerateTextCta = "Feature.Moments.Action.GenerateText",
	GenerateTextOptionsTitle = "Feature.Moments.Title.GenerateTextOptions",
	ToneCinematic = "Feature.Moments.Label.Tone.Cinematic",
	ToneFunny = "Feature.Moments.Label.Tone.Funny",
	ToneHeading = "Feature.Moments.Label.Tone",
	ToneHype = "Feature.Moments.Label.Tone.Hype",
	ToneNeutral = "Feature.Moments.Label.Tone.Neutral",
	LeaveMomentCreationBody = "Feature.Moments.Description.LeaveMomentsCreation",
	LeaveMomentCreationTitle = "Feature.Moments.Title.LeaveMomentCreation",
	MusicNoResults = "Feature.Moments.Description.NoMusicResults",
	MusicSearchError = "Feature.Moments.Label.Error",
	MusicSavedEmptySubtitle = "Feature.Catalog.Message.Favorites.Empty",
	MusicSavedEmptyTitle = "Feature.Moments.Description.NothingHereYet",
	MusicTabTrending = "Feature.Moments.Label.FeedTrending",
	PublishingAllowComments = "Feature.Moments.Label.AllowComments",
	PublishingCtaContinue = "Feature.Moments.Action.Continue",
	PublishingCtaPrimary = "Feature.Moments.Action.Post",
	PublishingCtaReturn = "Feature.Moments.Action.Back",
	PublishingCtaSecondary = "Feature.Moments.Action.Back",
	PublishingDescription = "Feature.Moments.Description.PublishMoment",
	StayFriendlyModeration = "Feature.Moments.Label.StayFriendlyModeration"
}

if FFlagMomentsTextOverlayDragToDeleteRefinementModule then
	Module.TextOverlayDragHereToDelete = "Feature.Moments.Label.DragHereToDelete"
end
if FFlagMomentsReframeToolModule then
	Module.ReframeBadgeLabel = "Feature.Moments.Reframe.Badge.Label"
	Module.ReframeTitle = "Feature.Moments.Reframe.Editor.Title"
	Module.ReframeCropHeading = "Feature.Moments.Reframe.Editor.Section.Frame"
	Module.ReframeCameraHeading = "Feature.Moments.Reframe.Editor.Section.Camera"
	Module.ReframeAdjustHeading = "Feature.Moments.Reframe.Editor.Section.Adjust"
	Module.ReframeReset = "Feature.Moments.Reframe.Editor.Reset"
	Module.ReframeDiscardTitle = "Feature.Moments.Reframe.Editor.DiscardTitle"
	Module.ReframeDiscardBody = "Feature.Moments.Reframe.Editor.DiscardBody"
	Module.ReframeDistance = "Feature.Moments.Reframe.Editor.Section.Distance"
	Module.ReframeDistanceClose = "Feature.Moments.Reframe.Distance.Close"
	Module.ReframeDistanceFar = "Feature.Moments.Reframe.Distance.Far"
	Module.ReframeReverseDirection = "Feature.Moments.Reframe.Editor.ReverseDirection"
	Module.ReframeModeOriginal = "Feature.Moments.Reframe.Preset.YourCamera"
	Module.ReframeModeFollow = "Feature.Moments.Reframe.Preset.Follow"
	Module.ReframeModeFront = "Feature.Moments.Reframe.Preset.Front"
	Module.ReframeModeAbove = "Feature.Moments.Reframe.Preset.Above"
	Module.ReframeModeOrbit = "Feature.Moments.Reframe.Preset.Orbit"
	Module.ReframeModeDrone = "Feature.Moments.Reframe.Preset.Drone"
	Module.ReframeModeAction = "Feature.Moments.Reframe.Preset.Action"
end
return Module