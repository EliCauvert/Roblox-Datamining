-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.6ms ]]

local HttpService = game:GetService("HttpService")
local DebugModule = require(script.Parent.debug)
local _ = require(script.Parent.types)
local List = {
	"studio_save_and_publish",
	"cas_save_and_publish",
	"save_and_publish"
}
local T = {}

for _, Value in List do
	T[string.lower((string.gsub(Value, "[_%-%s]", "")))] = true
end
local Set = {
	save_and_publish = true,
	cas_save_and_publish = true,
	studio_save_and_publish = true
}

local function normalizeToolIdentifier(Text: string): string
	return string.lower((string.gsub(Text, "[_%-%s]", "")))
end

local function identifierMatchesPublish(Text: string): boolean --[[ Line: 44 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: T (copy)
	local Lowered = string.lower((string.gsub(Text, "[_%-%s]", "")))
	
	return if T[Lowered] then true else string.find(Lowered, "publishplace", 1, true) ~= nil
end

local function valueLooksLikePublishTool(Text: string): boolean
	-- upvalues: T (copy)
	local HasFoundAt = false
	
	if typeof(Text) == "string" then
		HasFoundAt = false
		
		if Text ~= "" then
			local Lowered = string.lower((string.gsub(Text, "[_%-%s]", "")))
			
			if T[Lowered] then
				return true
			end
			HasFoundAt = string.find(Lowered, "publishplace", 1, true) ~= nil
		end
	end
	return HasFoundAt
end

local function isSaveAndPublishValue(Text: string): boolean --[[ Line: 56 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Set (copy)
	return typeof(Text) == "string" and Set[string.lower(Text)] == true
end

local function toolCallMatchesPublishPlace(p1): boolean
	-- upvalues: T (copy), identifierMatchesPublish (copy)
	local Kind: string = p1.kind
	local Flag = false
	
	if typeof(Kind) == "string" then
		Flag = false
		
		if Kind ~= "" then
			Flag = identifierMatchesPublish(Kind)
		end
	end
	if not Flag then
		local Title: string = p1.title
		local Flag1 = false
		
		if typeof(Title) == "string" then
			Flag1 = false
			
			if Title ~= "" then
				Flag1 = identifierMatchesPublish(Title)
			end
		end
		if not Flag1 then
			local RawInput = p1.rawInput
			
			if typeof(RawInput) ~= "table" then
				return false
			end
			for _, Value in {
				"tool",
				"name",
				"action",
				"command",
				"toolName"
			} do
				local RawInputEntry: string = RawInput[Value]
				local Flag2 = false
				
				if typeof(RawInputEntry) == "string" then
					Flag2 = false
					
					if RawInputEntry ~= "" then
						Flag2 = identifierMatchesPublish(RawInputEntry)
					end
				end
				if Flag2 then
					return true
				end
			end
			return false
		end
	end
	return true
end

local function isSaveAndPublishToolCall(p2): boolean
	-- upvalues: Set (copy), isSaveAndPublishValue (copy)
	local Title: string = p2.title
	
	if typeof(Title) ~= "string" or Set[string.lower(Title)] ~= true then
		local Kind: string = p2.kind
		
		if typeof(Kind) ~= "string" or Set[string.lower(Kind)] ~= true then
			local RawInput = p2.rawInput
			
			if typeof(RawInput) ~= "table" then
				return false
			end
			for _, Value in {
				"tool",
				"name",
				"action",
				"command",
				"toolName"
			} do
				local RawInputEntry: string = RawInput[Value]
				
				if isSaveAndPublishValue(RawInputEntry) then
					return true
				end
			end
			return false
		end
	end
	return true
end

local function parsePublishedVersionNumber(Text: string) --[[ Line: 111 | Recovered 1 call inlined by the compiler ]]
	local Match: string? = string.match(Text, "^%s*Saved as version%s+(%d+)%s*%.?%s*$")
	
	return if Match == nil then nil else tonumber(Match)
end

local List1 = { "version", "versionNumber", "publishedVersionNumber" }
local Set1 = { failed = true, failure = true, error = true }

local function decodeJson(p3)
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, p3)
	
	return if Success and typeof(Result) == "table" then Result else nil
end

local function readVersionField(Content)
	-- upvalues: Set1 (copy), List1 (copy)
	if typeof(Content) ~= "table" then
		return nil
	end
	if typeof(Content.status) == "string" and Set1[string.lower(Content.status)] then
		return nil
	end
	local Number = nil
	for _, Value in List1 do
		local ContentEntry = Content[Value]
		Number = if typeof(ContentEntry) == "number" or typeof(ContentEntry) == "string" then tonumber(ContentEntry) else nil
		
		if Number ~= nil and Number >= 1 and Number % 1 == 0 then
			return Number
		end
	end
	return nil
end

local function getValuePublishedVersionNumber(RawOutput, p3)
	-- upvalues: readVersionField (copy), HttpService (copy), parsePublishedVersionNumber (copy)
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
			return parsePublishedVersionNumber(Text)
		end
	end
end

local function getToolCallPublishedVersionNumber(p3, p4)
	-- upvalues: getValuePublishedVersionNumber (copy), readVersionField (copy)
	local Content = p3.content
	
	if typeof(Content) == "table" then
		local ValuePublishedVersionNumber = nil
		for _, Value in Content do
			local Content1 = if typeof(Value.content) == "table" then Value.content else Value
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
		for _, ToolCall in p5.toolCalls do
			if ToolCall.status ~= "failed" and toolCallMatchesPublishPlace(ToolCall) then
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
		
		for ToolCallId, ToolCall in p6.toolCalls do
			if ToolCall.status == "completed" and isSaveAndPublishToolCall(ToolCall) then
				local ToolCallPublishedVersionNumber: number = getToolCallPublishedVersionNumber(ToolCall, true)
				
				if ToolCallPublishedVersionNumber == nil then
					DebugModule.log("warn", "completed save_and_publish result is not parseable", {
						toolCallId = ToolCall.toolCallId,
						title = ToolCall.title,
						status = ToolCall.status,
						contentBlockCount = if typeof(ToolCall.content) == "table" then #ToolCall.content else 0,
						hasRawOutput = ToolCall.rawOutput ~= nil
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