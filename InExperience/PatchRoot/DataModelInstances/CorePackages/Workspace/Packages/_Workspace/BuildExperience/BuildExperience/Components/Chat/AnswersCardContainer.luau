local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local BuildUIModule = if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI) else nil
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local AnswersCardViewModule = require(script.Parent.AnswersCardView)
local UseAnswersCardViewModelModule = require(script.Parent.useAnswersCardViewModel)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

local function BuildUIAnswersCard(Frame)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), ReactModule (copy), BuildUIModule (copy)
	return ReactModule.createElement(BuildUIModule.ChatUI.AnswersCard, {
		testId = "AnswersCard",
		LayoutOrder = Frame.LayoutOrder,
		prompts = Frame.prompts,
		headerText = UseLocalizationFunction({ answers = LocalizationStringsModule.ANSWER_FORM_ANSWERS }).answers
	})
end

return function(p1)
	-- upvalues: FFlagBuildExperienceUseBuildUIModule (copy), ReactModule (copy), BuildUIAnswersCard (copy), UseAnswersCardViewModelModule (copy), AnswersCardViewModule (copy)
	return if FFlagBuildExperienceUseBuildUIModule then ReactModule.createElement(BuildUIAnswersCard, p1) else ReactModule.createElement(AnswersCardViewModule, (UseAnswersCardViewModelModule(p1)))
end