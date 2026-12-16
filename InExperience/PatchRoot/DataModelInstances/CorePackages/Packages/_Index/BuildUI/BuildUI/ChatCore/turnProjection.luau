local BuildUI = script:FindFirstAncestor("BuildUI")
local CASDataHydrationModule = require(BuildUI.CASDataHydration)
local ChatHostModule = require(BuildUI.ChatHost)
local _ = require(script.Parent.chatTypes)
local StepSentencesModule = require(script.Parent.stepSentences)
local TurnDisplayModule = require(script.Parent.turnDisplay)
local ChatStringKeys = ChatHostModule.ChatStringKeys
local PublishToolUtils = CASDataHydrationModule.PublishToolUtils
local StudioAskUserTool = CASDataHydrationModule.StudioAskUserTool
local StudioProposePlanTool = CASDataHydrationModule.StudioProposePlanTool
local GetToolDisplaySummaryFunction = require(script.Parent.toolDisplaySummary).getToolDisplaySummary
local SplitThoughtFunction = require(script.Parent.thoughtHeading).splitThought
local ASSISTANTSTOPPEDTEXT = TurnDisplayModule.ASSISTANT_STOPPED_TEXT
local CountToolCallsFunction = TurnDisplayModule.countToolCalls
local GetAskUserActivityLabelFunction = TurnDisplayModule.getAskUserActivityLabel
local GetLocalToolWaitSecondsFunction = TurnDisplayModule.getLocalToolWaitSeconds
local GetSummaryToolActivityFunction = TurnDisplayModule.getSummaryToolActivity
local config = {
	submittedToolCallIds = {},
	askUserByToolCallId = {},
	planByToolCallId = {}
}

local function contentBlocksToText(AssistantMessage): string
	local List = {}
	
	for _, value in AssistantMessage do
		if value.type == "text" and typeof(value.text) == "string" then
			table.insert(List, value.text)
		end
	end
	return table.concat(List)
end

local function getAssistantMessageTexts(p1)
	-- upvalues: contentBlocksToText (copy)
	local List = {}
	
	for _, value in p1.assistantMessageOrder do
		local AssistantMessage = p1.assistantMessages[value]
		local NoAssistantMessage = AssistantMessage == nil
		local ContentBlocksToTextResult = nil
		
		if not NoAssistantMessage then
			ContentBlocksToTextResult = contentBlocksToText(AssistantMessage)
			NoAssistantMessage = ContentBlocksToTextResult == ""
		end
		if not NoAssistantMessage then
			table.insert(List, ContentBlocksToTextResult)
		end
	end
	return List
end

local function _(p2, p3)
	if p3.turnKey == nil then
		local SessionId = p3.sessionId or (if p2 == nil then "pending-session" else p2.sessionId)
		local SequenceId = if p3.turnFeedbackIds == nil or typeof(p3.turnFeedbackIds) == "function" then nil else p3.turnFeedbackIds.sequenceId
		
		return if SequenceId == nil then SessionId else `{SessionId}:{SequenceId}`
	else
		return p3.turnKey
	end
end

local function makeSegmentKey(TurnKey, ...): string
	local List = { TurnKey }
	
	for _, value in { ... } do
		table.insert(List, (tostring(value)))
	end
	return table.concat(List, ":")
end

local _ = function(p2)
	local List = {}
	
	for activitySlot in p2.activitySlots do
		table.insert(List, activitySlot)
	end
	table.sort(List)
	
	return List
end

local function makeTurnActivityItem(p3, ActivitySlot)
	-- upvalues: GetToolDisplaySummaryFunction (copy)
	if ActivitySlot.kind == "thought" then
		return { kind = "thought", text = ActivitySlot.text }
	elseif ActivitySlot.kind == "tool_call" then
		local ToolCall = p3.toolCalls[ActivitySlot.toolCallId]
		
		return {
			kind = "tool_call",
			toolCallId = ActivitySlot.toolCallId,
			title = if ToolCall then ToolCall.title else nil,
			status = if ToolCall then ToolCall.status else nil,
			displaySummary = if ToolCall then GetToolDisplaySummaryFunction(ToolCall.title, ToolCall.rawInput) else nil
		}
	else
		return nil
	end
