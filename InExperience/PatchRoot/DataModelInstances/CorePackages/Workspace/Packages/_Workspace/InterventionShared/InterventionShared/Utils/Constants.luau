-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return {
	InitialUIState = {
		treatmentType = "none",
		isShown = false,
		dispatchTimestamp = 0,
		detail = {}
	},
	UIStateActions = { ToggleNotificationDialog = "ToggleNotificationDialog" },
	EXP_INTERV_SIGNAL_NAMESPACE = "ExperienceIntervention",
	FEATURE_INTERV_SIGNAL_NAMESPACE = "FeatureIntervention",
	ChatNudgeDialogSelectionGroup = "ChatNudgeCustomDialog",
	TreatmentType = {
		ChatNudgeToast = "nudgeToast",
		ChatNudgeDialog = "nudgeDialog",
		ChatNudgeDialogV2 = "nudgeDialogV2",
		ChatTimeoutDialog = "timeoutDialog",
		ChatTimeoutDialogV2 = "timeoutDialogV2",
		ChatTimeoutChatAttempt = "timeoutChatAttempt",
		ChatTimeoutGameJoin = "timeoutGameJoin",
		PartyChatNudgeDialog = "partyChatNudgeDialog",
		PartyChatTimeoutDialog = "partyChatTimeoutDialog",
		BackendDriven = "BackendDriven",
		UniversalFeatureRestriction = "universalFeatureRestriction",
		DictationSafetyReminderToast = "dictationSafetyReminderToast",
		None = "none"
	},
	AbuseVectorType = {
		ExperienceChat = "experience_chat",
		PartyChat = "party_chat",
		RobloxExperienceKick = "roblox_experience_kick",
		AgeVerification = "age_verification",
		Voice = "voice"
	},
	NotificationDialogType = { Nudge = "nudge", Timeout = "timeout" },
	NotificationModalType = { Dialog = "dialog", Toast = "toast" },
	PunishmentTypeDescription = {
		ChatTimeout = "Chat Timeout",
		ChatNudge = "Chat Nudge",
		CommunicationNudge = "Communication Nudge",
		CommunicationTimeout = "Communication Timeout"
	},
	TIMEOUT_INLINE_HEIGHT = 36,
	TIMEOUT_MISTATE_FRAME_WIDTH = 220,
	TIMEOUT_LINK_FRAME_WIDTH = 200,
	MAX_CHARACTERS_IN_SHORT_LINE = 30,
	MAX_CHARACTERS_IN_LONG_LINE = 45,
	TOP_BUTTON_PADDING = 20,
	STANDARD_PADDING = 16,
	CORNER_RADIUS = 8,
	VIOLATION_HEIGHT = 56,
	SMALL_SCREEN_THRESHOLD = 400,
	SCROLL_BAR_WIDTH = 12,
	UNIBAR_HEIGHT = 48,
	DIALOG_HEADER_HEIGHT = 48,
	InterventionPlacementType = {
		InApp = "InApp",
		InExperience = "InExperience",
		Unknown = "Unknown"
	},
	localizationKeys = {
		LetUsKnowLinkText = "Feature.InExperienceIntervention.Action.LetUsKnow",
		IUnderstandText = "Feature.InExperienceIntervention.Action.Understand",
		BeRespectfulText = "Feature.InExperienceIntervention.Description.BeRespectful",
		ChatDisabledText = "Feature.InExperienceIntervention.Description.ChatDisabled",
		TextChatMayBeSuspendedText = "Feature.InExperienceIntervention.Description.TextChatMayBeSuspended",
		LoseAccessText = "Feature.InExperienceIntervention.Description.LoseAccess",
		MistakeText = "Feature.InExperienceIntervention.Description.Mistake",
		CannotChatText = "Feature.InExperienceIntervention.Heading.CannotChat",
		ChatBreaksRulesText = "Feature.InExperienceIntervention.Heading.ChatBreaksRules",
		ChatSuspendedText = "Feature.InExperienceIntervention.Heading.ChatSuspended",
		FeedbackHelpsText = "Feature.InExperienceIntervention.Description.FeedbackHelps",
		TakeALookText = "Feature.InExperienceIntervention.Heading.TakeALook",
		DisclaimerText = "Feature.InExperienceIntervention.Description.Disclaimer",
		ChatIncludesText = "Feature.InExperienceIntervention.Description.ChatIncludes",
		CannotSendText = "Feature.InExperienceIntervention.Description.CannotSend",
		CannotSend1MinText = "Feature.InExperienceIntervention.Description.CannotSend1Min",
		CannotSend1HourText = "Feature.InExperienceIntervention.Description.CannotSend1Hour",
		CannotSendHoursText = "Feature.InExperienceIntervention.Description.CannotSendHours",
		CannotSend1DayText = "Feature.InExperienceIntervention.Description.CannotSend1Day",
		CannotSendDaysText = "Feature.InExperienceIntervention.Description.CannotSendDays",
		TextChatSuspensionText = "Feature.InExperienceIntervention.Heading.TextChatSuspension",
		MayLoseAccessText = "Feature.InExperienceIntervention.Description.MayLoseAccess",
		EndsOnText = "Feature.InExperienceIntervention.Label.EndsOn",
		CompleteText = "Feature.InExperienceIntervention.Label.Complete",
		ReportMistakeText = "Feature.NotApproved.Action.ReportMistake",
		ReasonText = "Feature.NotApproved.Label.Reason",
		ModeratorNoteLabel = "Feature.NotApproved.Label.ModeratorNote",
		OkText = "Feature.AppealsPortal.Action.OK",
		AccountStatusTitleText = "Feature.SafetyDashboard.Heading.AccountStatus.V2"
	}
}