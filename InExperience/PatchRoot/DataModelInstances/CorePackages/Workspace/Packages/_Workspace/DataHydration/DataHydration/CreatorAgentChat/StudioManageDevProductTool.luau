-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.8ms ]]

local HttpService = game:GetService("HttpService")
local FFlagBuildExperienceRemoveDevProductPriceCap = require(script:FindFirstAncestor("DataHydration").Parent.SharedFlags).FFlagBuildExperienceRemoveDevProductPriceCap
local _ = require(script.Parent.types)
local FFlagCreatorAgentChatMonetizationToolHelpersModule = require(script.Parent.FFlagCreatorAgentChatMonetizationToolHelpers)
local MonetizationClientToolModule = if FFlagCreatorAgentChatMonetizationToolHelpersModule then require(script.Parent.monetizationClientTool) else nil
local Set = {
	create = true,
	list = true,
	update = true,
	activate = true,
	deactivate = true
}

local function valueLooksLikeToolName(Text: string): boolean --[[ Line: 63 | Recovered 2 calls inlined by the compiler ]]
	return typeof(Text) == "string" and string.lower(Text) == "manage_developer_product"
end

local function toolCallLooksLikeRequest(ToolCall)
	-- upvalues: FFlagCreatorAgentChatMonetizationToolHelpersModule (copy), MonetizationClientToolModule (copy), valueLooksLikeToolName (copy)
	if FFlagCreatorAgentChatMonetizationToolHelpersModule then
		return MonetizationClientToolModule.toolCallLooksLikeRequest(ToolCall, "manage_developer_product")
	end
	local Kind: string = ToolCall.kind
	
	if typeof(Kind) ~= "string" or string.lower(Kind) ~= "manage_developer_product" then
		local Title: string = ToolCall.title
		
		if typeof(Title) ~= "string" or string.lower(Title) ~= "manage_developer_product" then
			local RawInput = ToolCall.rawInput
			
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
end

local function parseInteger(ImageAssetId) --[[ Line: 84 | Recovered 3 calls inlined by the compiler ]]
	local Number: number? = tonumber(ImageAssetId)
	
	return if Number == nil or Number % 1 ~= 0 then nil else Number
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