end

local _ = function(Key, Text, IsError, ErrorCode)
	return if Text == "" then nil else {
		kind = "agent_message",
		key = Key,
		text = Text,
		isError = IsError,
		errorCode = ErrorCode
	}
end

local function hasHeadedThought(ActivityItems): boolean
	-- upvalues: SplitThoughtFunction (copy)
	for _, activityItem in ActivityItems do
		if activityItem.kind == "thought" and SplitThoughtFunction(activityItem.text).title ~= nil then
			return true
		end
	end
	return false
end

local function makeCompletedActivitySummary(ActivityItems, Key)
	-- upvalues: CountToolCallsFunction (copy), hasHeadedThought (copy), GetSummaryToolActivityFunction (copy)
	return if #ActivityItems == 0 then nil elseif CountToolCallsFunction(ActivityItems) == 0 and not hasHeadedThought(ActivityItems) then nil else {
		kind = "activity_summary",
		summaryKind = "completed",
		isLoading = false,
		key = Key,
		summaryToolActivity = GetSummaryToolActivityFunction(ActivityItems, "completed"),
		activityItems = ActivityItems,
		actionCount = CountToolCallsFunction(ActivityItems)
	}
end

local function getRunningThoughtHeading(p3)
	-- upvalues: StepSentencesModule (copy), SplitThoughtFunction (copy)
	local Title = nil
	for i = #p3, 1, -1 do
		local TurnActivityItem = p3[i]
		
		if TurnActivityItem.kind ~= "tool_call" then
			if TurnActivityItem.kind == "thought" then
				Title = SplitThoughtFunction(TurnActivityItem.text).title
				
				if Title ~= nil then
					return Title
				end
			end
		elseif not StepSentencesModule.isActiveCall(TurnActivityItem) then
			return nil
		end
	end
	return nil
end

local function makeActiveActivitySummary(ActivityItems, IsLoading, Key, CHATASSISTANTLOADING, Enabled, p4, p5)
	-- upvalues: GetSummaryToolActivityFunction (copy), ChatStringKeys (copy)
	if #ActivityItems == 0 and not IsLoading then
		return nil
	end
	local Active = nil
	
	if CHATASSISTANTLOADING == nil then
		Active = GetSummaryToolActivityFunction(ActivityItems, "active")
		
		if Active == nil and Enabled == true then
			Active = p5
		end
	end
	local CHATASSISTANTLOADING1 = CHATASSISTANTLOADING
	local HasDisplaySummary: boolean = Active ~= nil and (Active.kind == "tool_call" and Active.displaySummary ~= nil)
	
	if CHATASSISTANTLOADING1 == nil and p4 ~= nil and not HasDisplaySummary then
		CHATASSISTANTLOADING1 = p4
		Active = nil
	end
	if CHATASSISTANTLOADING1 == nil and Active == nil then
		CHATASSISTANTLOADING1 = ChatStringKeys.CHAT_ASSISTANT_LOADING
	end
	return {
		kind = "activity_summary",
		summaryKind = "active",
		key = Key,
		label = CHATASSISTANTLOADING1,
		summaryToolActivity = Active,
		activityItems = ActivityItems,
		isLoading = IsLoading,
		isWaitingForLocalTool = Enabled
	}
end

local function countActionsInSegments(Segments): number
	-- upvalues: CountToolCallsFunction (copy)
	local Total = 0
	
	for _, segment in Segments do
		if segment.kind == "activity_summary" then
			Total += segment.actionCount or CountToolCallsFunction(segment.activityItems)
		end
	end
	return Total
