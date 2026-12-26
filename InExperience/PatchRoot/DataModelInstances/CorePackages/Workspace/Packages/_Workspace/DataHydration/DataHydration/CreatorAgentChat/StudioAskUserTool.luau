-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.8ms ]]

local _ = require(script.Parent.types)
local HttpService = game:GetService("HttpService")
local Config = {
	single_select = "single_select",
	multi_select = "multi_select",
	free_text = "free_text"
}

local function valueLooksLikeToolName(Text: string): boolean --[[ Line: 74 | Recovered 14 calls inlined by the compiler ]]
	return typeof(Text) == "string" and string.lower(Text) == "ask_user"
end

local function getQuestionsPayload(Entry) --[[ Line: 78 | Recovered 1 call inlined by the compiler ]]
	return if typeof(Entry) == "table" then if typeof(Entry[1]) == "table" then Entry elseif typeof(Entry.questions) == "table" then Entry.questions elseif typeof(Entry.data) == "table" then Entry.data else nil else nil
end

local function resolveResponseType(ResponseType, Count: number) --[[ Line: 98 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config (copy)
	local Setting = if typeof(ResponseType) == "string" then Config[ResponseType] else nil
	
	return if Setting == nil then if Count > 0 then "single_select" else "free_text" else Setting
end

local function toAnswerQuestions(RawInput)
	-- upvalues: Config (copy), resolveResponseType (copy), getQuestionsPayload (copy)
	local QuestionsPayload = getQuestionsPayload(RawInput)
	
	if typeof(QuestionsPayload) ~= "table" then
		return nil
	end
	local List = {}
	
	for i, Value in QuestionsPayload do
		if typeof(Value) == "table" and typeof(Value.question) == "string" then
			local Options = {}
			local Options1 = Value.options
			
			if typeof(Options1) == "table" then
				for i1, Value1 in Options1 do
					if typeof(Value1) == "table" and typeof(Value1.optionText) == "string" then
						table.insert(Options, {
							id = `q{i}-o{i1}`,
							title = Value1.optionText,
							description = if typeof(Value1.clarificationText) == "string" then Value1.clarificationText else ""
						})
					end
				end
			end
			local ResponseType = Value.responseType
			local CountOptions = #Options
			table.insert(List, {
				id = `q{i}`,
				question = Value.question,
				options = Options,
				responseType = resolveResponseType(ResponseType, CountOptions)
			})
		end
	end
	return if #List > 0 then List else nil
end

local function decodePersistedToolResultText(p1)
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, p1)
	
	return if Success and typeof(Result) == "table" and typeof(Result.text) == "string" then Result.text else nil
end

local function getPersistedToolResultText(ToolCall)
	-- upvalues: HttpService (copy)
	if ToolCall.content == nil then
		return nil
	end
	local List = {}
	
	for _, Value in ToolCall.content do
		if Value.type == "content" and Value.content ~= nil then
			local Content = Value.content
			
			if Content.type == "text" and typeof(Content.text) == "string" then
				local Success, Result = pcall(HttpService.JSONDecode, HttpService, Content.text)
				local Text = if Success and typeof(Result) == "table" and typeof(Result.text) == "string" then Result.text else nil
				
				if Text ~= nil and Text ~= "" then
					table.insert(List, Text)
				end
			end
		end
	end
	return if #List > 0 then table.concat(List) else nil
end

local function formatToolResultText(List)
	-- upvalues: HttpService (copy)
	local List1 = {}
	
	for _, Value in List do
		local Options = Value.options
		
		if Options == nil or #Options <= 0 then
			if Value.option ~= nil then
				local Option1 = Value.option
				table.insert(List1, {
					questionId = Value.question.id,
					selectedOptionId = Option1.id,
					content = Option1.title
				})
			elseif Value.customResponseText ~= nil then
				table.insert(List1, {
					questionId = Value.question.id,
					content = Value.customResponseText
				})
			end
		else
			local SelectedOptionId = {}
			local List2 = {}
			
			for _, Option in Options do
				table.insert(SelectedOptionId, Option.id)
				table.insert(List2, Option.title)
			end
			table.insert(List1, {
				questionId = Value.question.id,
				selectedOptionId = SelectedOptionId,
				content = table.concat(List2, ", ")
			})
		end
	end
	return HttpService:JSONEncode({ answers = List1 })
end

local function findSelectedOptionById(p1, Id)
	if Id == nil then
		return nil
	end
	for _, Option in p1.options do
		if Option.id == Id then
			return Option
		end
	end
	return nil
end

local function findSelectedOptionsByIds(Question, SelectedOptionId)
	local T = {}
	
	for _, Option in Question.options do
		T[Option.id] = Option
	end
	local List = {}
	
	for _, Value in SelectedOptionId do
		local Entry = T[Value]
		
		if Entry == nil then
			return nil
		end
		table.insert(List, Entry)
	end
	return List
end

local function normalizeSelectedOptionId(SelectedOptionId)
	if typeof(SelectedOptionId) == "string" then
		return SelectedOptionId
	end
	if typeof(SelectedOptionId) ~= "table" then
		return nil
	end
	local List = {}
	
	for _, Value in SelectedOptionId do
		if typeof(Value) ~= "string" then
			return nil
		end
		table.insert(List, Value)
	end
	return if #List > 0 then List else nil
end

local function getAnswersByQuestionId(p2)
	-- upvalues: HttpService (copy), normalizeSelectedOptionId (copy)
	local T = {}
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, p2)
	
	if not Success or typeof(Result) ~= "table" then
		return T
	end
	local Answers = Result.answers
	
	if typeof(Answers) ~= "table" then
		return T
	end
	for _, Answer in Answers do
		if typeof(Answer) == "table" and typeof(Answer.questionId) == "string" and typeof(Answer.content) == "string" then
			T[Answer.questionId] = {
				questionId = Answer.questionId,
				selectedOptionId = normalizeSelectedOptionId(Answer.selectedOptionId),
				content = Answer.content
			}
		end
	end
	return T
