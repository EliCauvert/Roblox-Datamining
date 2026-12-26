-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local LocalPlayer = game:GetService("Players").LocalPlayer
local CryoModule = require(Parent.Cryo)
local NewResult = require(Parent.RobloxAppLocales).Localization.new(game:GetService("LocalizationService").RobloxLocaleId)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(InterventionShared.Utils.Types)

return function(List, p1)
	-- upvalues: LocalPlayer (copy), NewResult (copy), UseLocalizationFunction (copy), CryoModule (copy)
	local LabelTranslationKey = if p1 then p1.labelTranslationKey else nil
	local ShouldAddPlayerName = if p1 then p1.shouldAddPlayerName else nil
	local FeatureInExperienceInterventionLabelPlayers = {}
	local T = {}
	
	if LabelTranslationKey and LabelTranslationKey ~= "" then
		T[LabelTranslationKey] = "Feature.NotApproved." .. LabelTranslationKey
	end
	for _, Value in List do
		local UtteranceText = Value.utteranceText
		table.insert(FeatureInExperienceInterventionLabelPlayers, if LocalPlayer and ShouldAddPlayerName then NewResult:Format("Feature.InExperienceIntervention.Label.Player", { username = LocalPlayer.Name, evidence = UtteranceText }) else UtteranceText)
		T[Value.labelTranslationKey] = "Feature.NotApproved." .. Value.labelTranslationKey
	end
	local UseLocalizationResult = UseLocalizationFunction(T)
	local T1 = {}
	
	for i, _ in T do
		local UseLocalizationResultEntry = UseLocalizationResult[i]
		
		if UseLocalizationResultEntry and UseLocalizationResultEntry ~= "" then
			T1[UseLocalizationResultEntry] = true
		end
	end
	return {
		textItems = CryoModule.List.reverse(FeatureInExperienceInterventionLabelPlayers),
		abuseTypes = CryoModule.Dictionary.keys(T1)
	}
end