-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local CreatorAgentChatModule = require(BuildExperience.Parent.DataHydration.CreatorAgentChat)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local StudioAskUserTool = CreatorAgentChatModule.StudioAskUserTool
local StudioProposePlanTool = CreatorAgentChatModule.StudioProposePlanTool

local function parseEmittedTimeMillis(EmittedTime) --[[ Line: 20 | Recovered 2 calls inlined by the compiler ]]
	if typeof(EmittedTime) == "string" and EmittedTime ~= "" then
		local _DateTime = DateTime.fromIsoDate(EmittedTime)
		
		return if _DateTime == nil then nil else _DateTime.UnixTimestampMillis
	else
		return nil
	end
end

local function toolCallIsLocalPrompt(ToolCall): boolean --[[ Line: 28 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: StudioProposePlanTool (copy), StudioAskUserTool (copy)
	return StudioProposePlanTool.extractPlanFromToolCall(ToolCall) ~= nil or StudioAskUserTool.extractQuestionsFromToolCall(ToolCall) ~= nil
end

local function isActiveToolActivity(p1): boolean --[[ Line: 69 | Recovered 1 call inlined by the compiler ]]
	return p1.kind == "tool_call" and (p1.status == "pending" or (p1.status == "in_progress" or p1.status == nil))
end

return {
	ASSISTANT_STOPPED_TEXT = LocalizationStringsModule.CHAT_ASSISTANT_STOPPED,
	countToolCalls = function(List): number
		local Count = 0
		
		for _, Value in List do
			if Value.kind == "tool_call" then
				Count += 1
			end
		end
		return Count
	end,
	getAskUserActivityLabel = function(p1, p2)
		-- upvalues: LocalizationStringsModule (copy)
		return if p2 == 0 then LocalizationStringsModule.CHAT_QUESTION_COMPOSER_ANSWER elseif p1 == 1 then LocalizationStringsModule.CHAT_QUESTION_SINGLE else LocalizationStringsModule.CHAT_QUESTION_MULTIPLE
	end,
	getLocalToolWaitSeconds = function(p1): number
		-- upvalues: StudioProposePlanTool (copy), StudioAskUserTool (copy), parseEmittedTimeMillis (copy), toolCallIsLocalPrompt (copy)
		local EventMetaBySequenceId = p1.eventMetaBySequenceId
		
		if EventMetaBySequenceId == nil then
			return 0
		end
		local Total = 0
		
		for i, ActivitySlot in p1.activitySlots do
			if ActivitySlot.kind == "tool_call" then
				local ToolCall = p1.toolCalls[ActivitySlot.toolCallId]
				
				if ToolCall ~= nil and toolCallIsLocalPrompt(ToolCall) then
					local IDelta = i - 1
					local EventMetaBySequenceIdEntry = EventMetaBySequenceId[IDelta]
					local EventMetaBySequenceIdEntry1 = EventMetaBySequenceId[IDelta + 1]
					local EmittedTime = if EventMetaBySequenceIdEntry then EventMetaBySequenceIdEntry.emittedTime else nil
					local ParseEmittedTimeMillisResult = parseEmittedTimeMillis(EmittedTime)
					local EmittedTime1 = if EventMetaBySequenceIdEntry1 then EventMetaBySequenceIdEntry1.emittedTime else nil
					local ParseEmittedTimeMillisResult1 = parseEmittedTimeMillis(EmittedTime1)
					if ParseEmittedTimeMillisResult ~= nil and ParseEmittedTimeMillisResult1 ~= nil and ParseEmittedTimeMillisResult < ParseEmittedTimeMillisResult1 then
						Total += ParseEmittedTimeMillisResult1 - ParseEmittedTimeMillisResult
					end
				end
			end
		end
		return Total / 1000
	end,
	getSummaryToolActivity = function(List, p2)
		-- upvalues: isActiveToolActivity (copy)
		if p2 == "active" then
			local Item = nil
			for i = #List, 1, -1 do
				Item = List[i]
				
				if isActiveToolActivity(Item) then
					return Item
				end
			end
		else
			local Count = 0
			
			for _, Value in List do
				if Value.kind == "tool_call" then
					Count += 1
				end
			end
			if Count == 1 then
				for _, Value1 in List do
					if Value1.kind == "tool_call" then
						return Value1
					end
				end
			end
		end
		return nil
	end
}