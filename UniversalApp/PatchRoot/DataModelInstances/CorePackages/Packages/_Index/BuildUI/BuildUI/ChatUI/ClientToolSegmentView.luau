local BuildUI = script:FindFirstAncestor("BuildUI")
local ReactModule = require(BuildUI.Parent.React)
local AnswersCardModule = require(script.Parent.AnswersCard)
local AskUserCardModule = require(script.Parent.AskUserCard)
local _ = require(BuildUI.ChatCore)
local _ = require(BuildUI.ChatCore.chatTypes)
local _ = require(script.Parent.types)
local PlanProposalCardModule = require(script.Parent.PlanProposalCard)

return function(Frame: Frame)
	-- upvalues: ReactModule (copy), AnswersCardModule (copy), AskUserCardModule (copy), PlanProposalCardModule (copy)
	local Segment = Frame.segment
	local LocalToolActions = Frame.localToolActions
	local ToolCallId = Segment.toolCallId
	
	return if Segment.answeredPrompts == nil or #Segment.answeredPrompts <= 0 then if Segment.answerStackPrompt == nil then if Segment.planProposal == nil then if Segment.devProductProposal == nil or Frame.renderDevProductCard == nil then nil else Frame.renderDevProductCard(Segment.devProductProposal, Segment.isActive, if Frame.isReadOnly == true or LocalToolActions.onDevProductApprovedByToolCallId == nil then nil else LocalToolActions.onDevProductApprovedByToolCallId[ToolCallId], if Frame.isReadOnly == true or LocalToolActions.onDevProductRejectedByToolCallId == nil then nil else LocalToolActions.onDevProductRejectedByToolCallId[ToolCallId], Frame.LayoutOrder) else ReactModule.createElement(PlanProposalCardModule, {
		LayoutOrder = Frame.LayoutOrder,
		planProposal = Segment.planProposal,
		isActive = Segment.isActive,
		isReadOnly = Frame.isReadOnly,
		onPlanAccepted = if Frame.isReadOnly == true then nil else LocalToolActions.onPlanAcceptedByToolCallId[ToolCallId],
		renderMarkdown = Frame.renderMarkdown
	}) elseif Frame.hideActiveAskUserCard == true and Segment.isActive then nil else ReactModule.createElement(AskUserCardModule, {
		LayoutOrder = Frame.LayoutOrder,
		prompt = Segment.answerStackPrompt,
		isActive = Segment.isActive,
		onAnswerSelected = if Frame.isReadOnly == true then nil else LocalToolActions.onAnswerSelectedByToolCallId[ToolCallId],
		onAnswerConfirmed = if Frame.isReadOnly == true then nil else LocalToolActions.onAnswerConfirmedByToolCallId[ToolCallId]
	}) else ReactModule.createElement(AnswersCardModule, {
		LayoutOrder = Frame.LayoutOrder,
		prompts = Segment.answeredPrompts
	})
end