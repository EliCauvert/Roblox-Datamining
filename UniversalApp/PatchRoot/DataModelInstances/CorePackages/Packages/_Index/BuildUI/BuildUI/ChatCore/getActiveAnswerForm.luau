local CASDataHydrationModule = require(script:FindFirstAncestor("BuildUI").CASDataHydration)
local _ = require(script.Parent.chatTypes)

return function(p1, p2, p3)
	-- upvalues: CASDataHydrationModule (copy)
	if p1 == nil or p1.isDone then
		return nil
	end
	local Draft = nil
	local Selection = nil
	local ExtractQuestionsFromToolCallResult = nil
	for ToolCallId, value in p2.askUserByToolCallId do
		local ToolCall = p1.toolCalls[ToolCallId]
		local NoToolCall: boolean = ToolCall == nil or p3.onAnswerSelectedByToolCallId[ToolCallId] == nil
		
		if not NoToolCall then
			ExtractQuestionsFromToolCallResult = CASDataHydrationModule.StudioAskUserTool.extractQuestionsFromToolCall(ToolCall)
			NoToolCall = ExtractQuestionsFromToolCallResult == nil or ExtractQuestionsFromToolCallResult[value.currentIndex] == nil
		end
		local NoDraft: boolean = NoToolCall
		
		if not NoDraft then
			Selection = value.selections[value.currentIndex]
			Draft = if value.drafts then value.drafts[ExtractQuestionsFromToolCallResult[value.currentIndex].id] else nil
			NoDraft = Draft == nil
		end
		if not NoDraft then
			return {
				draft = Draft,
				sessionId = p1.sessionId,
				question = ExtractQuestionsFromToolCallResult[value.currentIndex],
				toolCallId = ToolCallId,
				questionIndex = value.currentIndex,
				questionCount = #ExtractQuestionsFromToolCallResult,
				selectedOptionId = if Selection == nil then nil else Selection.selectedOptionId,
				isSubmitting = value.isSubmitting == true
			}
		end
	end
	return nil
end