return {
	TOOL_NAME = "manage_developer_product",
	LOCAL_TOOL_DEFINITION = {
		name = "manage_developer_product",
		inputSchema = {
			type = "object",
			additionalProperties = false,
			required = { "action" },
			properties = {
				action = {
					type = "string",
					enum = {
						"create",
						"list",
						"update",
						"activate",
						"deactivate"
					}
				},
				name = { type = "string" },
				description = { type = "string" },
				priceInRobux = {
					type = "integer",
					minimum = 1,
					maximum = if FFlagBuildExperienceRemoveDevProductPriceCap then nil else 100
				},
				productId = { type = "integer" },
				imageAssetId = { type = "integer", minimum = 1 }
			}
		}
	},
	toolCallLooksLikeRequest = toolCallLooksLikeRequest,
	findManageDevProductRequestInTurnState = function(p1, p2)
		-- upvalues: FFlagCreatorAgentChatMonetizationToolHelpersModule (copy), MonetizationClientToolModule (copy), hasPersistedToolResult (copy), toolCallLooksLikeRequest (copy)
		if FFlagCreatorAgentChatMonetizationToolHelpersModule then
			return MonetizationClientToolModule.findRequestInTurnState(p1, "manage_developer_product", p2)
		end
		local List = {}
		
		for ToolCall in p1.toolCalls do
			table.insert(List, ToolCall)
		end
		table.sort(List)
		local ToolCall1 = nil
		
		for _, Value in List do
			if not p2 or not p2[Value] then
				ToolCall1 = p1.toolCalls[Value]
				
				if (ToolCall1.status == nil or ToolCall1.status == "pending" or ToolCall1.status == "in_progress") and not hasPersistedToolResult(ToolCall1) and toolCallLooksLikeRequest(ToolCall1) then
					return Value, ToolCall1.rawInput, ToolCall1.turnId, ToolCall1.referenceId
				end
			end
		end
		return nil, nil, nil, nil
	end,
	parseManageDevProductInput = function(p3)
		-- upvalues: Set (copy), FFlagBuildExperienceRemoveDevProductPriceCap (copy), parseInteger (copy)
		if typeof(p3) ~= "table" then
			return nil
		end
		local Action: string = p3.action
		
		if typeof(Action) ~= "string" then
			return nil
		end
		local Lowered = string.lower(Action)
		
		if not Set[Lowered] then
			return nil
		end
		local Data = { action = Lowered }
		
		if typeof(p3.name) == "string" then
			Data.name = p3.name
		end
		if typeof(p3.description) == "string" then
			Data.description = p3.description
		end
		if p3.priceInRobux ~= nil then
			local ParseIntegerResult = parseInteger(p3.priceInRobux)
			
			if ParseIntegerResult == nil or ParseIntegerResult < 1 or not FFlagBuildExperienceRemoveDevProductPriceCap and ParseIntegerResult > 100 then
				return nil
			end
			Data.priceInRobux = ParseIntegerResult
		end
		local ParseIntegerResult1 = parseInteger(p3.productId)
		
		if ParseIntegerResult1 ~= nil then
			Data.productId = ParseIntegerResult1
		end
		if p3.imageAssetId ~= nil then
			local ParseIntegerResult = parseInteger(p3.imageAssetId)
			
			if ParseIntegerResult == nil or ParseIntegerResult < 1 or Lowered ~= "create" then
				return nil
			end
			Data.imageAssetId = ParseIntegerResult
		end
		if Lowered == "create" then
			if Data.name == nil or Data.name == "" or Data.priceInRobux == nil then
				return nil
			end
		elseif Lowered == "update" then
			if Data.productId == nil or Data.name == nil and Data.description == nil and Data.priceInRobux == nil then
				return nil
			end
		elseif (Lowered == "activate" or Lowered == "deactivate") and Data.productId == nil then
			return nil
		end
		return Data
	end,
	getActionKind = function(p3)
		-- upvalues: FFlagCreatorAgentChatMonetizationToolHelpersModule (copy), MonetizationClientToolModule (copy)
		if FFlagCreatorAgentChatMonetizationToolHelpersModule then
			return MonetizationClientToolModule.getActionKind(p3)
		else
			return if p3 == "list" then "read" else "mutation"
		end
	end,
	formatResultContent = function(p3)
		-- upvalues: FFlagCreatorAgentChatMonetizationToolHelpersModule (copy), MonetizationClientToolModule (copy), HttpService (copy)
		if FFlagCreatorAgentChatMonetizationToolHelpersModule then
			return MonetizationClientToolModule.formatResultContent(p3)
		end
		local Action = if typeof(p3) == "table" and typeof(p3.action) == "string" then p3.action else "unknown"
		local Success, Result = pcall(HttpService.JSONEncode, HttpService, p3)
		
		if not Success then
			return {
				text = HttpService:JSONEncode({
					status = "error",
					detailCode = "result_serialization_failed",
					message = "The client tool result could not be serialized.",
					action = Action
				})
			}, true
		elseif #Result > 524288 then
			return {
				text = HttpService:JSONEncode({
					status = "error",
					detailCode = "result_too_large",
					message = "The client tool result exceeded the response size limit.",
					action = Action
				})
			}, true
		else
			return { text = Result }, false
		end
	end,
	formatRejectionContent = function(Action, FeedbackText)
		-- upvalues: FFlagCreatorAgentChatMonetizationToolHelpersModule (copy), MonetizationClientToolModule (copy), HttpService (copy)
		if FFlagCreatorAgentChatMonetizationToolHelpersModule then
			return MonetizationClientToolModule.formatRejectionContent(Action, FeedbackText)
		else
			return {
				text = HttpService:JSONEncode({
					status = "cancelled",
					accepted = false,
					message = "The creator declined the change.",
					action = Action,
					feedbackText = FeedbackText
				})
			}
		end
	end
}