end

local function getPromptFromToolResult(Question, p3, ToolCallId, CallOrder)
	-- upvalues: findSelectedOptionsByIds (copy)
	if p3 == nil then
		return nil
	end
	local SelectedOptionId = p3.selectedOptionId
	
	if typeof(SelectedOptionId) == "table" then
		return if findSelectedOptionsByIds(Question, SelectedOptionId) == nil then nil else {
			question = Question,
			selectedOptionId = SelectedOptionId,
			toolCallId = ToolCallId,
			callOrder = CallOrder
		}
	end
	local v1 = nil
	if SelectedOptionId == nil then
		v1 = nil
	else
		v1 = nil
		
		for _, Option in Question.options do
			if Option.id == SelectedOptionId then
				v1 = Option
				break
			end
		end
	end
	return if SelectedOptionId == nil or v1 ~= nil then {
		question = Question,
		selectedOptionId = if v1 == nil then nil else v1.id,
		customResponseText = if v1 == nil then p3.content else nil,
		toolCallId = ToolCallId,
		callOrder = CallOrder
	} else nil
end

local function getToolCallOrder(p4, ToolCallId)
	if p4.activityItems ~= nil then
		for i, ActivityItem in p4.activityItems do
			if ActivityItem.kind == "tool_call" and ActivityItem.toolCallId == ToolCallId then
				return i
			end
		end
	end
	local List = {}
	
	for ToolCall in p4.toolCalls do
		table.insert(List, ToolCall)
	end
	table.sort(List)
	
	for i, Value in List do
		if Value == ToolCallId then
			return i
		end
	end
	return 0
end

