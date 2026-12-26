-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.types)

local function valueLooksLikeToolName(Text: string): boolean --[[ Line: 39 | Recovered 4 calls inlined by the compiler ]]
	return typeof(Text) == "string" and string.lower(Text) == "ask_for_logs"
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

return {
	TOOL_NAME = "ask_for_logs",
	NOT_IN_GAME_MESSAGE = "The user is not in the game.",
	STALE_LOGS_MESSAGE = "The available logs are from an older saved version. Playtest the latest version first.",
	LOCAL_TOOL_DEFINITION = {
		name = "ask_for_logs",
		inputSchema = {
			type = "object",
			properties = { reason = { type = "string" } }
		}
	},
	toolCallLooksLikeClientLogsRequest = function(p1): boolean
		-- upvalues: valueLooksLikeToolName (copy)
		local Kind: string = p1.kind
		
		if typeof(Kind) ~= "string" or string.lower(Kind) ~= "ask_for_logs" then
			local Title: string = p1.title
			
			if typeof(Title) ~= "string" or string.lower(Title) ~= "ask_for_logs" then
				local RawInput = p1.rawInput
				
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
	findClientLogsRequestInTurnState = function(p1, p2)
		-- upvalues: getPersistedToolResultText (copy), valueLooksLikeToolName (copy)
		local List = {}
		
		for ToolCall in p1.toolCalls do
			table.insert(List, ToolCall)
		end
		table.sort(List)
		local ToolCall1 = nil
		
		for _, Value in List do
			if not p2 or not p2[Value] then
				ToolCall1 = p1.toolCalls[Value]
				
				if ToolCall1.status ~= "completed" and ToolCall1.status ~= "failed" and ToolCall1.status ~= "cancelled" and getPersistedToolResultText(ToolCall1) == nil then
					local Kind: string = ToolCall1.kind
					local Flag = nil
					
					if typeof(Kind) ~= "string" or string.lower(Kind) ~= "ask_for_logs" then
						local Title: string = ToolCall1.title
						
						if typeof(Title) ~= "string" or string.lower(Title) ~= "ask_for_logs" then
							local RawInput = ToolCall1.rawInput
							
							if typeof(RawInput) == "table" then
								local Name: string = RawInput.name
								Flag = valueLooksLikeToolName(Name)
								
								if not Flag then
									local ToolName: string = RawInput.toolName
									Flag = valueLooksLikeToolName(ToolName)
								end
							else
								Flag = false
							end
							if Flag then
								return Value, ToolCall1.rawInput, ToolCall1.turnId, ToolCall1.referenceId
							end
							continue
						end
					end
					Flag = true
					if Flag then
						return Value, ToolCall1.rawInput, ToolCall1.turnId, ToolCall1.referenceId
					end
				end
			end
		end
		return nil, nil, nil, nil
	end,
	formatLogsContent = function(ClientLogs, ServerLogs)
		-- upvalues: HttpService (copy)
		return {
			text = HttpService:JSONEncode({
				status = "ok",
				clientLogs = ClientLogs,
				serverLogs = ServerLogs
			})
		}
	end,
	formatNotInGameContent = function()
		-- upvalues: HttpService (copy)
		return {
			text = HttpService:JSONEncode({
				status = "not_in_game",
				message = "The user is not in the game."
			})
		}
	end,
	formatStaleLogsContent = function()
		-- upvalues: HttpService (copy)
		return {
			text = HttpService:JSONEncode({
				status = "stale",
				message = "The available logs are from an older saved version. Playtest the latest version first."
			})
		}
	end
}