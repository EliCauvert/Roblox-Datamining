-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local LocalizationService = game:GetService("LocalizationService")
local UtilityModule = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Settings.Utility)
local Localization = require(game:GetService("CorePackages").Workspace.Packages.InExperienceLocales).Localization
local Map = { [1] = "On", [2] = "Off" }

return function(p1, p2, Callback)
	-- upvalues: Localization (copy), LocalizationService (copy), UtilityModule (copy), Map (copy)
	local NewLocalization = Localization.new(LocalizationService.RobloxLocaleId)
	local TranslationPlayerChoiceSettingsGameSettingsPlayerChoiceSettingLabel = NewLocalization:Format("Translation.PlayerChoiceSettings.GameSettings.PlayerChoiceSettingLabel")
	local TranslationPlayerChoiceSettingsGameSettingsPlayerChoiceSettingDescription = NewLocalization:Format("Translation.PlayerChoiceSettings.GameSettings.PlayerChoiceSettingDescription")
	local A: number = if LocalizationService:GetIsLoadingInternalTranslations() then 1 else 2
	p1.PlayerChoiceTranslationFrame, p1.PlayerChoiceSettingLabel, p1.PlayerChoiceSettingMode = UtilityModule:AddNewRow(p1, TranslationPlayerChoiceSettingsGameSettingsPlayerChoiceSettingLabel, "Selector", Map, A, nil, TranslationPlayerChoiceSettingsGameSettingsPlayerChoiceSettingDescription)
	p1.PlayerChoiceTranslationFrame.LayoutOrder = p2.PlayerChoiceTranslationFrame
	p1.PlayerChoiceSettingMode.IndexChanged:connect(function(p3)
		-- upvalues: A (copy), LocalizationService (upval), Callback (copy)
		local NewIsLoadingInternalTranslations = p3 == 1
		local Enabled = A == 1
		LocalizationService:IsLoadingInternalTranslationsSettingChanged(NewIsLoadingInternalTranslations)
		Callback("player_choice_translation", Enabled, NewIsLoadingInternalTranslations)
	end)
	
	return p1.PlayerChoiceTranslationFrame, p1.PlayerChoiceSettingLabel, p1.PlayerChoiceSettingMode
end