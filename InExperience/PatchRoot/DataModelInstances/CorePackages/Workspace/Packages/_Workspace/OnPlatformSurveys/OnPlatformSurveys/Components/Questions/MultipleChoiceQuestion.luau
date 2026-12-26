-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local List = FoundationModule.List
local ListItemInputType = FoundationModule.Enums.ListItemInputType
local TextInput = FoundationModule.TextInput
local View = FoundationModule.View
local FFlagInlineSurveyChoiceTextEntry = require(Parent.SharedFlags).FFlagInlineSurveyChoiceTextEntry
local InlineSurveyHelpersModule = require(OnPlatformSurveys.Utils.inlineSurveyHelpers)
local InlineQuestionTypeModule = require(OnPlatformSurveys.Enums.InlineQuestionType)
local _ = require(OnPlatformSurveys.Types.InlineSurveyTypes)
local T = {}
local T1 = {}

return ReactModule.memo(function(p1)
	-- upvalues: InlineQuestionTypeModule (copy), T1 (copy), ReactModule (copy), T (copy), List (copy), FFlagInlineSurveyChoiceTextEntry (copy), InlineSurveyHelpersModule (copy), ListItemInputType (copy), TextInput (copy), View (copy)
	local Question = p1.question
	local Answer = p1.answer
	local OnAnswerChangedFunction = p1.onAnswerChanged
	local IsIsDisabled = p1.isDisabled == true
	local IsTypeMatch = Question.type == InlineQuestionTypeModule.MultipleChoiceMulti
	local Choices = Question.choices or T1
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Answer (copy), T (upval)
		local T1 = {}
		
		for _, Value in Answer.choiceIds or T do
			T1[Value] = true
		end
		return T1
	end, { Answer })
	local UseRefResult = ReactModule.useRef(Answer)
	UseRefResult.current = Answer
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Choices (copy), ReactModule (upval), List (upval), FFlagInlineSurveyChoiceTextEntry (upval), IsIsDisabled (copy), OnAnswerChangedFunction (copy), InlineSurveyHelpersModule (upval), Answer (copy), IsTypeMatch (copy), ListItemInputType (upval), UseMemoResult (copy), TextInput (upval), UseRefResult (copy)
		local Elements = {}
		
		for i, Choice in Choices do
			local Id = Choice.id
			Elements[string.format("Choice_%d_%s", i, Id)] = ReactModule.createElement(List.Item, {
				title = Choice.label,
				LayoutOrder = if FFlagInlineSurveyChoiceTextEntry then i * 2 else i,
				onActivated = {
					onActivated = function()
						-- upvalues: IsIsDisabled (upval), OnAnswerChangedFunction (upval), InlineSurveyHelpersModule (upval), Answer (upval), Id (copy), IsTypeMatch (upval), FFlagInlineSurveyChoiceTextEntry (upval)
						if not IsIsDisabled then
							OnAnswerChangedFunction({
								choiceIds = InlineSurveyHelpersModule.toggleChoice(Answer, Id, IsTypeMatch),
								choiceTexts = if FFlagInlineSurveyChoiceTextEntry then Answer.choiceTexts else nil
							})
						end
					end,
					inputType = if IsTypeMatch then ListItemInputType.Checkbox else ListItemInputType.Radio,
					isChecked = UseMemoResult[Id] == true
				}
			})
			
			if FFlagInlineSurveyChoiceTextEntry and Choice.requiresText == true then
				Elements[string.format("ChoiceText_%d_%s", i, Id)] = ReactModule.createElement(TextInput, {
					label = "",
					text = if Answer.choiceTexts == nil then "" else Answer.choiceTexts[Id] or "",
					width = UDim.new(1, 0),
					isDisabled = IsIsDisabled,
					LayoutOrder = i * 2 + 1,
					onChanged = function(p2)
						-- upvalues: IsIsDisabled (upval), UseRefResult (upval), Id (copy), OnAnswerChangedFunction (upval)
						if not IsIsDisabled then
							local Current = UseRefResult.current
							local T = if Current.choiceTexts == nil then {} else table.clone(Current.choiceTexts)
							T[Id] = p2
							OnAnswerChangedFunction({ choiceIds = Current.choiceIds, choiceTexts = T })
						end
					end
				})
			end
		end
		return Elements
	end, {
		Choices, Answer, UseMemoResult, IsTypeMatch, IsIsDisabled,
		OnAnswerChangedFunction
	})
	
	return ReactModule.createElement(View, {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder
	}, {
		Choices = ReactModule.createElement(List.Root, {
			LayoutOrder = 1,
			hasDivider = { hasDivider = true, isInset = false },
			isContained = { isContained = false, hasMargin = false }
		}, UseMemoResult1)
	})
end)