-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local CreatorAgentChatModule = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.CreatorAgentChat)
local _ = require(script.Parent.chatTypes)

return function(p1, p2, p3)
	-- upvalues: CreatorAgentChatModule (copy)
	if p1 == nil or p1.isDone then
		return nil
	end
	local ExtractQuestionsFromToolCallResult = nil
	for ToolCallId, Value in p2.askUserByToolCallId do
		local ToolCall = p1.toolCalls[ToolCallId]
		
		if ToolCall ~= nil and p3.onAnswerSelectedByToolCallId[ToolCallId] ~= nil then
			ExtractQuestionsFromToolCallResult = CreatorAgentChatModule.StudioAskUserTool.extractQuestionsFromToolCall(ToolCall)
			
			if ExtractQuestionsFromToolCallResult ~= nil and ExtractQuestionsFromToolCallResult[Value.currentIndex] ~= nil then
				local Selection = Value.selections[Value.currentIndex]
				local Draft = if Value.drafts then Value.drafts[ExtractQuestionsFromToolCallResult[Value.currentIndex].id] else nil
				assert(Draft ~= nil, "Active answer form requires a question draft")
				
				return {
					draft = Draft,
					sessionId = p1.sessionId,
					question = ExtractQuestionsFromToolCallResult[Value.currentIndex],
					toolCallId = ToolCallId,
					questionIndex = Value.currentIndex,
					questionCount = #ExtractQuestionsFromToolCallResult,
					selectedOptionId = if Selection == nil then nil else Selection.selectedOptionId,
					isSubmitting = Value.isSubmitting == true
				}
			end
		end
	end
	return nil
end