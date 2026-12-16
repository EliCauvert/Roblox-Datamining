local FFlagCreatorAgentChatPerfOptModule = require(script.Parent.FFlagCreatorAgentChatPerfOpt)
local FindFirstOpenToolCallModule = if FFlagCreatorAgentChatPerfOptModule then require(script.Parent.findFirstOpenToolCall) else nil
local _ = require(script.Parent.types)
local HttpService = game:GetService("HttpService")
local config = {
	single_select = "single_select",
	multi_select = "multi_select",
	free_text = "free_text"
}

local function _(Text: string): boolean
	return typeof(Text) == "string" and string.lower(Text) == "ask_user"
end

local _ = function(Entry)
	return if typeof(Entry) == "table" then if typeof(Entry[1]) == "table" then Entry elseif typeof(Entry.questions) == "table" then Entry.questions elseif typeof(Entry.data) == "table" then Entry.data else nil else nil
end

local _ = function(p1, p2: number)
	-- upvalues: config (copy)
	local Entry = if typeof(p1) == "string" then config[p1] else nil
	
	return if Entry == nil then if p2 > 0 then "single_select" else "free_text" else Entry
end

local function toAnswerQuestions(Entry)
	-- upvalues: config (copy)
	local Entry1 = if typeof(Entry) == "table" then if typeof(Entry[1]) == "table" then Entry elseif typeof(Entry.questions) == "table" then Entry.questions elseif typeof(Entry.data) == "table" then Entry.data else nil else nil
	
	if typeof(Entry1) ~= "table" then
		return nil
	end
	local List = {}
	
	for i, value in Entry1 do
		if typeof(value) == "table" and typeof(value.question) == "string" then
			local Options = {}
			local Options1 = value.options
			
			if typeof(Options1) == "table" then
				for i1, value1 in Options1 do
					if typeof(value1) == "table" and typeof(value1.optionText) == "string" then
						table.insert(Options, {
							id = `q{i}-o{i1}`,
							title = value1.optionText,
							description = if typeof(value1.clarificationText) == "string" then value1.clarificationText else ""
						})
					end
				end
			end
			local ResponseType = value.responseType
			local CountOptions = #Options
			local Entry2 = if typeof(ResponseType) == "string" then config[ResponseType] else nil
			table.insert(List, {
				id = `q{i}`,
				question = value.question,
				options = Options,
				responseType = if Entry2 == nil then if CountOptions > 0 then "single_select" else "free_text" else Entry2
			})
		end
	end
	return if #List > 0 then List else nil
end

local _ = function(p1)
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
	
	for _, value in ToolCall.content do
		if value.type == "content" and value.content ~= nil then
			local Content = value.content
			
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
	
	for _, value in List do
		local Options = value.options
		
		if Options ~= nil and #Options > 0 then
			local SelectedOptionId = {}
			local List2 = {}
			
			for _, option in Options do
				table.insert(SelectedOptionId, option.id)
				table.insert(List2, option.title)
			end
			table.insert(List1, {
				questionId = value.question.id,
				selectedOptionId = SelectedOptionId,
				content = table.concat(List2, ", ")
			})
		elseif value.option ~= nil then
			local Option = value.option
			table.insert(List1, {
				questionId = value.question.id,
				selectedOptionId = Option.id,
				content = Option.title
			})
		elseif value.customResponseText ~= nil then
			table.insert(List1, {
				questionId = value.question.id,
				content = value.customResponseText
			})
		end
	end
	return HttpService:JSONEncode({ answers = List1 })
end

local _ = function(p1, Id)
	if Id == nil then
		return nil
	end
	for _, option in p1.options do
		if option.id == Id then
			return option
		end
	end
	return nil
end

local function findSelectedOptionsByIds(Question, SelectedOptionId)
	local t = {}
	
	for _, option in Question.options do
		t[option.id] = option
	end
	local List = {}
	
	for _, value in SelectedOptionId do
		local Entry = t[value]
		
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
	
	for _, value in SelectedOptionId do
		if typeof(value) ~= "string" then
			return nil
		end
		table.insert(List, value)
	end
	return if #List > 0 then List else nil
end

