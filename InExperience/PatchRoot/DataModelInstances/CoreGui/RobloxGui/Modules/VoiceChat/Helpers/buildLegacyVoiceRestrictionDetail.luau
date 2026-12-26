-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local CorePackages = game:GetService("CorePackages")
local _ = require(CorePackages.Workspace.Packages.ModerationCommon.Types)
local _ = require(CorePackages.Workspace.Packages.UniversalFeatureRestrictions)
local _ = require(CorePackages.Workspace.Packages.VoiceChat.createVoiceRestrictionController)
local ConstantsModule = require(script.Parent.Parent.Constants)
local FStringProactiveVoiceNudgeCopyVariantModule = require(script.Parent.Parent.Flags.FStringProactiveVoiceNudgeCopyVariant)
local FStringProactiveVoiceTimeoutCopyVariantModule = require(script.Parent.Parent.Flags.FStringProactiveVoiceTimeoutCopyVariant)

return function(p1)
	-- upvalues: FStringProactiveVoiceNudgeCopyVariantModule (copy), ConstantsModule (copy), FStringProactiveVoiceTimeoutCopyVariantModule (copy)
	local Settings = p1.settings
	local FormatFunction = p1.format
	local IsoDate = ""
	local v1: string? = nil
	local PunishmentTypeDescription = nil
	local FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogBodyNudgeWarning = nil
	local FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogTitleNudgeWarning = nil
	
	if Settings then
		if Settings.bannedUntil then
			local Largest = math.max(1, (math.ceil((Settings.bannedUntil.Seconds - p1.now) / 60)))
			PunishmentTypeDescription = "timeout"
			
			if Settings.banReason == ConstantsModule.BAN_REASON.NUDGE_V3 and FStringProactiveVoiceTimeoutCopyVariantModule == "VariantA" then
				FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogBodyNudgeWarning = FormatFunction("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogBody.Suspended")
				FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogTitleNudgeWarning = if Largest == 1 then FormatFunction("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Suspended.Minute") else FormatFunction("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Suspended.Minutes", { number = Largest })
				v1 = "SendFeedback"
			else
				FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogBodyNudgeWarning = FormatFunction("Feature.UniversalFeatureRestrictions.Generic.DialogBody.Suspended")
				FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogTitleNudgeWarning = FormatFunction(if Largest == 1 then "Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Suspended.Minute" else "Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Suspended.Minutes", {
					abuseVector = FormatFunction("Feature.UniversalFeatureRestrictions.AbuseVector.LabelName.Voice"),
					number = Largest
				})
			end
			IsoDate = DateTime.fromUnixTimestamp(Settings.bannedUntil.Seconds):ToIsoDate()
		else
			PunishmentTypeDescription = "ban"
			FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogBodyNudgeWarning = FormatFunction("Feature.UniversalFeatureRestrictions.Generic.DialogBody.Banned")
			FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogTitleNudgeWarning = FormatFunction("Feature.UniversalFeatureRestrictions.Generic.DialogTitle.Banned", {
				abuseVector = FormatFunction("Feature.UniversalFeatureRestrictions.AbuseVector.Lowercase.LabelName.Voice")
			})
		end
	else
		PunishmentTypeDescription = "nudge"
		
		if FStringProactiveVoiceNudgeCopyVariantModule == "VariantA" then
			FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogBodyNudgeWarning = FormatFunction("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogBody.Nudge.Warning")
			FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogTitleNudgeWarning = FormatFunction("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Nudge.Warning")
			v1 = "SendFeedback"
		elseif FStringProactiveVoiceNudgeCopyVariantModule == "VariantB" then
			FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogBodyNudgeWarning = FormatFunction("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogBody.Nudge.RememberRules")
			FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogTitleNudgeWarning = FormatFunction("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Nudge.RememberRules")
			v1 = "SendFeedback"
		else
			FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogBodyNudgeWarning = FormatFunction("Feature.UniversalFeatureRestrictions.Generic.DialogBody.Nudge")
			FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogTitleNudgeWarning = FormatFunction("Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Nudge", {
				abuseVector = FormatFunction("Feature.UniversalFeatureRestrictions.AbuseVector.Lowercase.LabelName.Voice")
			})
		end
	end
	return {
		punishmentId = 0,
		interventionId = "",
		messageToUser = "",
		acknowledgeable = false,
		beginDate = "",
		verificationCategory = "",
		consequenceTransparencyMessage = "",
		showAppealsProcessLink = false,
		isForeshadowingConsequenceEnabled = false,
		showUGCAvatarGuidelinesLink = false,
		labelTranslationKey = "",
		punishedUserId = p1.userId,
		title = FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogTitleNudgeWarning,
		body = FeatureUniversalFeatureRestrictionsAbuseVectorVoiceDialogBodyNudgeWarning,
		punishmentTypeDescription = PunishmentTypeDescription,
		endDate = IsoDate,
		badUtterances = {},
		context = {}
	}, v1
end