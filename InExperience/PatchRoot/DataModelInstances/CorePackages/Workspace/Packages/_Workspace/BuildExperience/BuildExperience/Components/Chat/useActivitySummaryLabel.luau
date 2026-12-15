local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local _ = require(BuildExperience.Chat.chatTypes)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperiencePromptStallMessageModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptStallMessage)
local FFlagBuildExperienceStepTimerServerTimeModule = require(BuildExperience.Flags.FFlagBuildExperienceStepTimerServerTime)
local UseStepRowsModule = require(script.Parent.useStepRows)
local UseReactiveValueFunction = require(script.Parent.activityLabelHelpers).useReactiveValue
local LocalizeStepLabelFunction = UseStepRowsModule.localizeStepLabel
local UseStepRowsFunction = UseStepRowsModule.useStepRows
local t = {}
local config = {
	assigningTasks = LocalizationStringsModule.CHAT_ASSIGNING_TASKS,
	assistantLoading = LocalizationStringsModule.CHAT_ASSISTANT_LOADING,
	questionComposerAnswer = LocalizationStringsModule.CHAT_QUESTION_COMPOSER_ANSWER,
	questionMultiple = LocalizationStringsModule.CHAT_QUESTION_MULTIPLE,
	questionSingle = LocalizationStringsModule.CHAT_QUESTION_SINGLE,
	tool = LocalizationStringsModule.CHAT_TOOL
}

local function getActivitySummaryLabel(p1, LabelSource, p2, p3, p4, p5, UseContextResult)
	-- upvalues: UseStepRowsModule (copy), LocalizationStringsModule (copy), LocalizeStepLabelFunction (copy)
	local HeaderStep = UseStepRowsModule.getHeaderStep(p1, p2, UseStepRowsModule.getNamedStep(p1.key, p3), p4)
	
	if HeaderStep == nil then
		return LocalizeStepLabelFunction(LabelSource, p1.summaryToolActivity, {
			[LocalizationStringsModule.CHAT_ASSIGNING_TASKS] = p5.assigningTasks,
			[LocalizationStringsModule.CHAT_ASSISTANT_LOADING] = p5.assistantLoading,
			[LocalizationStringsModule.CHAT_QUESTION_COMPOSER_ANSWER] = p5.questionComposerAnswer,
			[LocalizationStringsModule.CHAT_QUESTION_MULTIPLE] = p5.questionMultiple,
			[LocalizationStringsModule.CHAT_QUESTION_SINGLE] = p5.questionSingle
		}, p5.tool, UseContextResult), nil
	else
		return HeaderStep.title, HeaderStep
	end
end

return {
	LABEL_STRINGS = config,
	getActivitySummaryLabel = getActivitySummaryLabel,
	useActivitySummaryLabel = function(p1, p2)
		-- upvalues: UseLocalizationFunction (copy), config (copy), LocalizationStringsModule (copy), FFlagBuildExperiencePromptStallMessageModule (copy), ReactModule (copy), LocalizationRoactContext (copy), UseReactiveValueFunction (copy), t (copy), UseStepRowsFunction (copy), getActivitySummaryLabel (copy), FFlagBuildExperienceStepTimerServerTimeModule (copy)
		local UseLocalizationResult = UseLocalizationFunction({
			assigningTasks = config.assigningTasks,
			assistantLoading = config.assistantLoading,
			assistantStillWorking = LocalizationStringsModule.CHAT_ASSISTANT_STILL_WORKING,
			assistantTakingLonger = if FFlagBuildExperiencePromptStallMessageModule then LocalizationStringsModule.CHAT_ASSISTANT_TAKING_LONGER else nil,
			questionComposerAnswer = config.questionComposerAnswer,
			questionMultiple = config.questionMultiple,
			questionSingle = config.questionSingle,
			tool = config.tool
		})
		local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
		local UseReactiveValueResult = UseReactiveValueFunction(p1.label or "")
		local UseReactiveValueResult1 = UseReactiveValueFunction(p1.activityItems or t)
		local ActivitySummaryLabel, ActivitySummaryLabel2 = getActivitySummaryLabel(p1, UseReactiveValueResult, UseReactiveValueFunction(p1.isLoading or false), UseStepRowsFunction(p1), p2, UseLocalizationResult, UseContextResult)
		
		return {
			label = ActivitySummaryLabel,
			stepId = if ActivitySummaryLabel2 == nil then nil else `{ActivitySummaryLabel2.segmentKey}:{ActivitySummaryLabel2.key}`,
			isStepRunning = ActivitySummaryLabel2 ~= nil and ActivitySummaryLabel2.isRunning,
			stepStartEmittedTime = if FFlagBuildExperienceStepTimerServerTimeModule and ActivitySummaryLabel2 ~= nil then ActivitySummaryLabel2.startEmittedTime else nil,
			labelSource = UseReactiveValueResult,
			activityItems = UseReactiveValueResult1,
			takingLongerText = UseLocalizationResult.assistantTakingLonger,
			stillWorkingText = UseLocalizationResult.assistantStillWorking,
			localizationContext = UseContextResult
		}
	end
}