return {
	TOOL_NAME = "ask_user",
	CANCELLATION_TEXT = "User cancelled answering the question",
	LOCAL_TOOL_DEFINITION = {
		name = "ask_user",
		inputSchema = {
			type = "array",
			items = {
				type = "object",
				required = { "question", "options" },
				properties = {
					question = { type = "string" },
					responseType = {
						type = "string",
						enum = { "single_select", "multi_select", "free_text" }
					},
					options = {
						type = "array",
						items = {
							type = "object",
							required = { "optionText" },
							properties = {
								optionText = { type = "string" },
								clarificationText = { type = "string" }
							}
						}
					}
				}
			}
		}
	},
	toolCallLooksLikeAskUser = function(p5): boolean
		-- upvalues: valueLooksLikeToolName (copy)
		local Kind: string = p5.kind
		
		if typeof(Kind) ~= "string" or string.lower(Kind) ~= "ask_user" then
			local Title: string = p5.title
			
			if typeof(Title) ~= "string" or string.lower(Title) ~= "ask_user" then
				local RawInput = p5.rawInput
				
				if typeof(RawInput) ~= "table" then
					return false
				end
				local Name: string = RawInput.name
				local ValueLooksLikeToolNameResult: boolean = valueLooksLikeToolName(Name)
				
				if not ValueLooksLikeToolNameResult then
					local ToolName: string = RawInput.toolName
					ValueLooksLikeToolNameResult = valueLooksLikeToolName(ToolName)
				end
				return ValueLooksLikeToolNameResult
			end
		end
		return true
	end,
	extractQuestionsFromToolCall = function(p5)
		-- upvalues: toAnswerQuestions (copy), valueLooksLikeToolName (copy)
		local AnswerQuestions = toAnswerQuestions(p5.rawInput)
		
		if AnswerQuestions == nil then
			return nil
		end
		local Kind: string = p5.kind
		local Flag = false
		local Flag1 = nil
		
		if valueLooksLikeToolName(Kind) then
			Flag = true
		else
			local Title: string = p5.title
			
			if valueLooksLikeToolName(Title) then
				Flag = true
			else
				local RawInput = p5.rawInput
				
				if typeof(RawInput) == "table" then
					local Name: string = RawInput.name
					Flag1 = valueLooksLikeToolName(Name)
					
					if not Flag1 then
						local ToolName: string = RawInput.toolName
						Flag1 = valueLooksLikeToolName(ToolName)
					end
				else
					Flag1 = false
				end
			end
		end
		if Flag then
			Flag1 = true
		end
		return if Flag1 then AnswerQuestions else nil
	end,
	findQuestionsInTurnState = function(p5, p6)
		-- upvalues: getPersistedToolResultText (copy), toAnswerQuestions (copy), valueLooksLikeToolName (copy)
		local List = {}
		
		for ToolCall in p5.toolCalls do
			table.insert(List, ToolCall)
		end
		table.sort(List)
		local v2 = nil
		local ToolCall1 = nil
		
		for _, Value in List do
			if not p6 or not p6[Value] then
				ToolCall1 = p5.toolCalls[Value]
				
				if ToolCall1.status ~= "completed" and ToolCall1.status ~= "failed" and ToolCall1.status ~= "cancelled" and getPersistedToolResultText(ToolCall1) == nil then
					local AnswerQuestions = toAnswerQuestions(ToolCall1.rawInput)
					
					if AnswerQuestions == nil then
						v2 = nil
					else
						local Kind: string = ToolCall1.kind
						local Flag = false
						local Flag1 = nil
						
						if valueLooksLikeToolName(Kind) then
							Flag = true
						else
							local Title: string = ToolCall1.title
							
							if valueLooksLikeToolName(Title) then
								Flag = true
							else
								local RawInput = ToolCall1.rawInput
								
								if typeof(RawInput) == "table" then
									local Name: string = RawInput.name
									Flag1 = valueLooksLikeToolName(Name)
									
									if not Flag1 then
										local ToolName: string = RawInput.toolName
										Flag1 = valueLooksLikeToolName(ToolName)
									end
								else
									Flag1 = false
								end
							end
						end
						if Flag then
							Flag1 = true
						end
						v2 = if Flag1 then AnswerQuestions else nil
					end
					if v2 ~= nil then
						return v2, Value, ToolCall1.rawInput, ToolCall1.turnId, ToolCall1.referenceId
					end
				end
			end
		end
		return nil, nil, nil, nil, nil
	end,
	formatToolResultText = formatToolResultText,
	formatToolResultContent = function(p7)
		-- upvalues: formatToolResultText (copy)
		return { text = formatToolResultText(p7) }
	end,
	getAnsweredPromptsFromTurnState = function(p7)
		-- upvalues: toAnswerQuestions (copy), getPersistedToolResultText (copy), getAnswersByQuestionId (copy), getPromptFromToolResult (copy), getToolCallOrder (copy), valueLooksLikeToolName (copy)
		local List = {}
		local List1 = {}
		
		for ToolCall in p7.toolCalls do
			table.insert(List1, ToolCall)
		end
		table.sort(List1)
		
		for _, ToolCallId in List1 do
			local ToolCall1 = p7.toolCalls[ToolCallId]
			local AnswerQuestions = toAnswerQuestions(ToolCall1.rawInput)
			local v3 = nil
			
			if AnswerQuestions == nil then
				v3 = nil
			else
				local Kind: string = ToolCall1.kind
				local Flag = false
				local Flag1 = nil
				
				if valueLooksLikeToolName(Kind) then
					Flag = true
				else
					local Title: string = ToolCall1.title
					
					if valueLooksLikeToolName(Title) then
						Flag = true
					else
						local RawInput = ToolCall1.rawInput
						
						if typeof(RawInput) == "table" then
							local Name: string = RawInput.name
							Flag1 = valueLooksLikeToolName(Name)
							
							if not Flag1 then
								local ToolName: string = RawInput.toolName
								Flag1 = valueLooksLikeToolName(ToolName)
							end
						else
							Flag1 = false
						end
					end
				end
				if Flag then
					Flag1 = true
				end
				v3 = if Flag1 then AnswerQuestions else nil
			end
			local PersistedToolResultText = getPersistedToolResultText(ToolCall1)
			
			if v3 ~= nil and PersistedToolResultText ~= nil then
				local AnswersByQuestionId = getAnswersByQuestionId(PersistedToolResultText)
				
				for _, Value in v3 do
					local PromptFromToolResult = getPromptFromToolResult(Value, AnswersByQuestionId[Value.id], ToolCallId, (getToolCallOrder(p7, ToolCallId)))
					
					if PromptFromToolResult ~= nil then
						table.insert(List, PromptFromToolResult)
					end
				end
			end
		end
		return List
	end,
	formatCancellationContent = function()
		return { text = "User cancelled answering the question" }
	end
}