-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local InExperienceInterventionAnalyticsModule = require(InExperienceIntervention.InExperienceInterventionAnalytics)
local ChatInterventionGenericToastModule = require(InExperienceIntervention.Components.ChatInterventionGenericToast)

local function format(p1, p2, p3)
	if p1 == nil then
		return p3
	else
		local Success, Result = pcall(function()
			-- upvalues: p1 (copy), p2 (copy)
			return p1:Format(p2)
		end)
		
		return if Success and type(Result) == "string" and Result ~= "" then Result else p3
	end
end

return function()
	-- upvalues: ReactModule (copy), LocalizationRoactContext (copy), FoundationModule (copy), ChatInterventionGenericToastModule (copy), InExperienceInterventionAnalyticsModule (copy)
	local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local CreateElementFunction = ReactModule.createElement
	local T = {}
	local VoiceTypingMayBeTurnedOffIfYouBreakTheRules = nil
	
	if UseContextResult == nil then
		VoiceTypingMayBeTurnedOffIfYouBreakTheRules = "Voice typing may be turned off if you break the rules"
	else
		local Str = "Feature.InExperienceIntervention.Heading.VoiceTypingMayBeTurnedOff"
		local Success, Result = pcall(function()
			-- upvalues: UseContextResult (copy), Str (copy)
			return UseContextResult:Format(Str)
		end)
		VoiceTypingMayBeTurnedOffIfYouBreakTheRules = if Success and type(Result) == "string" and Result ~= "" then Result else "Voice typing may be turned off if you break the rules"
	end
	T.toastTitle = VoiceTypingMayBeTurnedOffIfYouBreakTheRules
	local KeepYourWordsKindAndYourCommunitySafe = nil
	
	if UseContextResult == nil then
		KeepYourWordsKindAndYourCommunitySafe = "Keep your words kind and your community safe."
	else
		local Str1 = "Feature.InExperienceIntervention.Description.KeepWordsKindCommunitySafe"
		local Success1, Result1 = pcall(function()
			-- upvalues: UseContextResult (copy), Str1 (copy)
			return UseContextResult:Format(Str1)
		end)
		KeepYourWordsKindAndYourCommunitySafe = if Success1 and type(Result1) == "string" and Result1 ~= "" then Result1 else "Keep your words kind and your community safe."
	end
	T.toastBody = KeepYourWordsKindAndYourCommunitySafe
	T.interventionType = InExperienceInterventionAnalyticsModule.Constants.InterventionTypes.DictationSafetyReminder
	T.toastAppearEventName = InExperienceInterventionAnalyticsModule.Constants.EventTypes.DictationSafetyReminderToastAppeared
	T.toastDismissEventName = InExperienceInterventionAnalyticsModule.Constants.EventTypes.DictationSafetyReminderToastDismissed
	T.iconColor = UseTokensResult.Color.Content.Emphasis.Color3
	
	return CreateElementFunction(ChatInterventionGenericToastModule, T)
end