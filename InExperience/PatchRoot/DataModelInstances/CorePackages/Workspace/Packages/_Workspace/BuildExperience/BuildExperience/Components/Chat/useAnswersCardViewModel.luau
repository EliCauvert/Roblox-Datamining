-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local LocalizationModule = require(Parent.Localization)
local _ = require(BuildExperience.Chat.chatTypes)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local _ = require(script.Parent.AnswersCardView)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

return function(Frame)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), ReactModule (copy)
	local UseLocalizationResult = UseLocalizationFunction({ answers = LocalizationStringsModule.ANSWER_FORM_ANSWERS })
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseBindingResult2 (copy)
		UseBindingResult2(Frame.AbsoluteSize.Y)
	end, {})
	local Rows = {}
	
	for _, Prompt in Frame.prompts do
		local Answers = {}
		
		if Prompt.customResponseText == nil then
			local SelectedOptionId = Prompt.selectedOptionId
			
			for _, Option in Prompt.question.options do
				if if typeof(SelectedOptionId) == "table" then table.find(SelectedOptionId, Option.id) ~= nil else SelectedOptionId == Option.id then
					table.insert(Answers, {
						title = Option.title,
						description = if Option.description == "" then nil else Option.description
					})
				end
			end
		else
			table.insert(Answers, { title = Prompt.customResponseText })
		end
		table.insert(Rows, { question = Prompt.question.question, answers = Answers })
	end
	return {
		LayoutOrder = Frame.LayoutOrder,
		Size = UseBindingResult:map(function(YOffset): UDim2
			return UDim2.new(1, 0, 0, YOffset)
		end),
		headerText = UseLocalizationResult.answers,
		rows = Rows,
		onContentSizeChanged = UseResult
	}
end