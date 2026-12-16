local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(BuildUI.CASDataHydration)
local ChatHostModule = require(BuildUI.ChatHost)
local Button = FoundationModule.Button
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local config = {
	affordance = FoundationModule.Enums.StateLayerAffordance.None
}

local function _(List, p1): boolean
	if List == nil then
		return false
	end
	if type(List) == "string" then
		return List == p1
	end
	for _, value in List do
		if value == p1 then
			return true
		end
	end
	return false
end

return function(Frame)
	-- upvalues: ReactModule (copy), View (copy), config (copy), Text (copy), Button (copy), ChatHostModule (copy), ButtonVariant (copy), InputSize (copy)
	local Prompt = Frame.prompt
	local Question = Prompt.question
	local HasOnAnswerSelected: boolean = Frame.isActive ~= false and Frame.onAnswerSelected ~= nil
	local Elements = {}
	local Flag = nil
	
	for LayoutOrder, option in Question.options do
		local SelectedOptionId = Prompt.selectedOptionId
		local Id = option.id
		
		if SelectedOptionId == nil then
			Flag = false
		elseif type(SelectedOptionId) == "string" then
			Flag = SelectedOptionId == Id
		else
			Flag = false
			
			for _, value in SelectedOptionId do
				if value == Id then
					Flag = true
					break
				end
			end
		end
		local IsNotDescriptionMatch: boolean = option.description ~= nil and option.description ~= ""
		Elements[`Option{LayoutOrder}`] = ReactModule.createElement(View, {
			LayoutOrder = LayoutOrder,
			onActivated = if HasOnAnswerSelected then function()
				-- upvalues: Frame (copy), Question (copy), option (copy)
				if Frame.onAnswerSelected ~= nil then
					Frame.onAnswerSelected(Question, option)
				end
			end else nil,
			stateLayer = if HasOnAnswerSelected then nil else config,
			tag = if Flag then "col gap-xxsmall size-full-0 auto-y padding-medium stroke-standard stroke-contrast radius-large bg-surface-0" else "col gap-xxsmall size-full-0 auto-y padding-medium stroke-standard stroke-default radius-large bg-surface-0",
			testId = `ChatUI.AskUser.Option.{LayoutOrder}`
		}, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y text-title-small text-wrap text-align-x-left content-emphasis",
				Text = option.title
			}),
			Description = if IsNotDescriptionMatch then ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
				Text = option.description,
				testId = `ChatUI.AskUser.Option.{LayoutOrder}.Description`
			}) else nil
		})
	end
	local IsNotCustomResponseTextMatch: boolean = Prompt.customResponseText ~= nil and Prompt.customResponseText ~= ""
	local HasOnAnswerConfirmed: boolean = HasOnAnswerSelected and (Question.responseType == "multi_select" and Frame.onAnswerConfirmed ~= nil)
	
	return ReactModule.createElement(View, {
		tag = "col gap-small size-full-0 auto-y padding-large bg-surface-0 stroke-standard stroke-default radius-large",
		testId = "ChatUI.AskUserCard",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Prompt = ReactModule.createElement(Text, {
			LayoutOrder = 1,
			tag = "size-full-0 auto-y text-title-small content-emphasis text-wrap text-align-x-left",
			testId = "ChatUI.AskUser.Question",
			Text = Question.question
		}),
		Options = if #Question.options > 0 then ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "col gap-small size-full-0 auto-y"
		}, Elements) else nil,
		CustomResponse = if IsNotCustomResponseTextMatch then ReactModule.createElement(Text, {
			LayoutOrder = 3,
			tag = "size-full-0 auto-y text-body-small content-default text-wrap text-align-x-left",
			testId = "ChatUI.AskUser.CustomResponse",
			Text = Prompt.customResponseText
		}) else nil,
		Confirm = if HasOnAnswerConfirmed then ReactModule.createElement(Button, {
			LayoutOrder = 4,
			testId = "ChatUI.AskUser.Confirm",
			text = ChatHostModule.Translator:FormatByKey(ChatHostModule.ChatStringKeys.ANSWER_STACK_SUBMIT),
			variant = ButtonVariant.Emphasis,
			size = InputSize.Small,
			onActivated = function()
				-- upvalues: Frame (copy)
				if Frame.onAnswerConfirmed ~= nil then
					Frame.onAnswerConfirmed()
				end
			end
		}) else nil
	})
end