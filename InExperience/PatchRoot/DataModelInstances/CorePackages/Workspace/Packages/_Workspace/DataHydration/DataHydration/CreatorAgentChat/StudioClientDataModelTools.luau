-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.types)

local function valueLooksLikeToolName(Text: string, Lowered): boolean --[[ Line: 38 | Recovered 2 calls inlined by the compiler ]]
	return typeof(Text) == "string" and string.lower(Text) == Lowered
end

local function toolCallLooksLikeRequest(ToolCall, Lowered): boolean
	-- upvalues: valueLooksLikeToolName (copy)
	local Kind: string = ToolCall.kind
	
	if typeof(Kind) ~= "string" or string.lower(Kind) ~= Lowered then
		local Title: string = ToolCall.title
		
		if typeof(Title) ~= "string" or string.lower(Title) ~= Lowered then
			local RawInput = ToolCall.rawInput
			
			if typeof(RawInput) ~= "table" then
				return false
			end
			local Name: string = RawInput.name
			local ValueLooksLikeToolNameResult: boolean = valueLooksLikeToolName(Name, Lowered)
			
			if not ValueLooksLikeToolNameResult then
				local ToolName: string = RawInput.toolName
				ValueLooksLikeToolNameResult = valueLooksLikeToolName(ToolName, Lowered)
			end
			return ValueLooksLikeToolNameResult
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
		if Value.type == "content" and Value.content ~= nil then
			local Content = Value.content
			
			if Content.type == "text" and typeof(Content.text) == "string" then
				local Success, Result = pcall(HttpService.JSONDecode, HttpService, Content.text)
				
				if Success and typeof(Result) == "table" and typeof(Result.text) == "string" and Result.text ~= "" then
					return true
				end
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

return {
	SEARCH_TOOL_NAME = "search_client_datamodel",
	INSPECT_TOOL_NAME = "inspect_client_instance",
	SEARCH_LOCAL_TOOL_DEFINITION = {
		name = "search_client_datamodel",
		inputSchema = {
			type = "object",
			properties = {
				path = { type = "string" },
				instance_type = { type = "string" },
				keywords = { type = "string" },
				max_depth = { type = "integer" },
				head_limit = { type = "integer" }
			}
		}
	},
	INSPECT_LOCAL_TOOL_DEFINITION = {
		name = "inspect_client_instance",
		inputSchema = {
			type = "object",
			properties = { path = { type = "string" } },
			required = { "path" }
		}
	},
	toolCallLooksLikeRequest = toolCallLooksLikeRequest,
	findSearchRequestInTurnState = function(p3, p4)
		-- upvalues: findRequestInTurnState (copy)
		return findRequestInTurnState(p3, "search_client_datamodel", p4)
	end,
	findInspectRequestInTurnState = function(p3, p4)
		-- upvalues: findRequestInTurnState (copy)
		return findRequestInTurnState(p3, "inspect_client_instance", p4)
	end,
	formatResultContent = function(p3)
		-- upvalues: HttpService (copy)
		local Success, Result = pcall(HttpService.JSONEncode, HttpService, p3)
		
		return if Success then if #Result > 524288 then {
			text = HttpService:JSONEncode({
				status = "result_too_large",
				message = "The client tool result exceeded the response size limit."
			})
		} else { text = Result } else {
			text = HttpService:JSONEncode({
				status = "serialization_failed",
				message = "The client tool result could not be serialized."
			})
		}
	end
}