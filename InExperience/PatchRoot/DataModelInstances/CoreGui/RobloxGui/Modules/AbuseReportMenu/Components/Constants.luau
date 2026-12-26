-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local _ = require(script:FindFirstAncestor("AbuseReportMenu").Components.Types)
local Module = {
	LegacyAbuseReportMenuRootName = "LegacyAbuseReportMenuRoot",
	AbuseReportMenuPlaceholderFrame = "AbuseReportMenuPlaceholderFrame",
	ModalBaseSelectorDialogRootName = "ModalBaseSelectorDialog",
	ReportModes = { Classic = "Classic", SelectInScene = "SelectInScene" },
	ReportTypes = { Person = "Person", Experience = "Experience" },
	PlayerAbuseTypes = {
		Swearing = "Swearing",
		Username = "Inappropriate Username",
		Bullying = "Bullying",
		Scamming = "Scamming",
		Dating = "Dating",
		Cheating = "Cheating/Exploiting",
		Personal = "Personal Question",
		Links = "Offsite Links"
	},
	PlayerVoiceAbuseTypes = {
		Swearing = "Swearing",
		Username = "Inappropriate Username",
		Bullying = "Bullying",
		Scamming = "Scamming",
		Dating = "Dating",
		Cheating = "Cheating/Exploiting",
		Personal = "Personal Question"
	},
	InappropriateContentAbuseReason = "Inappropriate Content",
	AbuseMethods = {
		TextChat = "Text Chat",
		VoiceChat = "Voice Chat",
		Other = "Other",
		Avatar = "Avatar"
	}
}
Module.AbuseMethodToVectorMapping = {
	[Module.AbuseMethods.TextChat] = "chat",
	[Module.AbuseMethods.VoiceChat] = "voice",
	[Module.AbuseMethods.Other] = "other",
	[Module.AbuseMethods.Avatar] = "avatar"
}
Module.AnalyticsAbuseMethods = {
	Chat = "Chat",
	Voice = "Voice",
	Other = "Other",
	Game = "Game"
}
Module.AbuseMethodToAnalyticsMapping = {
	[Module.AbuseMethods.TextChat] = Module.AnalyticsAbuseMethods.Chat,
	[Module.AbuseMethods.VoiceChat] = Module.AnalyticsAbuseMethods.Voice,
	[Module.AbuseMethods.Other] = Module.AnalyticsAbuseMethods.Other,
	[Module.AbuseMethods.Avatar] = Module.AnalyticsAbuseMethods.Other
}
Module.AbuseMethodSublabel = {
	TextChat = "This person typed a mean word in text chat",
	VoiceChat = "This person was screaming on top of their lungs",
	Other = "This person is following me, wearing a bad shirt, etc.",
	Avatar = "This person's avatar is wearing offensive clothing"
}
Module.PlayerMenuActions = {
	UpdateAbuseReason = "UpdateAbuseReason",
	UpdateComment = "UpdateComment",
	UpdateMethodOfAbuse = "UpdateMethodOfAbuse",
	UpdateAbuser = "UpdateAbuser",
	UpdatePlayerNameMap = "UpdatePlayerNameMap",
	SetVoiceEnabled = "SetVoiceEnabled",
	ClearState = "ClearState",
	SetShowModalSelector = "SetShowModalSelector",
	SetMenuOpenTimestamp = "SetMenuOpenTimestamp",
	SetPreselectedPlayer = "SetPreselectedPlayer"
}
Module.ReportAnythingActions = {
	ClearAll = "ClearAll",
	ClearAnnotationFlowProperties = "ClearAnnotationFlowProperties",
	SetScreenshotId = "SetScreenshotId",
	SetScreenshotContentId = "SetScreenshotContentId",
	SetAnnotationPoints = "SetAnnotationPoints",
	SetIdentificationResults = "SetIdentificationResults",
	CompleteAttachment = "CompleteAttachment",
	SetAnnotationAreaDimensions = "SetAnnotationAreaDimensions",
	SetAnnotationCircleRadius = "SetAnnotationCircleRadius",
	SetAnnotationOptionSeen = "SetAnnotationOptionSeen"
}
Module.AnalyticsActions = {
	Reset = "Reset",
	SetMenuOpenedTimestamp = "SetMenuOpenedTimestamp",
	IncrementExperiencePersonChanged = "IncrementExperiencePersonChanged",
	IncrementTypeofabuseChanged = "IncrementTypeofabuseChanged",
	IncrementPersonChanged = "IncrementPersonChanged",
	IncrementReasonChanged = "IncrementReasonChanged",
	IncrementCaptureScene = "IncrementCaptureScene",
	SetMemoryRequirementMet = "SetMemoryRequirementMet",
	SetViewportInformation = "SetViewportInformation",
	SetSubmissionCompleted = "SetSubmissionCompleted",
	SetTypeOfAbuseSelection = "SetTypeOfAbuseSelection",
	SetPreselectedAbuseSelection = "SetPreselectedAbuseSelection",
	SetReasonSelection = "SetReasonSelection",
	SetCommentAdded = "SetCommentAdded",
	SwitchToExperienceInitialSelections = "SwitchToExperienceInitialSelections",
	SwitchToPersonInitialSelections = "SwitchToPersonInitialSelections"
}
Module.ReportSuccessToast = {
	ReportAnythingGeneric = "We’ve received your report and will take action soon if needed. Your feedback helps keep our community safe.",
	ChatGeneric = "Thanks for your report! Our moderators will review the chat logs and evaluate what happened.",
	Cheating = "Thanks for your report! We've recorded your report for evaluation.",
	BadUserName = "Thanks for your report! Our moderators will evaluate the username.",
	Place = "Thanks for your report! Our moderators will review the place and make a determination."
}
Module.localizationKeys = {
	ReportType = "Feature.ReportAbuse.Label.ReportType",
	Person = "Feature.ReportAbuse.Label.Person",
	Experience = "Feature.ReportAbuse.Label.Experience",
	SelectInScene = "Feature.ReportAbuse.Action.SelectInScene",
	BuildAReport = "Feature.ReportAbuse.Action.BuildAReport",
	[Module.AbuseMethods.TextChat] = "Feature.ReportAbuse.Label.TextChat",
	[Module.AbuseMethods.VoiceChat] = "Feature.SettingsHub.MethodOfAbuse.VoiceChat.Title",
	[Module.AbuseMethods.Other] = "Feature.SettingsHub.MethodOfAbuse.Other.Title",
	[Module.AbuseMethods.Avatar] = "Feature.ReportAbuse.Label.Avatar",
	[Module.InappropriateContentAbuseReason] = "Feature.ReportAbuse.Label.Content",
	[Module.PlayerAbuseTypes.Swearing] = "Feature.ReportAbuse.Problem.Swearing",
	[Module.PlayerAbuseTypes.Username] = "Feature.ReportAbuse.ProblemSurface.Username",
	[Module.PlayerAbuseTypes.Bullying] = "Feature.ReportAbuse.Problem.Bullying",
	[Module.PlayerAbuseTypes.Scamming] = "Feature.ReportAbuse.Problem.Scamming",
	[Module.PlayerAbuseTypes.Dating] = "Feature.ReportAbuse.Problem.Dating",
	[Module.PlayerAbuseTypes.Cheating] = "Feature.ReportAbuse.Problem.Cheating",
	[Module.PlayerAbuseTypes.Personal] = "Feature.ReportAbuse.Problem.Personal",
	[Module.PlayerAbuseTypes.Links] = "Feature.ReportAbuse.Problem.Links",
	[Module.PlayerVoiceAbuseTypes.Swearing] = "Feature.ReportAbuse.Problem.Swearing",
	[Module.PlayerVoiceAbuseTypes.Username] = "Feature.ReportAbuse.ProblemSurface.Username",
	[Module.PlayerVoiceAbuseTypes.Bullying] = "Feature.ReportAbuse.Problem.Bullying",
	[Module.PlayerVoiceAbuseTypes.Scamming] = "Feature.ReportAbuse.Problem.Scamming",
	[Module.PlayerVoiceAbuseTypes.Dating] = "Feature.ReportAbuse.Problem.Dating",
	[Module.PlayerVoiceAbuseTypes.Cheating] = "Feature.ReportAbuse.Problem.Cheating",
	[Module.PlayerVoiceAbuseTypes.Personal] = "Feature.ReportAbuse.Problem.Personal",
	ReasonForAbuse = "Feature.SettingsHub.Label.ReasonForAbuse",
	AttachScreenshot = "Feature.SettingsHub.Label.AttachScreenshot",
	SceneCaptured = "Feature.SettingsHub.Label.SceneCaptured",
	CaptureScene = "Feature.SettingsHub.Action.CaptureScene",
	MethodOfAbuse = "Feature.SettingsHub.Label.MethodOfAbuse",
	WhichPerson = "Feature.SettingsHub.Label.WhichPlayer",
	ChooseOne = "Feature.SettingsHub.Label.ChooseOne",
	ReportCommentPlaceholder = "Feature.SettingsHub.Label.ReportComment",
	SubmitButton = "Feature.ReportAbuse.Action.Submit",
	FooterInformation1 = "Feature.ReportAbuse.Message.OSACopy1",
	FooterInformation2 = "Feature.ReportAbuse.Message.ReportInformationCopy"
}
Module.InitialIdentificationResults = {
	identifiedAvatars = {},
	identifiedAds = {},
	avatarIDStats = { totalPlayers = 0, checkedPlayers = 0, duration = 0 },
	adIDStats = { totalPlayers = 0, checkedPlayers = 0, duration = 0 }
}
Module.ReportAnythingInitialState = {
	screenshotId = "",
	screenshotContentId = "",
	attachCompleted = false,
	identificationResults = Module.InitialIdentificationResults,
	annotationPoints = {}
}
Module.AnalyticsInitialState = {
	menuEverShown = false,
	menuOpenedUnixTimestampMilliseconds = 0,
	experiencePersonChangeCount = 0,
	typeofabuseChangeCount = 0,
	personChangeCount = 0,
	reasonChangeCount = 0,
	captureSceneCount = 0,
	viewportSizeX = -1,
	viewportSizeY = -1,
	isPortraitMode = false,
	isSubmissionCompleted = false,
	typeofabuseSelection = nil,
	reasonSelection = nil,
	commentAdded = false,
	experiencePersonSelection = nil,
	memoryRequirementMet = -1
}
Module.AnalyticsPersonInitialSelections = {
	typeofabuseSelection = nil,
	reasonSelection = nil,
	commentAdded = false,
	experiencePersonSelection = string.lower(Module.ReportTypes.Person)
}
Module.AnalyticsExpeirenceInitialSelections = {
	commentAdded = false,
	typeofabuseSelection = Module.AnalyticsAbuseMethods.Game,
	reasonSelection = Module.InappropriateContentAbuseReason,
	experiencePersonSelection = string.lower(Module.ReportTypes.Experience)
}
Module.AbuseVector = { Voice = "voice" }
Module.MenuItemHeight = 42
Module.MenuItemHeightTight = 36
Module.FreeCommentsMenuItemHeight = 60
Module.FieldLabelSize = 18
Module.LeftContainerWidth = 240
Module.RightContainerWidth = 300
Module.MenuItemDynamicWidthOffset = 100
Module.FieldLabelSizeSmall = 16
Module.LeftContainerWidthSmall = 100
Module.RightContainerWidthSmall = 180
Module.SmallLayoutThreshold = 540
Module.ReportMenuFontStyle = "Header1"
Module.ReportMenuButtonSize = 36
Module.ReportMenuButtonSizeConsole = 48
Module.InitPersonUIState = {
	comment = "",
	menuContainerWidth = 0,
	allegedAbuserId = nil,
	allegedAbuser = nil,
	abuseReason = nil,
	methodOfAbuse = nil,
	isVoiceEnabled = nil,
	menuOpenedUnixTimestampMilliseconds = nil,
	modalSelectorCellData = nil,
	isModalSelectorShown = nil,
	preselectedPlayer = nil,
	reportType = Module.ReportTypes.Person,
	playerObjects = {}
}
Module.InitExperienceUIState = {
	comment = "",
	menuContainerWidth = 0,
	reportType = Module.ReportTypes.Experience,
	abuseReason = Module.InappropriateContentAbuseReason
}

return Module