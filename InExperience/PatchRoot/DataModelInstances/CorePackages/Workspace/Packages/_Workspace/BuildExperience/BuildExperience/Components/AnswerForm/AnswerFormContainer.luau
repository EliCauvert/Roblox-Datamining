local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local FFlagBuildExperienceUseFoundationComposerModule = require(BuildExperience.Flags.FFlagBuildExperienceUseFoundationComposer)
local FFlagBuildExperienceAnswerFormStableInputModule = require(BuildExperience.Flags.FFlagBuildExperienceAnswerFormStableInput)
local BuildUIModule = if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI) else nil
local Composer = if FFlagBuildExperienceUseBuildUIModule and not FFlagBuildExperienceUseFoundationComposerModule then require(Parent.AppBlox).Composer else nil
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local AnswerFormViewModule = require(script.Parent.AnswerFormView)
local UseAnswerFormViewModelModule = require(script.Parent.useAnswerFormViewModel)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

local function BuildUIAnswerForm(Frame)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), ReactModule (copy), FFlagBuildExperienceUseFoundationComposerModule (copy), FoundationModule (copy), Composer (copy), BuildUIModule (copy)
	local State = Frame.state
	local UseLocalizationResult = UseLocalizationFunction({
		customOption = LocalizationStringsModule.ANSWER_FORM_CUSTOM_OPTION,
		progress = {
			"CommonUI.Controls.Label.PageCount",
			["current:int"] = if State then State.questionIndex else 0,
			["total:int"] = if State then State.questionCount else 0
		}
	})
	local UseResult = ReactModule.useCallback(function(Frame: Frame)
		-- upvalues: FFlagBuildExperienceUseFoundationComposerModule (upval), ReactModule (upval), FoundationModule (upval), Composer (upval)
		return if FFlagBuildExperienceUseFoundationComposerModule then ReactModule.createElement(FoundationModule.Composer, {
			placeholder = "",
			maxLines = 5,
			LayoutOrder = Frame.LayoutOrder,
			text = Frame.text,
			onChanged = Frame.onChanged,
			onReturnPressed = Frame.onReturnPressed,
			isDisabled = Frame.isDisabled,
			width = UDim.new(1, 0),
			testId = Frame.testId
		}) elseif Composer == nil then nil else ReactModule.createElement(Composer, {
			label = "",
			placeholder = "",
			maxLines = 5,
			LayoutOrder = Frame.LayoutOrder,
			text = Frame.text,
			onChanged = Frame.onChanged,
			isDisabled = Frame.isDisabled,
			width = UDim.new(1, 0),
			size = FoundationModule.Enums.InputSize.Medium,
			variant = FoundationModule.Enums.InputVariant.Utility,
			testId = Frame.testId
		})
	end, {})
	
	return ReactModule.createElement(BuildUIModule.ChatUI.AnswerForm, {
		testIdPrefix = "AnswerForm",
		LayoutOrder = Frame.LayoutOrder,
		state = Frame.state,
		actions = Frame.actions,
		onSubmitText = Frame.onSubmitText,
		onStop = Frame.onStop,
		errorText = Frame.errorText,
		isReadOnly = Frame.isReadOnly,
		formatProgressText = ReactModule.useCallback(function(_, _)
			-- upvalues: UseLocalizationResult (copy)
			return UseLocalizationResult.progress
		end, { UseLocalizationResult.progress }),
		customLabel = UseLocalizationResult.customOption,
		renderCustomInput = if FFlagBuildExperienceUseFoundationComposerModule or Composer ~= nil then UseResult else nil
	})
end

return function(p1)
	-- upvalues: FFlagBuildExperienceUseBuildUIModule (copy), FFlagBuildExperienceAnswerFormStableInputModule (copy), ReactModule (copy), BuildUIAnswerForm (copy), UseAnswerFormViewModelModule (copy), AnswerFormViewModule (copy)
	if FFlagBuildExperienceUseBuildUIModule and FFlagBuildExperienceAnswerFormStableInputModule then
		return ReactModule.createElement(BuildUIAnswerForm, p1)
	else
		local UseAnswerFormViewModelModuleResult = UseAnswerFormViewModelModule(p1)
		
		return if UseAnswerFormViewModelModuleResult == nil then nil else ReactModule.createElement(AnswerFormViewModule, UseAnswerFormViewModelModuleResult)
	end
end