end

local function getAnsweredPromptsByToolCallId(p4)
	-- upvalues: StudioAskUserTool (copy)
	local t = {}
	
	for _, value in StudioAskUserTool.getAnsweredPromptsFromTurnState(p4) do
		if value.toolCallId ~= nil then
			local ToolCallId = value.toolCallId
			
			if t[ToolCallId] == nil then
				t[ToolCallId] = {}
			end
			table.insert(t[ToolCallId], value)
		end
	end
	return t
end

local function getCompletedPlansByToolCallId(p5)
	-- upvalues: StudioProposePlanTool (copy)
	local t = {}
	
	for _, value in StudioProposePlanTool.getCompletedPlansFromTurnState(p5) do
		if value.toolCallId ~= nil then
			t[value.toolCallId] = value
		end
	end
	return t
end

local _ = function(p6, ToolCallId, CallOrder, p7, IsActive, AnswerStackPrompt, PlanProposal)
	-- upvalues: makeSegmentKey (copy)
	return {
		kind = "client_tool",
		key = makeSegmentKey(p6, "client-tool", ToolCallId, p7),
		toolCallId = ToolCallId,
		callOrder = CallOrder,
		isActive = IsActive,
		answerStackPrompt = AnswerStackPrompt,
		planProposal = PlanProposal
	}
end

local _ = function(p6, ToolCallId, Entry)
	-- upvalues: makeSegmentKey (copy)
	return {
		kind = "client_tool",
		isActive = false,
		answerStackPrompt = nil,
		planProposal = nil,
		key = makeSegmentKey(p6, "client-tool", ToolCallId, 1),
		toolCallId = ToolCallId,
		callOrder = Entry[1].callOrder or 0,
		answeredPrompts = Entry
	}
end

local function projectAskUserSegments(p6, p7, ToolCallId, p8, p9)
	-- upvalues: makeSegmentKey (copy), StudioAskUserTool (copy)
	local ToolCall = p6.toolCalls[ToolCallId]
	
	if ToolCall == nil then
		return {}
	end
	local AnsweredPrompts = p8[ToolCallId]
	
	if AnsweredPrompts ~= nil and #AnsweredPrompts > 0 then
		return {
			{
				kind = "client_tool",
				isActive = false,
				answerStackPrompt = nil,
				planProposal = nil,
				key = makeSegmentKey(p7, "client-tool", ToolCallId, 1),
				toolCallId = ToolCallId,
				callOrder = AnsweredPrompts[1].callOrder or 0,
				answeredPrompts = AnsweredPrompts
			}
		}
	end
	local ExtractQuestionsFromToolCallResult = StudioAskUserTool.extractQuestionsFromToolCall(ToolCall)
	local AskUserByToolCallIdEntry = p9.askUserByToolCallId[ToolCallId]
	
	if ExtractQuestionsFromToolCallResult == nil or AskUserByToolCallIdEntry == nil then
		return {}
	end
	local List = {}
	local Selection = nil
	
	for i, Question in ExtractQuestionsFromToolCallResult do
		Selection = AskUserByToolCallIdEntry.selections[i]
		
		if i == AskUserByToolCallIdEntry.currentIndex and not p9.submittedToolCallIds[ToolCallId] then
			table.insert(List, {
				kind = "client_tool",
				isActive = true,
				planProposal = nil,
				key = makeSegmentKey(p7, "client-tool", ToolCallId, i),
				toolCallId = ToolCallId,
				callOrder = AskUserByToolCallIdEntry.callOrder,
				answerStackPrompt = {
					question = Question,
					selectedOptionId = if Selection == nil then nil else Selection.selectedOptionId,
					customResponseText = if Selection == nil then nil else Selection.customResponseText,
					toolCallId = ToolCallId,
					callOrder = AskUserByToolCallIdEntry.callOrder,
					isLastQuestion = #ExtractQuestionsFromToolCallResult <= i
				}
			})
			break
		end
		if Selection == nil then break end
		table.insert(List, {
			kind = "client_tool",
			isActive = false,
			planProposal = nil,
			key = makeSegmentKey(p7, "client-tool", ToolCallId, i),
			toolCallId = ToolCallId,
			callOrder = AskUserByToolCallIdEntry.callOrder,
			answerStackPrompt = {
				question = Question,
				selectedOptionId = Selection.selectedOptionId,
				customResponseText = Selection.customResponseText,
				toolCallId = ToolCallId,
				callOrder = AskUserByToolCallIdEntry.callOrder,
				isLastQuestion = #ExtractQuestionsFromToolCallResult <= i
			}
		})
	end
	if not p9.submittedToolCallIds[ToolCallId] or AskUserByToolCallIdEntry.isSubmitting or #List <= 0 then
		return List
	end
	local AnsweredPrompts1 = {}
	
	for _, value in List do
		table.insert(AnsweredPrompts1, value.answerStackPrompt)
	end
	return {
		{
			kind = "client_tool",
			isActive = false,
			answerStackPrompt = nil,
			planProposal = nil,
			key = makeSegmentKey(p7, "client-tool", ToolCallId, 1),
			toolCallId = ToolCallId,
			callOrder = AnsweredPrompts1[1].callOrder or 0,
			answeredPrompts = AnsweredPrompts1
		}
	}
