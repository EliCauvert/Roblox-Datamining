local HttpService = game:GetService("HttpService")
local DebugModule = require(script.Parent.debug)
local _ = require(script.Parent.types)
local FFlagBuildExperienceSavePlaceToolModule = require(script.Parent.FFlagBuildExperienceSavePlaceTool)
local List = {
	"studio_save_and_publish",
	"cas_save_and_publish",
	"save_and_publish"
}

if FFlagBuildExperienceSavePlaceToolModule then
	table.insert(List, "save_place")
end
local t = {}

for _, value in List do
	t[string.lower((string.gsub(value, "[_%-%s]", "")))] = true
end
local config = {
	save_and_publish = true,
	cas_save_and_publish = true,
	studio_save_and_publish = true,
	save_place = if FFlagBuildExperienceSavePlaceToolModule then true else nil
}

local function _(Text: string): string
	return string.lower((string.gsub(Text, "[_%-%s]", "")))
end

local _ = function(Text: string): boolean
	-- upvalues: t (copy)
	local Lowered = string.lower((string.gsub(Text, "[_%-%s]", "")))
	
	return if t[Lowered] then true else string.find(Lowered, "publishplace", 1, true) ~= nil
end

local _ = function(Text: string): boolean
	-- upvalues: t (copy)
	local HasFoundAt = false
	
	if typeof(Text) == "string" then
		HasFoundAt = false
		
		if Text ~= "" then
			local Lowered = string.lower((string.gsub(Text, "[_%-%s]", "")))
			
			if t[Lowered] then
				return true
			end
			HasFoundAt = string.find(Lowered, "publishplace", 1, true) ~= nil
		end
	end
	return HasFoundAt
end

local _ = function(Text: string): boolean
	-- upvalues: config (copy)
	return typeof(Text) == "string" and config[string.lower(Text)] == true
end

local function toolCallMatchesPublishPlace(p1): boolean
	-- upvalues: t (copy)
	local Kind: string = p1.kind
	local HasFoundAt = false
	
	if typeof(Kind) == "string" then
		HasFoundAt = false
		
		if Kind ~= "" then
			local Lowered = string.lower((string.gsub(Kind, "[_%-%s]", "")))
			HasFoundAt = if t[Lowered] then true else string.find(Lowered, "publishplace", 1, true) ~= nil
		end
	end
	if not HasFoundAt then
		local Title: string = p1.title
		local HasFoundAt1 = false
		
		if typeof(Title) == "string" then
			HasFoundAt1 = false
			
			if Title ~= "" then
				local Lowered = string.lower((string.gsub(Title, "[_%-%s]", "")))
				HasFoundAt1 = if t[Lowered] then true else string.find(Lowered, "publishplace", 1, true) ~= nil
			end
		end
		if not HasFoundAt1 then
			local RawInput = p1.rawInput
			
			if typeof(RawInput) ~= "table" then
				return false
			end
			for _, value in {
				"tool",
				"name",
				"action",
				"command",
				"toolName"
			} do
				local Text: string = RawInput[value]
				local HasFoundAt2 = false
				
				if typeof(Text) == "string" then
					HasFoundAt2 = false
					
					if Text ~= "" then
						local Lowered = string.lower((string.gsub(Text, "[_%-%s]", "")))
						HasFoundAt2 = if t[Lowered] then true else string.find(Lowered, "publishplace", 1, true) ~= nil
					end
				end
				if HasFoundAt2 then
					return true
				end
			end
			return false
		end
	end
	return true
end

local function isSaveAndPublishToolCall(p2): boolean
	-- upvalues: config (copy)
	local Title: string = p2.title
	
	if typeof(Title) ~= "string" or config[string.lower(Title)] ~= true then
		local Kind: string = p2.kind
		
		if typeof(Kind) ~= "string" or config[string.lower(Kind)] ~= true then
			local RawInput = p2.rawInput
			
			if typeof(RawInput) ~= "table" then
				return false
			end
			for _, value in {
				"tool",
				"name",
				"action",
				"command",
				"toolName"
			} do
				local Text: string = RawInput[value]
				
				if typeof(Text) == "string" and config[string.lower(Text)] == true then
					return true
				end
			end
			return false
		end
	end
	return true
end