local function getAnswersByQuestionId(p2)
	-- upvalues: HttpService (copy), normalizeSelectedOptionId (copy)
	local t = {}
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, p2)
	
	if not Success or typeof(Result) ~= "table" then
		return t
	end
	local Answers = Result.answers
	
	if typeof(Answers) ~= "table" then
		return t
	end
	for _, answer in Answers do
		if typeof(answer) == "table" and typeof(answer.questionId) == "string" and typeof(answer.content) == "string" then
			t[answer.questionId] = {
				questionId = answer.questionId,
				selectedOptionId = normalizeSelectedOptionId(answer.selectedOptionId),
				content = answer.content
			}
		end
	end
	return t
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
		
		for _, option in Question.options do
			if option.id == SelectedOptionId then
				v1 = option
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
		for i, activityItem in p4.activityItems do
			if activityItem.kind == "tool_call" and activityItem.toolCallId == ToolCallId then
				return i
			end
		end
	end
	local List = {}
	
	for toolCall in p4.toolCalls do
		table.insert(List, toolCall)
	end
	table.sort(List)
	
	for i1, value in List do
		if value == ToolCallId then
			return i1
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
		local Kind: string = p5.kind
		
		if typeof(Kind) ~= "string" or string.lower(Kind) ~= "ask_user" then
			local Title: string = p5.title
			
			if typeof(Title) ~= "string" or string.lower(Title) ~= "ask_user" then
				local RawInput = p5.rawInput
				
				if typeof(RawInput) ~= "table" then
					return false
				end
				local Name: string = RawInput.name
				local IsAskUser: boolean = typeof(Name) == "string" and string.lower(Name) == "ask_user"
				
				if not IsAskUser then
					local ToolName: string = RawInput.toolName
					IsAskUser = typeof(ToolName) == "string" and string.lower(ToolName) == "ask_user"
				end
				return IsAskUser
			end
		end
		return true
	end,
	extractQuestionsFromToolCall = function(p5)
		-- upvalues: FFlagCreatorAgentChatPerfOptModule (copy), toAnswerQuestions (copy)
		if FFlagCreatorAgentChatPerfOptModule then
			local Kind: string = p5.kind
			local IsAskUser = nil
			repeat
				if typeof(Kind) ~= "string" or string.lower(Kind) ~= "ask_user" then
					local Title: string = p5.title
					
					if typeof(Title) ~= "string" or string.lower(Title) ~= "ask_user" then
						local RawInput = p5.rawInput
						
						if typeof(RawInput) == "table" then
							local Name: string = RawInput.name
							IsAskUser = typeof(Name) == "string" and string.lower(Name) == "ask_user"
							
							if IsAskUser then break end
							local ToolName: string = RawInput.toolName
							IsAskUser = typeof(ToolName) == "string" and string.lower(ToolName) == "ask_user"
							break
						end
						IsAskUser = false
					end
				end
				IsAskUser = true
				break
			until true
			return if IsAskUser then toAnswerQuestions(p5.rawInput) else nil
		else
			local AnswerQuestions = toAnswerQuestions(p5.rawInput)
			
			if AnswerQuestions == nil then
				return nil
			end
			local Kind1: string = p5.kind
			local IsAskUser = nil
			repeat
				if typeof(Kind1) ~= "string" or string.lower(Kind1) ~= "ask_user" then
					local Title: string = p5.title
					
					if typeof(Title) ~= "string" or string.lower(Title) ~= "ask_user" then
						local RawInput = p5.rawInput
						
						if typeof(RawInput) == "table" then
							local Name: string = RawInput.name
							IsAskUser = typeof(Name) == "string" and string.lower(Name) == "ask_user"
							
							if IsAskUser then break end
							local ToolName: string = RawInput.toolName
							IsAskUser = typeof(ToolName) == "string" and string.lower(ToolName) == "ask_user"
							break
						end
						IsAskUser = false
					end
				end
				IsAskUser = true
				break
			until true
			return if IsAskUser then AnswerQuestions else nil
		end
	end,
	findQuestionsInTurnState = function(p5, p6)
		-- upvalues: FFlagCreatorAgentChatPerfOptModule (copy), FindFirstOpenToolCallModule (copy), getPersistedToolResultText (copy), toAnswerQuestions (copy)
		if FFlagCreatorAgentChatPerfOptModule then
			local FirstOpenToolCallModule, FirstOpenToolCallModule2 = FindFirstOpenToolCallModule(p5, p6, function(p7): boolean
				-- upvalues: getPersistedToolResultText (upval), toAnswerQuestions (upval)
				local Kind: string = p7.kind
				local IsAskUser = nil
				repeat
					if typeof(Kind) ~= "string" or string.lower(Kind) ~= "ask_user" then
						local Title: string = p7.title
						
						if typeof(Title) ~= "string" or string.lower(Title) ~= "ask_user" then
							local RawInput = p7.rawInput
							
							if typeof(RawInput) == "table" then
								local Name: string = RawInput.name
								IsAskUser = typeof(Name) == "string" and string.lower(Name) == "ask_user"
								
								if IsAskUser then break end
								local ToolName: string = RawInput.toolName
								IsAskUser = typeof(ToolName) == "string" and string.lower(ToolName) == "ask_user"
								break
							end
							IsAskUser = false
						end
					end
					IsAskUser = true
					break
				until true
				return IsAskUser and (getPersistedToolResultText(p7) == nil and toAnswerQuestions(p7.rawInput) ~= nil)
			end)
			
			if FirstOpenToolCallModule ~= nil and FirstOpenToolCallModule2 ~= nil then
				local AnswerQuestions = toAnswerQuestions(FirstOpenToolCallModule2.rawInput)
				
				if AnswerQuestions ~= nil then
					return AnswerQuestions, FirstOpenToolCallModule, FirstOpenToolCallModule2.rawInput, FirstOpenToolCallModule2.turnId, FirstOpenToolCallModule2.referenceId
				end
			end
			return nil, nil, nil, nil, nil
		else
			local List = {}
			
			for toolCall in p5.toolCalls do
				table.insert(List, toolCall)
			end
			table.sort(List)
			local AnswerQuestions1 = nil
			local ToolCall = nil
			
			for _, value in List do
				local IsCompleted = p6 and p6[value]
				
				if not IsCompleted then
					ToolCall = p5.toolCalls[value]
					IsCompleted = ToolCall.status == "completed" or ToolCall.status == "failed" or ToolCall.status == "cancelled" or getPersistedToolResultText(ToolCall) ~= nil
				end
				if not IsCompleted then
					if FFlagCreatorAgentChatPerfOptModule then
						local Kind: string = ToolCall.kind
						local IsAskUser: boolean = typeof(Kind) == "string" and string.lower(Kind) == "ask_user"
						
						if not IsAskUser then
							local Title: string = ToolCall.title
							IsAskUser = typeof(Title) == "string" and string.lower(Title) == "ask_user"
						end
						local IsAskUser1 = nil
						if IsAskUser then
							IsAskUser1 = true
						else
							local RawInput = ToolCall.rawInput
							
							if typeof(RawInput) == "table" then
								local Name: string = RawInput.name
								IsAskUser1 = typeof(Name) == "string" and string.lower(Name) == "ask_user"
								
								if not IsAskUser1 then
									local ToolName: string = RawInput.toolName
									IsAskUser1 = typeof(ToolName) == "string" and string.lower(ToolName) == "ask_user"
								end
							else
								IsAskUser1 = false
							end
						end
						AnswerQuestions1 = if IsAskUser1 then toAnswerQuestions(ToolCall.rawInput) else nil
					else
						local AnswerQuestions = toAnswerQuestions(ToolCall.rawInput)
						
						if AnswerQuestions == nil then
							AnswerQuestions1 = nil
						else
							local Kind: string = ToolCall.kind
							local IsAskUser2: boolean = typeof(Kind) == "string" and string.lower(Kind) == "ask_user"
							
							if not IsAskUser2 then
								local Title: string = ToolCall.title
								IsAskUser2 = typeof(Title) == "string" and string.lower(Title) == "ask_user"
							end
							local IsAskUser3 = nil
							if IsAskUser2 then
								IsAskUser3 = true
							else
								local RawInput = ToolCall.rawInput
								
								if typeof(RawInput) == "table" then
									local Name: string = RawInput.name
									IsAskUser3 = typeof(Name) == "string" and string.lower(Name) == "ask_user"
									
									if not IsAskUser3 then
										local ToolName: string = RawInput.toolName
										IsAskUser3 = typeof(ToolName) == "string" and string.lower(ToolName) == "ask_user"
									end
								else
									IsAskUser3 = false
								end
							end
							AnswerQuestions1 = if IsAskUser3 then AnswerQuestions else nil
						end
					end
					if AnswerQuestions1 ~= nil then
						return AnswerQuestions1, value, ToolCall.rawInput, ToolCall.turnId, ToolCall.referenceId
					end
				end
			end
			return nil, nil, nil, nil, nil
		end
	end,
	formatToolResultText = formatToolResultText,
	formatToolResultContent = function(p7)
		-- upvalues: formatToolResultText (copy)
		return { text = formatToolResultText(p7) }
	end,
	getAnsweredPromptsFromTurnState = function(p7)
		-- upvalues: FFlagCreatorAgentChatPerfOptModule (copy), toAnswerQuestions (copy), getPersistedToolResultText (copy), getAnswersByQuestionId (copy), getPromptFromToolResult (copy), getToolCallOrder (copy)
		local List = {}
		local List1 = {}
		
		for toolCall in p7.toolCalls do
			table.insert(List1, toolCall)
		end
		table.sort(List1)
		
		for _, ToolCallId in List1 do
			local ToolCall = p7.toolCalls[ToolCallId]
			
			if FFlagCreatorAgentChatPerfOptModule then
				if ToolCall.content ~= nil then
					local Kind: string = ToolCall.kind
					local IsAskUser: boolean = typeof(Kind) == "string" and string.lower(Kind) == "ask_user"
					
					if not IsAskUser then
						local Title: string = ToolCall.title
						IsAskUser = typeof(Title) == "string" and string.lower(Title) == "ask_user"
					end
					local IsAskUser1 = nil
					if IsAskUser then
						IsAskUser1 = true
					else
						local RawInput = ToolCall.rawInput
						
						if typeof(RawInput) == "table" then
							local Name: string = RawInput.name
							IsAskUser1 = typeof(Name) == "string" and string.lower(Name) == "ask_user"
							
							if not IsAskUser1 then
								local ToolName: string = RawInput.toolName
								IsAskUser1 = typeof(ToolName) == "string" and string.lower(ToolName) == "ask_user"
							end
						else
							IsAskUser1 = false
						end
					end
					if not IsAskUser1 then
						continue
					end
				else
					continue
				end
			end
			local AnswerQuestions1 = nil
			if FFlagCreatorAgentChatPerfOptModule then
				local Kind: string = ToolCall.kind
				local IsAskUser2: boolean = typeof(Kind) == "string" and string.lower(Kind) == "ask_user"
				
				if not IsAskUser2 then
					local Title: string = ToolCall.title
					IsAskUser2 = typeof(Title) == "string" and string.lower(Title) == "ask_user"
				end
				local IsAskUser5 = nil
				if IsAskUser2 then
					IsAskUser5 = true
				else
					local RawInput = ToolCall.rawInput
					
					if typeof(RawInput) == "table" then
						local Name: string = RawInput.name
						IsAskUser5 = typeof(Name) == "string" and string.lower(Name) == "ask_user"
						
						if not IsAskUser5 then
							local ToolName: string = RawInput.toolName
							IsAskUser5 = typeof(ToolName) == "string" and string.lower(ToolName) == "ask_user"
						end
					else
						IsAskUser5 = false
					end
				end
				AnswerQuestions1 = if IsAskUser5 then toAnswerQuestions(ToolCall.rawInput) else nil
			else
				local AnswerQuestions = toAnswerQuestions(ToolCall.rawInput)
				
				if AnswerQuestions == nil then
					AnswerQuestions1 = nil
				else
					local Kind: string = ToolCall.kind
					local IsAskUser3: boolean = typeof(Kind) == "string" and string.lower(Kind) == "ask_user"
					
					if not IsAskUser3 then
						local Title: string = ToolCall.title
						IsAskUser3 = typeof(Title) == "string" and string.lower(Title) == "ask_user"
					end
					local IsAskUser4 = nil
					if IsAskUser3 then
						IsAskUser4 = true
					else
						local RawInput = ToolCall.rawInput
						
						if typeof(RawInput) == "table" then
							local Name: string = RawInput.name
							IsAskUser4 = typeof(Name) == "string" and string.lower(Name) == "ask_user"
							
							if not IsAskUser4 then
								local ToolName: string = RawInput.toolName
								IsAskUser4 = typeof(ToolName) == "string" and string.lower(ToolName) == "ask_user"
							end
						else
							IsAskUser4 = false
						end
					end
					AnswerQuestions1 = if IsAskUser4 then AnswerQuestions else nil
				end
			end
			local PersistedToolResultText = getPersistedToolResultText(ToolCall)
			
			if AnswerQuestions1 ~= nil and PersistedToolResultText ~= nil then
				local AnswersByQuestionId = getAnswersByQuestionId(PersistedToolResultText)
				
				for _, value in AnswerQuestions1 do
					local PromptFromToolResult = getPromptFromToolResult(value, AnswersByQuestionId[value.id], ToolCallId, (getToolCallOrder(p7, ToolCallId)))
					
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