end

local function projectPlanSegments(p10, p11, ToolCallId, p12, p13)
	-- upvalues: makeSegmentKey (copy), StudioProposePlanTool (copy)
	local ToolCall = p10.toolCalls[ToolCallId]
	
	if ToolCall == nil then
		return {}
	end
	local PlanProposal = p12[ToolCallId]
	
	if PlanProposal == nil then
		local PlanByToolCallIdEntry = p13.planByToolCallId[ToolCallId]
		local ExtractPlanFromToolCallResult = StudioProposePlanTool.extractPlanFromToolCall(ToolCall)
		
		return if ExtractPlanFromToolCallResult == nil or PlanByToolCallIdEntry == nil then {} else {
			{
				kind = "client_tool",
				answerStackPrompt = nil,
				key = makeSegmentKey(p11, "client-tool", ToolCallId, 1),
				toolCallId = ToolCallId,
				callOrder = PlanByToolCallIdEntry.callOrder,
				isActive = PlanByToolCallIdEntry.isAccepted ~= true and (PlanByToolCallIdEntry.feedbackText == nil and not p13.submittedToolCallIds[ToolCallId]),
				planProposal = {
					title = ExtractPlanFromToolCallResult.title,
					textContent = ExtractPlanFromToolCallResult.textContent,
					summary = ExtractPlanFromToolCallResult.summary,
					toolCallId = ToolCallId,
					callOrder = PlanByToolCallIdEntry.callOrder,
					isAccepted = PlanByToolCallIdEntry.isAccepted,
					feedbackText = PlanByToolCallIdEntry.feedbackText
				}
			}
		}
	else
		return {
			{
				kind = "client_tool",
				isActive = false,
				answerStackPrompt = nil,
				key = makeSegmentKey(p11, "client-tool", ToolCallId, 1),
				toolCallId = ToolCallId,
				callOrder = PlanProposal.callOrder or 0,
				planProposal = PlanProposal
			}
		}
	end
end

local _ = function(p10, p11, ToolCallId, p12, p13, p14)
	-- upvalues: projectAskUserSegments (copy), projectPlanSegments (copy)
	local ProjectAskUserSegmentsResult = projectAskUserSegments(p10, p11, ToolCallId, p12, p14)
	
	return if #ProjectAskUserSegmentsResult > 0 then ProjectAskUserSegmentsResult else projectPlanSegments(p10, p11, ToolCallId, p13, p14)
end

