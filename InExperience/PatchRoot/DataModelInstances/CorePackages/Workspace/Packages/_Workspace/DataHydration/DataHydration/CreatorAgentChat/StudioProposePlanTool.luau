-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.0ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.types)
local Set = { present_plan = true, propose_plan = true }

local function valueLooksLikeToolName(Text: string): boolean --[[ Line: 33 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: Set (copy)
	return typeof(Text) == "string" and Set[string.lower(Text)] == true
end

local function getRawInputContent(RawInput)
	if typeof(RawInput) == "string" then
		return RawInput, nil, nil
	elseif typeof(RawInput) ~= "table" then
		return nil, nil, nil
	else
		local Content = RawInput.content
		
		if typeof(Content) ~= "string" or Content == "" then
			return nil, nil, nil
		end
		local Title = if typeof(RawInput.title) == "string" and RawInput.title ~= "" then RawInput.title else nil
		
		if typeof(RawInput.summary) == "string" and RawInput.summary ~= "" then
			return Content, Title, RawInput.summary
		else
			return Content, Title, nil
		end
	end
end

local function extractPlanFromToolCall(ToolCall)
	-- upvalues: Set (copy), getRawInputContent (copy), valueLooksLikeToolName (copy)
	local Kind: string = ToolCall.kind
	local Flag = false
	local Flag1 = nil
	
	if valueLooksLikeToolName(Kind) then
		Flag = true
	else
		local Title: string = ToolCall.title
		
		if valueLooksLikeToolName(Title) then
			Flag = true
		else
			local RawInput = ToolCall.rawInput
			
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
	if Flag1 then
		local RawInputContent, RawInputContent2, RawInputContent3 = getRawInputContent(ToolCall.rawInput)
		
		return if RawInputContent == nil then nil else {
			title = RawInputContent2 or "Proposed Plan",
			isDefaultTitle = RawInputContent2 == nil or nil,
			textContent = RawInputContent,
			summary = RawInputContent3
		}
	else
		return nil
	end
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

local function getToolCallOrder(p1, ToolCallId)
	if p1.activityItems ~= nil then
		for i, ActivityItem in p1.activityItems do
			if ActivityItem.kind == "tool_call" and ActivityItem.toolCallId == ToolCallId then
				return i
			end
		end
	end
	local List = {}
	
	for ToolCall in p1.toolCalls do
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

local function decodePlanResult(p2)
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, p2)
	
	return if Success and typeof(Result) == "table" and (typeof(Result.accepted) == "boolean" and (Result.feedbackText == nil or typeof(Result.feedbackText) == "string")) then Result else nil
end

return {
	TOOL_NAME = "present_plan",
	DEFAULT_PLAN_TITLE = "Proposed Plan",
	LOCAL_TOOL_DEFINITION = {
		name = "present_plan",
		inputSchema = {
			type = "object",
			required = { "content" },
			properties = {
				content = { type = "string" },
				summary = { type = "string" },
				title = { type = "string" }
			}
		}
	},
	toolCallLooksLikeProposePlan = function(p2): boolean
		-- upvalues: Set (copy), valueLooksLikeToolName (copy)
		local Kind: string = p2.kind
		
		if typeof(Kind) ~= "string" or Set[string.lower(Kind)] ~= true then
			local Title: string = p2.title
			
			if typeof(Title) ~= "string" or Set[string.lower(Title)] ~= true then
				local RawInput = p2.rawInput
				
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
	extractPlanFromToolCall = extractPlanFromToolCall,
	findPlanInTurnState = function(p2, p3)
		-- upvalues: getPersistedToolResultText (copy), extractPlanFromToolCall (copy)
		local List = {}
		
		for ToolCall in p2.toolCalls do
			table.insert(List, ToolCall)
		end
		table.sort(List)
		local ExtractPlanFromToolCallResult = nil
		local ToolCall1 = nil
		
		for _, Value in List do
			if not p3 or not p3[Value] then
				ToolCall1 = p2.toolCalls[Value]
				
				if ToolCall1.status ~= "completed" and ToolCall1.status ~= "failed" and ToolCall1.status ~= "cancelled" and getPersistedToolResultText(ToolCall1) == nil then
					ExtractPlanFromToolCallResult = extractPlanFromToolCall(ToolCall1)
					
					if ExtractPlanFromToolCallResult ~= nil then
						return ExtractPlanFromToolCallResult, Value, ToolCall1.rawInput, ToolCall1.turnId, ToolCall1.referenceId
					end
				end
			end
		end
		return nil, nil, nil, nil, nil
	end,
	getCompletedPlansFromTurnState = function(p4)
		-- upvalues: extractPlanFromToolCall (copy), getPersistedToolResultText (copy), HttpService (copy), getToolCallOrder (copy)
		local List = {}
		local List1 = {}
		
		for ToolCall in p4.toolCalls do
			table.insert(List1, ToolCall)
		end
		table.sort(List1)
		
		for _, ToolCallId in List1 do
			local ToolCall1 = p4.toolCalls[ToolCallId]
			local ExtractPlanFromToolCallResult = extractPlanFromToolCall(ToolCall1)
			local PersistedToolResultText = getPersistedToolResultText(ToolCall1)
			local Result1 = nil
			
			if PersistedToolResultText == nil then
				Result1 = nil
			else
				local Success, Result = pcall(HttpService.JSONDecode, HttpService, PersistedToolResultText)
				Result1 = if Success and typeof(Result) == "table" and (typeof(Result.accepted) == "boolean" and (Result.feedbackText == nil or typeof(Result.feedbackText) == "string")) then Result else nil
			end
			if ExtractPlanFromToolCallResult ~= nil and Result1 ~= nil then
				table.insert(List, {
					title = ExtractPlanFromToolCallResult.title,
					isDefaultTitle = ExtractPlanFromToolCallResult.isDefaultTitle,
					textContent = ExtractPlanFromToolCallResult.textContent,
					summary = ExtractPlanFromToolCallResult.summary,
					toolCallId = ToolCallId,
					callOrder = getToolCallOrder(p4, ToolCallId),
					isAccepted = Result1.accepted,
					feedbackText = Result1.feedbackText
				})
			end
		end
		return List
	end,
	formatAcceptedContent = function()
		-- upvalues: HttpService (copy)
		return { text = HttpService:JSONEncode({ accepted = true }) }
	end,
	formatFeedbackContent = function(FeedbackText)
		-- upvalues: HttpService (copy)
		return {
			text = HttpService:JSONEncode({ accepted = false, feedbackText = FeedbackText })
		}
	end
}