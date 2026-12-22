local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local FFlagMomentsReframeToolModule = require(MomentsCreation.Flags.FFlagMomentsReframeTool)
local FFlagMomentsTextOverlayDragToDeleteRefinementModule = require(MomentsCreation.Flags.FFlagMomentsTextOverlayDragToDeleteRefinement)
local CreationFlowStringsModule = {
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
	CreationFlowStringsModule.TextOverlayDragHereToDelete = "Feature.Moments.Label.DragHereToDelete"
end
if FFlagMomentsReframeToolModule then
	CreationFlowStringsModule.ReframeBadgeLabel = "Feature.Moments.Reframe.Badge.Label"
	CreationFlowStringsModule.ReframeTitle = "Feature.Moments.Reframe.Editor.Title"
	CreationFlowStringsModule.ReframeCropHeading = "Feature.Moments.Reframe.Editor.Section.Frame"
	CreationFlowStringsModule.ReframeCameraHeading = "Feature.Moments.Reframe.Editor.Section.Camera"
	CreationFlowStringsModule.ReframeAdjustHeading = "Feature.Moments.Reframe.Editor.Section.Adjust"
	CreationFlowStringsModule.ReframeReset = "Feature.Moments.Reframe.Editor.Reset"
	CreationFlowStringsModule.ReframeDiscardTitle = "Feature.Moments.Reframe.Editor.DiscardTitle"
	CreationFlowStringsModule.ReframeDiscardBody = "Feature.Moments.Reframe.Editor.DiscardBody"
	CreationFlowStringsModule.ReframeDistance = "Feature.Moments.Reframe.Editor.Section.Distance"
	CreationFlowStringsModule.ReframeDistanceClose = "Feature.Moments.Reframe.Distance.Close"
	CreationFlowStringsModule.ReframeDistanceFar = "Feature.Moments.Reframe.Distance.Far"
	CreationFlowStringsModule.ReframeReverseDirection = "Feature.Moments.Reframe.Editor.ReverseDirection"
	CreationFlowStringsModule.ReframeModeOriginal = "Feature.Moments.Reframe.Preset.YourCamera"
	CreationFlowStringsModule.ReframeModeFollow = "Feature.Moments.Reframe.Preset.Follow"
	CreationFlowStringsModule.ReframeModeFront = "Feature.Moments.Reframe.Preset.Front"
	CreationFlowStringsModule.ReframeModeAbove = "Feature.Moments.Reframe.Preset.Above"
	CreationFlowStringsModule.ReframeModeOrbit = "Feature.Moments.Reframe.Preset.Orbit"
	CreationFlowStringsModule.ReframeModeDrone = "Feature.Moments.Reframe.Preset.Drone"
	CreationFlowStringsModule.ReframeModeAction = "Feature.Moments.Reframe.Preset.Action"
end
return CreationFlowStringsModule