local function getActiveAskUserActivityLabel(p10, ToolCallId, p11)
	-- upvalues: ChatStringKeys (copy), StudioAskUserTool (copy), GetAskUserActivityLabelFunction (copy)
	local AskUserByToolCallIdEntry = p11.askUserByToolCallId[ToolCallId]
	local ToolCall = p10.toolCalls[ToolCallId]
	
	if AskUserByToolCallIdEntry == nil or ToolCall == nil then
		return nil
	elseif p11.submittedToolCallIds[ToolCallId] then
		return ChatStringKeys.CHAT_ASSISTANT_LOADING
	else
		local ExtractQuestionsFromToolCallResult = StudioAskUserTool.extractQuestionsFromToolCall(ToolCall)
		
		if ExtractQuestionsFromToolCallResult == nil then
			return nil
		else
			local ExtractQuestionsFromToolCallResultEntry = ExtractQuestionsFromToolCallResult[AskUserByToolCallIdEntry.currentIndex]
			
			return GetAskUserActivityLabelFunction(#ExtractQuestionsFromToolCallResult, if ExtractQuestionsFromToolCallResultEntry == nil then nil else #ExtractQuestionsFromToolCallResultEntry.options)
		end
	end
end

local function projectWorkSegments(p10, TurnKey, p11, NoIsDone)
	-- upvalues: getAnsweredPromptsByToolCallId (copy), getCompletedPlansByToolCallId (copy), makeSegmentKey (copy), makeActiveActivitySummary (copy), getRunningThoughtHeading (copy), makeCompletedActivitySummary (copy), contentBlocksToText (copy), makeTurnActivityItem (copy), projectAskUserSegments (copy), projectPlanSegments (copy), getActiveAskUserActivityLabel (copy)
	local List = {}
	local ActivityItems = {}
	local v1 = nil
	local Flag = false
	local v2 = nil
	local AnsweredPromptsByToolCallId = getAnsweredPromptsByToolCallId(p10)
	local CompletedPlansByToolCallId = getCompletedPlansByToolCallId(p10)
	local v3 = nil
	
	local function flushActivity(p12, PendingAgentMessageSequenceIndex)
		-- upvalues: makeSegmentKey (upval), TurnKey (copy), v3 (ref), List (copy), NoIsDone (copy), makeActiveActivitySummary (upval), ActivityItems (ref), v1 (ref), Flag (ref), getRunningThoughtHeading (upval), v2 (ref), makeCompletedActivitySummary (upval)
		local SegmentKey = makeSegmentKey(TurnKey, if v3 == nil and p12 then "activity-trailing" else "activity", v3 or (PendingAgentMessageSequenceIndex or #List + 1))
		local ActiveActivitySummary = if NoIsDone and p12 then makeActiveActivitySummary(ActivityItems, true, SegmentKey, v1, Flag, getRunningThoughtHeading(ActivityItems), v2) else makeCompletedActivitySummary(ActivityItems, SegmentKey)
		
		if ActiveActivitySummary ~= nil then
			table.insert(List, ActiveActivitySummary)
		end
		ActivityItems = {}
		v3 = nil
		v1 = nil
		Flag = false
		v2 = nil
	end
	
	local ContentBlocksToTextResult = contentBlocksToText(p10.pendingAgentMessageContent)
	local Flag1 = false
	
	local function emitPendingAgentMessage()
		-- upvalues: Flag1 (ref), ContentBlocksToTextResult (copy), flushActivity (copy), p10 (copy), makeSegmentKey (upval), TurnKey (copy), List (copy)
		Flag1 = true
		
		if ContentBlocksToTextResult == "" then return end
		flushActivity(false, p10.pendingAgentMessageSequenceIndex)
		local PendingAgentMessage = if p10.pendingAgentMessageSequenceIndex == nil then makeSegmentKey(TurnKey, "pending-agent-message") else makeSegmentKey(TurnKey, "agent-message", p10.pendingAgentMessageSequenceIndex)
		local Config = if ContentBlocksToTextResult == "" then nil else {
			kind = "agent_message",
			isError = nil,
			errorCode = nil,
			key = PendingAgentMessage,
			text = ContentBlocksToTextResult
		}
		
		if Config ~= nil then
			table.insert(List, Config)
		end
	end
	
	local List1 = {}
	
	for activitySlot in p10.activitySlots do
		table.insert(List1, activitySlot)
	end
	table.sort(List1)
	
	for _, value in List1 do
		local PendingAgentMessageSequenceIndex = p10.pendingAgentMessageSequenceIndex
		
		if not Flag1 and PendingAgentMessageSequenceIndex ~= nil and PendingAgentMessageSequenceIndex < value then
			emitPendingAgentMessage()
		end
		local ActivitySlot = p10.activitySlots[value]
		
		if ActivitySlot.kind == "agent_message" then
			flushActivity(false, value)
			local AgentMessage = makeSegmentKey(TurnKey, "agent-message", value)
			local Text = ActivitySlot.text
			local Config = if Text == "" then nil else {
				kind = "agent_message",
				isError = nil,
				errorCode = nil,
				key = AgentMessage,
				text = Text
			}
			
			if Config ~= nil then
				table.insert(List, Config)
			end
		elseif ActivitySlot.kind == "thought" then
			local TurnActivityItem = makeTurnActivityItem(p10, ActivitySlot)
			
			if TurnActivityItem ~= nil then
				table.insert(ActivityItems, TurnActivityItem)
				v3 = v3 or value
			end
		elseif ActivitySlot.kind == "tool_call" then
			local ToolCallId = ActivitySlot.toolCallId
			local ProjectAskUserSegmentsResult = projectAskUserSegments(p10, TurnKey, ToolCallId, AnsweredPromptsByToolCallId, p11)
			local ProjectAskUserSegmentsResult1 = if #ProjectAskUserSegmentsResult > 0 then ProjectAskUserSegmentsResult else projectPlanSegments(p10, TurnKey, ToolCallId, CompletedPlansByToolCallId, p11)
			
			if #ProjectAskUserSegmentsResult1 > 0 then
				flushActivity(false, value)
				
				for _, value1 in ProjectAskUserSegmentsResult1 do
					table.insert(List, value1)
					
					if value1.isActive then
						Flag = true
					end
				end
				if NoIsDone then
					v2 = makeTurnActivityItem(p10, ActivitySlot)
					v1 = getActiveAskUserActivityLabel(p10, ActivitySlot.toolCallId, p11)
				end
			else
				local TurnActivityItem = makeTurnActivityItem(p10, ActivitySlot)
				
				if TurnActivityItem ~= nil then
					table.insert(ActivityItems, TurnActivityItem)
					v3 = v3 or value
				end
			end
		end
	end
	if not Flag1 then
		emitPendingAgentMessage()
	end
	flushActivity(true, nil)
	
	return List
end

local function makeTurnWorkSegment(TurnKey, Segments, EventMetaBySequenceId, StartSequenceId, EndSequenceId, p12)
	-- upvalues: countActionsInSegments (copy), ChatStringKeys (copy), makeSegmentKey (copy)
	if #Segments == 0 then
		return nil
	end
	local CountActionsInSegmentsResult = countActionsInSegments(Segments)
	local CHATTURNACTIVITY = nil
	local Largest = nil
	
	if EventMetaBySequenceId ~= nil and StartSequenceId ~= nil and EndSequenceId ~= nil then
		local EventMetaBySequenceIdEntry = EventMetaBySequenceId[StartSequenceId]
		local EventMetaBySequenceIdEntry1 = EventMetaBySequenceId[EndSequenceId]
		local EmittedTime = if EventMetaBySequenceIdEntry == nil then nil else EventMetaBySequenceIdEntry.emittedTime
		local EmittedTime1 = if EventMetaBySequenceIdEntry1 == nil then nil else EventMetaBySequenceIdEntry1.emittedTime
		local _DateTime = if EmittedTime == nil or EmittedTime == "" then nil else DateTime.fromIsoDate(EmittedTime)
		local _DateTime1 = if EmittedTime1 == nil or EmittedTime1 == "" then nil else DateTime.fromIsoDate(EmittedTime1)
		
		if _DateTime ~= nil and _DateTime1 ~= nil then
			local UnixTimestampMillisRatio = (_DateTime1.UnixTimestampMillis - _DateTime.UnixTimestampMillis) / 1000
			Largest = if p12 == nil then UnixTimestampMillisRatio else math.max(0, UnixTimestampMillisRatio - p12)
		end
	end
	if Largest == nil and CountActionsInSegmentsResult == 0 then
		CHATTURNACTIVITY = ChatStringKeys.CHAT_TURN_ACTIVITY
	end
	return {
		kind = "turn_work",
		key = makeSegmentKey(TurnKey, "work"),
		label = CHATTURNACTIVITY,
		segments = Segments,
		actionCount = CountActionsInSegmentsResult,
		workedDurationSeconds = Largest
	}
end

local function addTerminalAssistantMessageSegments(List, p12, TurnKey)
	-- upvalues: getAssistantMessageTexts (copy), makeSegmentKey (copy)
	for i, Text in getAssistantMessageTexts(p12) do
		local TerminalAgentMessage = makeSegmentKey(TurnKey, "terminal-agent-message", i)
		local Config = if Text == "" then nil else {
			kind = "agent_message",
			isError = nil,
			errorCode = nil,
			key = TerminalAgentMessage,
			text = Text
		}
		
		if Config ~= nil then
			table.insert(List, Config)
		end
	end
end

local function projectTurnSegments(p13, p14, OptimisticLocalTools)
	-- upvalues: projectWorkSegments (copy), GetLocalToolWaitSecondsFunction (copy), makeTurnWorkSegment (copy), addTerminalAssistantMessageSegments (copy), makeSegmentKey (copy), ChatStringKeys (copy), ASSISTANTSTOPPEDTEXT (copy), PublishToolUtils (copy)
	local TurnKey = nil
	if p14.turnKey == nil then
		local SessionId = p14.sessionId or (if p13 == nil then "pending-session" else p13.sessionId)
		local SequenceId = if p14.turnFeedbackIds == nil or typeof(p14.turnFeedbackIds) == "function" then nil else p14.turnFeedbackIds.sequenceId
		TurnKey = if SequenceId == nil then SessionId else `{SessionId}:{SequenceId}`
	else
		TurnKey = p14.turnKey
	end
	local List = {}
	local TurnWorkSegment = makeTurnWorkSegment(TurnKey, projectWorkSegments(p13, TurnKey, OptimisticLocalTools, not p13.isDone), p13.eventMetaBySequenceId, p14.startSequenceId, p14.endSequenceId, (GetLocalToolWaitSecondsFunction(p13)))
	
	if TurnWorkSegment ~= nil then
		table.insert(List, TurnWorkSegment)
	end
	addTerminalAssistantMessageSegments(List, p13, TurnKey)
	
	if p13.status == "failed" or p13.stopReason == "error" then
		local Failure = makeSegmentKey(TurnKey, "failure")
		local CHATASSISTANTRESPONSEFAILED = ChatStringKeys.CHAT_ASSISTANT_RESPONSE_FAILED
		local ErrorCode = p13.errorCode
		local Config = if CHATASSISTANTRESPONSEFAILED == "" then nil else {
			kind = "agent_message",
			isError = true,
			key = Failure,
			text = CHATASSISTANTRESPONSEFAILED,
			errorCode = ErrorCode
		}
		
		if Config ~= nil then
			table.insert(List, Config)
		end
	elseif p13.status == "cancelled" or p13.stopReason == "cancelled" then
		local Cancelled = makeSegmentKey(TurnKey, "cancelled")
		local Config = if ASSISTANTSTOPPEDTEXT == "" then nil else {
			kind = "agent_message",
			isError = nil,
			errorCode = nil,
			key = Cancelled,
			text = ASSISTANTSTOPPEDTEXT
		}
		
		if Config ~= nil then
			table.insert(List, Config)
		end
	end
	if p13.isDone and PublishToolUtils.includesPublishPlaceTool(p13) and p14.showPlaytestCta == true then
		table.insert(List, {
			kind = "playtest_cta",
			key = makeSegmentKey(TurnKey, "playtest-cta")
		})
	end
	return List
end

return {
	getFinalAssistantMessageText = function(p13)
		-- upvalues: getAssistantMessageTexts (copy)
		local AssistantMessageTexts = getAssistantMessageTexts(p13)
		
		return AssistantMessageTexts[#AssistantMessageTexts]
	end,
	projectActiveTurnSegments = function(p13, p14)
		-- upvalues: projectTurnSegments (copy), config (copy)
		return (projectTurnSegments(p13, p14 or {}, if p14 and p14.optimisticLocalTools then p14.optimisticLocalTools else config))
	end,
	projectLoadingTurnSegments = function(p13)
		-- upvalues: makeActiveActivitySummary (copy), makeSegmentKey (copy), countActionsInSegments (copy), ChatStringKeys (copy)
		local TurnKey = nil
		if p13 == nil then
			TurnKey = "loading"
		elseif p13.turnKey == nil then
			local SessionId = p13.sessionId or "pending-session"
			local SequenceId = if p13.turnFeedbackIds == nil or typeof(p13.turnFeedbackIds) == "function" then nil else p13.turnFeedbackIds.sequenceId
			TurnKey = if SequenceId == nil then SessionId else `{SessionId}:{SequenceId}`
		else
			TurnKey = p13.turnKey
		end
		local ActiveActivitySummary = makeActiveActivitySummary({}, true, makeSegmentKey(TurnKey, "activity-trailing"), nil, nil, nil, nil)
		local Segments = {}
		
		if ActiveActivitySummary ~= nil then
			table.insert(Segments, ActiveActivitySummary)
		end
		local v4 = nil
		if #Segments == 0 then
			v4 = nil
		else
			local CountActionsInSegmentsResult = countActionsInSegments(Segments)
			local CHATTURNACTIVITY = nil
			local WorkedDurationSeconds = nil
			
			if WorkedDurationSeconds == nil and CountActionsInSegmentsResult == 0 then
				CHATTURNACTIVITY = ChatStringKeys.CHAT_TURN_ACTIVITY
			end
			v4 = {
				kind = "turn_work",
				key = makeSegmentKey(TurnKey, "work"),
				label = CHATTURNACTIVITY,
				segments = Segments,
				actionCount = CountActionsInSegmentsResult,
				workedDurationSeconds = WorkedDurationSeconds
			}
		end
		return if v4 == nil then {} else { v4 }
	end,
	projectSetupErrorSegments = function(Text, p13)
		-- upvalues: makeSegmentKey (copy)
		local TurnKey = nil
		if p13 == nil then
			TurnKey = "setup-error"
		elseif p13.turnKey == nil then
			local SessionId = p13.sessionId or "pending-session"
			local SequenceId = if p13.turnFeedbackIds == nil or typeof(p13.turnFeedbackIds) == "function" then nil else p13.turnFeedbackIds.sequenceId
			TurnKey = if SequenceId == nil then SessionId else `{SessionId}:{SequenceId}`
		else
			TurnKey = p13.turnKey
		end
		return {
			{
				kind = "agent_message",
				key = makeSegmentKey(TurnKey, "setup-error"),
				text = Text
			}
		}
	end
}