local _ = function(Text: string)
	local Match: string? = string.match(Text, "^%s*Saved as version%s+(%d+)%s*%.?%s*$")
	
	return if Match == nil then nil else tonumber(Match)
end

local list = { "version", "versionNumber", "publishedVersionNumber" }
local config1 = { failed = true, failure = true, error = true }

local _ = function(p3)
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, p3)
	
	return if Success and typeof(Result) == "table" then Result else nil
end

local function readVersionField(Content)
	-- upvalues: config1 (copy), list (copy)
	if typeof(Content) ~= "table" then
		return nil
	end
	if typeof(Content.status) == "string" and config1[string.lower(Content.status)] then
		return nil
	end
	local Number = nil
	for _, value in list do
		local ContentEntry = Content[value]
		Number = if typeof(ContentEntry) == "number" or typeof(ContentEntry) == "string" then tonumber(ContentEntry) else nil
		
		if Number ~= nil and Number >= 1 and Number % 1 == 0 then
			return Number
		end
	end
	return nil
end

local function getValuePublishedVersionNumber(RawOutput, p3)
	-- upvalues: readVersionField (copy), HttpService (copy)
	if typeof(RawOutput) == "table" then
		return (readVersionField(RawOutput))
	elseif typeof(RawOutput) ~= "string" then
		return nil
	else
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, RawOutput)
		local Result1 = if Success and typeof(Result) == "table" then Result else nil
		local VersionField = readVersionField(Result1)
		
		if VersionField ~= nil then
			return VersionField
		end
		local IsString: boolean = Result1 ~= nil and (Result1.type == "text" and typeof(Result1.text) == "string")
		local Text = if IsString then Result1.text elseif p3 then RawOutput else nil
		
		if Text == nil then
			return nil
		else
			local Match: string? = string.match(Text, "^%s*Saved as version%s+(%d+)%s*%.?%s*$")
			
			return if Match == nil then nil else tonumber(Match)
		end
	end
end

local function getToolCallPublishedVersionNumber(p3, p4)
	-- upvalues: getValuePublishedVersionNumber (copy), readVersionField (copy)
	local Content = p3.content
	
	if typeof(Content) == "table" then
		local ValuePublishedVersionNumber = nil
		for _, value in Content do
			local Content1 = if typeof(value.content) == "table" then value.content else value
			ValuePublishedVersionNumber = getValuePublishedVersionNumber(Content1.text, p4) or readVersionField(Content1)
			
			if ValuePublishedVersionNumber ~= nil then
				return ValuePublishedVersionNumber
			end
		end
	end
	return (getValuePublishedVersionNumber(p3.rawOutput, p4))
end

return {
	PUBLISH_PLACE_TOOL_IDENTIFIERS = List,
	includesPublishPlaceTool = function(p5): boolean
		-- upvalues: toolCallMatchesPublishPlace (copy)
		for _, toolCall in p5.toolCalls do
			if toolCall.status ~= "failed" and toolCallMatchesPublishPlace(toolCall) then
				return true
			end
		end
		return false
	end,
	toolCallMatchesPublishPlace = toolCallMatchesPublishPlace,
	getLatestSuccessfulResult = function(p6, _)
		-- upvalues: isSaveAndPublishToolCall (copy), getToolCallPublishedVersionNumber (copy), DebugModule (copy)
		if p6 == nil then
			return nil
		end
		local v1 = nil
		
		for ToolCallId, toolCall in p6.toolCalls do
			if toolCall.status == "completed" and isSaveAndPublishToolCall(toolCall) then
				local ToolCallPublishedVersionNumber: number = getToolCallPublishedVersionNumber(toolCall, true)
				
				if ToolCallPublishedVersionNumber == nil then
					DebugModule.log("warn", "completed save_and_publish result is not parseable", {
						toolCallId = toolCall.toolCallId,
						title = toolCall.title,
						status = toolCall.status,
						contentBlockCount = if typeof(toolCall.content) == "table" then #toolCall.content else 0,
						hasRawOutput = toolCall.rawOutput ~= nil
					})
				else
					v1 = {
						toolCallId = ToolCallId,
						publishedVersionNumber = ToolCallPublishedVersionNumber,
						rollbackTargetVersionNumber = if ToolCallPublishedVersionNumber > 1 then ToolCallPublishedVersionNumber - 1 else nil
					}
				end
			end
		end
		return v1
	end
}