-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.types)

local function valueIs(Text: string, Lowered): boolean --[[ Line: 12 | Recovered 2 calls inlined by the compiler ]]
	return typeof(Text) == "string" and string.lower(Text) == Lowered
end

local function toolCallLooksLikeRequest(ToolCall, Lowered): boolean
	-- upvalues: valueIs (copy)
	local Kind: string = ToolCall.kind
	
	if typeof(Kind) ~= "string" or string.lower(Kind) ~= Lowered then
		local Title: string = ToolCall.title
		
		if typeof(Title) ~= "string" or string.lower(Title) ~= Lowered then
			local RawInput = ToolCall.rawInput
			
			if typeof(RawInput) ~= "table" then
				return false
			end
			local Name: string = RawInput.name
			local ValueIsResult: boolean = valueIs(Name, Lowered)
			
			if not ValueIsResult then
				local ToolName: string = RawInput.toolName
				ValueIsResult = valueIs(ToolName, Lowered)
			end
			return ValueIsResult
		end
	end
	return true
end

local function hasPersistedToolResult(ToolCall): boolean
	-- upvalues: HttpService (copy)
	if ToolCall.content == nil then
		return false
	end
	for _, Value in ToolCall.content do
		local Content = Value.content
		
		if Value.type == "content" and Content ~= nil and Content.type == "text" and typeof(Content.text) == "string" then
			local Success, Result = pcall(HttpService.JSONDecode, HttpService, Content.text)
			
			if Success and typeof(Result) == "table" and typeof(Result.text) == "string" and Result.text ~= "" then
				return true
			end
		end
	end
	return false
end

local function findRequestInTurnState(p1, Lowered, p2)
	-- upvalues: hasPersistedToolResult (copy), toolCallLooksLikeRequest (copy)
	local List = {}
	
	for ToolCall in p1.toolCalls do
		table.insert(List, ToolCall)
	end
	table.sort(List)
	local ToolCall1 = nil
	
	for _, Value in List do
		if not p2 or not p2[Value] then
			ToolCall1 = p1.toolCalls[Value]
			
			if (ToolCall1.status == nil or ToolCall1.status == "pending" or ToolCall1.status == "in_progress") and not hasPersistedToolResult(ToolCall1) and toolCallLooksLikeRequest(ToolCall1, Lowered) then
				return Value, ToolCall1.rawInput, ToolCall1.turnId, ToolCall1.referenceId
			end
		end
	end
	return nil, nil, nil, nil
end

local function parseInteger(p3) --[[ Line: 73 | Recovered 2 calls inlined by the compiler ]]
	local Number: number? = tonumber(p3)
	
	return if Number == nil or Number % 1 ~= 0 then nil else Number
end

return {
	MAXIMUM_SAFE_INTEGER = 9007199254740991,
	toolCallLooksLikeRequest = toolCallLooksLikeRequest,
	findRequestInTurnState = findRequestInTurnState,
	parsePositiveSafeInteger = function(p3)
		-- upvalues: parseInteger (copy)
		local ParseIntegerResult = parseInteger(p3)
		
		return if ParseIntegerResult == nil or ParseIntegerResult < 1 or ParseIntegerResult > 9007199254740991 then nil else ParseIntegerResult
	end,
	parsePrice = function(p3, p4, p5)
		-- upvalues: parseInteger (copy)
		if p3 == nil then
			return nil, nil
		end
		local ParseIntegerResult = parseInteger(p3)
		
		if ParseIntegerResult == nil or ParseIntegerResult < p4 or p5 < ParseIntegerResult then
			return nil, ("priceInRobux must be a whole number from %.0f through %.0f."):format(p4, p5)
		else
			return ParseIntegerResult, nil
		end
	end,
	parseCreateAndGoLive = function(p3, p4)
		if p3 == nil then
			return nil, nil
		elseif p4 == "create" and typeof(p3) == "boolean" then
			return if p3 then true else nil, nil
		else
			return nil, "createAndGoLive must be a boolean on create."
		end
	end,
	parseAction = function(p3, List)
		if typeof(p3) ~= "table" or typeof(p3.action) ~= "string" then
			return nil, "An action is required."
		end
		local Lowered = string.lower(p3.action)
		
		for _, Value in List do
			if string.lower(Value) == Lowered then
				return Value, nil
			end
		end
		return nil, ("Unsupported action '%s'."):format(p3.action)
	end,
	checkStringFields = function(p4, List): string?
		for _, Value in List do
			if p4[Value] ~= nil and typeof(p4[Value]) ~= "string" then
				return ("%s must be a string."):format(Value)
			end
		end
		return nil
	end,
	createRequestFinder = function(p5)
		-- upvalues: findRequestInTurnState (copy)
		return function(p6, p7)
			-- upvalues: findRequestInTurnState (upval), p5 (copy)
			return findRequestInTurnState(p6, p5, p7)
		end
	end,
	formatResultContent = function(p5)
		-- upvalues: HttpService (copy)
		local Action = if typeof(p5) == "table" and typeof(p5.action) == "string" then p5.action else "unknown"
		local Kind = if typeof(p5) == "table" and typeof(p5.kind) == "string" then p5.kind else nil
		local Success, Result = pcall(HttpService.JSONEncode, HttpService, p5)
		
		if Success and #Result <= 524288 then
			return { text = Result }, false
		else
			return {
				text = HttpService:JSONEncode({
					status = "error",
					kind = Kind,
					action = Action,
					detailCode = if Success then "result_too_large" else "result_serialization_failed",
					message = if Success then "The client tool result exceeded the response size limit." else "The client tool result could not be serialized."
				})
			}, true
		end
	end,
	formatRejectionContent = function(Action, FeedbackText, Kind)
		-- upvalues: HttpService (copy)
		return {
			text = HttpService:JSONEncode({
				status = "cancelled",
				accepted = false,
				message = "The creator declined the change.",
				kind = Kind,
				action = Action,
				feedbackText = FeedbackText
			})
		}
	end,
	getActionKind = function(p5): string
		return if p5 == "list" then "read" else "mutation"
	end
}