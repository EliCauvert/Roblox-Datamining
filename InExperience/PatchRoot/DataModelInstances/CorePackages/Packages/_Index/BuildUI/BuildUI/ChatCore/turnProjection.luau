local BuildUI = script:FindFirstAncestor("BuildUI")
local CASDataHydrationModule = require(BuildUI.CASDataHydration)
local ChatHostModule = require(BuildUI.ChatHost)
local _ = require(script.Parent.chatTypes)
local LocalToolStepsModule = require(script.Parent.localToolSteps)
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
	planByToolCallId = {},
	devProductByToolCallId = {}
}

local function contentBlocksToText(PendingAgentMessageContent): string
	local List = {}
	
	for _, value in PendingAgentMessageContent do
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

local _ = function(p3, p4)
	local EventMetaBySequenceId = p3.eventMetaBySequenceId
	local EventMetaBySequenceIdEntry = if EventMetaBySequenceId == nil or p4 == nil then nil else EventMetaBySequenceId[p4]
	
	return if EventMetaBySequenceIdEntry == nil then nil else EventMetaBySequenceIdEntry.emittedTime
end

local _ = function(p3, p4: number)
	local v1 = if p4 == nil then nil else p4 - 1
	local EventMetaBySequenceId = p3.eventMetaBySequenceId
	local EventMetaBySequenceIdEntry = if EventMetaBySequenceId == nil or v1 == nil then nil else EventMetaBySequenceId[v1]
	
	return if EventMetaBySequenceIdEntry == nil then nil else EventMetaBySequenceIdEntry.emittedTime
end

local function makeTurnActivityItem(p3, ActivitySlot, EmittedTime)
	-- upvalues: GetToolDisplaySummaryFunction (copy)
	if ActivitySlot.kind == "thought" then
		return {
			kind = "thought",
			text = ActivitySlot.text,
			emittedTime = EmittedTime
		}
	elseif ActivitySlot.kind == "tool_call" then
		local ToolCall = p3.toolCalls[ActivitySlot.toolCallId]
		
		return {
			kind = "tool_call",
			toolCallId = ActivitySlot.toolCallId,
			title = if ToolCall then ToolCall.title else nil,
			status = if ToolCall then ToolCall.status else nil,
			displaySummary = if ToolCall then GetToolDisplaySummaryFunction(ToolCall.title, ToolCall.rawInput) else nil,
			emittedTime = EmittedTime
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

local function makeCompletedActivitySummary(ActivityItems, Key, p3, LocalToolSteps, IsInlineLocalToolSteps)
	-- upvalues: CountToolCallsFunction (copy), hasHeadedThought (copy), GetSummaryToolActivityFunction (copy)
	return if #ActivityItems == 0 then nil elseif CountToolCallsFunction(ActivityItems) == 0 and not hasHeadedThought(ActivityItems) then nil else {
		kind = "activity_summary",
		summaryKind = "completed",
		key = Key,
		summaryToolActivity = GetSummaryToolActivityFunction(ActivityItems, "completed"),
		activityItems = ActivityItems,
		actionCount = CountToolCallsFunction(ActivityItems),
		isLoading = IsInlineLocalToolSteps and p3,
		localToolSteps = LocalToolSteps
	}
end

local function getThinkingStartEmittedTime(p3, StartSequenceId)
	-- upvalues: contentBlocksToText (copy)
	local v1: number? = nil
	
	for i, activitySlot in p3.activitySlots do
		if activitySlot.kind == "agent_message" and activitySlot.text ~= "" and (v1 == nil or v1 < i) then
			v1 = i
		end
	end
	local PendingAgentMessageSequenceIndex = p3.pendingAgentMessageSequenceIndex
	
	if PendingAgentMessageSequenceIndex ~= nil and contentBlocksToText(p3.pendingAgentMessageContent) ~= "" and (v1 == nil or v1 < PendingAgentMessageSequenceIndex) then
		v1 = PendingAgentMessageSequenceIndex
	end
	if v1 == nil then
		local EventMetaBySequenceId = p3.eventMetaBySequenceId
		local EventMetaBySequenceIdEntry = if EventMetaBySequenceId == nil or StartSequenceId == nil then nil else EventMetaBySequenceId[StartSequenceId]
		
		return if EventMetaBySequenceIdEntry == nil then nil else EventMetaBySequenceIdEntry.emittedTime
	else
		local v2 = if v1 == nil then nil else v1 - 1
		local EventMetaBySequenceId = p3.eventMetaBySequenceId
		local EventMetaBySequenceIdEntry = if EventMetaBySequenceId == nil or v2 == nil then nil else EventMetaBySequenceId[v2]
		
		return if EventMetaBySequenceIdEntry == nil then nil else EventMetaBySequenceIdEntry.emittedTime
	end
end

local _ = function(p4, p5, p6, Enabled, StartEmittedTime)
	-- upvalues: StepSentencesModule (copy)
	if p4 ~= nil and p6 == nil and Enabled ~= true and not StepSentencesModule.hasSteps(p5) then
		p4.startEmittedTime = StartEmittedTime
		
		return
	end
end

local function getRunningThoughtHeading(p4, LocalToolSteps)
	-- upvalues: StepSentencesModule (copy), SplitThoughtFunction (copy)
	local Title = nil
	for i = #p4, 1, -1 do
		local TurnActivityItem = p4[i]
		
		if TurnActivityItem.kind ~= "tool_call" then
			if TurnActivityItem.kind == "thought" then
				Title = SplitThoughtFunction(TurnActivityItem.text).title
				
				if Title ~= nil then
					return Title
				end
			end
		elseif LocalToolSteps == nil or LocalToolSteps[TurnActivityItem.toolCallId] == nil then
			if not StepSentencesModule.isActiveCall(TurnActivityItem) then
				return nil
			end
		else
			return nil
		end
	end
	return nil
end

local function getItemsNamingTheHeader(ActivityItems, LocalToolSteps)
	-- upvalues: SplitThoughtFunction (copy)
	if LocalToolSteps == nil then
		return ActivityItems
	end
	local v3 = 0
	
	for i, activityItem in ActivityItems do
		local LocalToolStep = if activityItem.kind == "tool_call" then LocalToolSteps[activityItem.toolCallId] else nil
		
		if LocalToolStep ~= nil and not LocalToolStep.isWaiting then
			v3 = i
		end
	end
	if v3 > 0 then
		local List = {}
		
		for i1 = v3 + 1, #ActivityItems do
			local ActivityItem = ActivityItems[i1]
			
			if ActivityItem.kind == "tool_call" or ActivityItem.kind == "thought" and SplitThoughtFunction(ActivityItem.text).title ~= nil then
				table.insert(List, ActivityItem)
			end
		end
		return List
	else
		local List1 = {}
		
		for _, activityItem1 in ActivityItems do
			local LocalToolStep = if activityItem1.kind == "tool_call" then LocalToolSteps[activityItem1.toolCallId] else nil
			
			if LocalToolStep == nil or LocalToolStep.isWaiting then
				table.insert(List1, activityItem1)
			end
		end
		return List1
	end
end

local function makeActiveActivitySummary(ActivityItems, IsLoading, Key, CHATASSISTANTLOADING, Enabled, p5, p6, LocalToolSteps, Enabled1, IsInlineLocalToolSteps)
	-- upvalues: getItemsNamingTheHeader (copy), GetSummaryToolActivityFunction (copy), ChatStringKeys (copy)
	if #ActivityItems == 0 and not IsLoading then
		return nil
	end
	local v4: boolean = IsInlineLocalToolSteps and #getItemsNamingTheHeader(ActivityItems, LocalToolSteps) > 0
	
	if v4 and Enabled ~= true then
		CHATASSISTANTLOADING = nil
	end
	local Active = nil
	
	if CHATASSISTANTLOADING == nil then
		Active = GetSummaryToolActivityFunction(if IsInlineLocalToolSteps then getItemsNamingTheHeader(ActivityItems, LocalToolSteps) else ActivityItems, "active")
		
		if Active == nil and Enabled == true and not IsInlineLocalToolSteps then
			Active = p6
		end
	end
	local CHATASSISTANTLOADING1 = CHATASSISTANTLOADING
	local HasDisplaySummary: boolean = Active ~= nil and (Active.kind == "tool_call" and Active.displaySummary ~= nil)
	
	if CHATASSISTANTLOADING1 == nil and p5 ~= nil and not HasDisplaySummary then
		CHATASSISTANTLOADING1 = p5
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
		isWaitingForLocalTool = Enabled,
		localToolSteps = LocalToolSteps,
		hasLabelOverride = if IsInlineLocalToolSteps then CHATASSISTANTLOADING ~= nil or Enabled1 == true and not v4 else nil,
		ignoresEarlierSteps = if IsInlineLocalToolSteps then Enabled1 else nil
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

local function getAnsweredPromptsByToolCallId(p5)
	-- upvalues: StudioAskUserTool (copy)
	local t = {}
	
	for _, value in StudioAskUserTool.getAnsweredPromptsFromTurnState(p5) do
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

local function getCompletedPlansByToolCallId(p6)
	-- upvalues: StudioProposePlanTool (copy)
	local t = {}
	
	for _, value in StudioProposePlanTool.getCompletedPlansFromTurnState(p6) do
		if value.toolCallId ~= nil then
			t[value.toolCallId] = value
		end
	end
	return t
end

local _ = function(p7, ToolCallId, CallOrder, p8, IsActive, AnswerStackPrompt, PlanProposal, DevProductProposal)
	-- upvalues: makeSegmentKey (copy)
	return {
		kind = "client_tool",
		key = makeSegmentKey(p7, "client-tool", ToolCallId, p8),
		toolCallId = ToolCallId,
		callOrder = CallOrder,
		isActive = IsActive,
		answerStackPrompt = AnswerStackPrompt,
		planProposal = PlanProposal,
		devProductProposal = DevProductProposal
	}
end

local _ = function(p7, ToolCallId, Entry)
	-- upvalues: makeSegmentKey (copy)
	return {
		kind = "client_tool",
		isActive = false,
		answerStackPrompt = nil,
		planProposal = nil,
		devProductProposal = nil,
		key = makeSegmentKey(p7, "client-tool", ToolCallId, 1),
		toolCallId = ToolCallId,
		callOrder = Entry[1].callOrder or 0,
		answeredPrompts = Entry
	}
end

local function projectAskUserSegments(p7, p8, ToolCallId, p9, p10)
	-- upvalues: makeSegmentKey (copy), StudioAskUserTool (copy)
	local ToolCall = p7.toolCalls[ToolCallId]
	
	if ToolCall == nil then
		return {}
	end
	local AnsweredPrompts = p9[ToolCallId]
	
	if AnsweredPrompts ~= nil and #AnsweredPrompts > 0 then
		return {
			{
				kind = "client_tool",
				isActive = false,
				answerStackPrompt = nil,
				planProposal = nil,
				devProductProposal = nil,
				key = makeSegmentKey(p8, "client-tool", ToolCallId, 1),
				toolCallId = ToolCallId,
				callOrder = AnsweredPrompts[1].callOrder or 0,
				answeredPrompts = AnsweredPrompts
			}
		}
	end
	local ExtractQuestionsFromToolCallResult = StudioAskUserTool.extractQuestionsFromToolCall(ToolCall)
	local AskUserByToolCallIdEntry = p10.askUserByToolCallId[ToolCallId]
	
	if ExtractQuestionsFromToolCallResult == nil or AskUserByToolCallIdEntry == nil then
		return {}
	end
	local List = {}
	local Selection = nil
	
	for i, Question in ExtractQuestionsFromToolCallResult do
		Selection = AskUserByToolCallIdEntry.selections[i]
		
		if i == AskUserByToolCallIdEntry.currentIndex and not p10.submittedToolCallIds[ToolCallId] then
			table.insert(List, {
				kind = "client_tool",
				isActive = true,
				planProposal = nil,
				devProductProposal = nil,
				key = makeSegmentKey(p8, "client-tool", ToolCallId, i),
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
			devProductProposal = nil,
			key = makeSegmentKey(p8, "client-tool", ToolCallId, i),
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
	if not p10.submittedToolCallIds[ToolCallId] or AskUserByToolCallIdEntry.isSubmitting or #List <= 0 then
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
			devProductProposal = nil,
			key = makeSegmentKey(p8, "client-tool", ToolCallId, 1),
			toolCallId = ToolCallId,
			callOrder = AnsweredPrompts1[1].callOrder or 0,
			answeredPrompts = AnsweredPrompts1
		}
	}
end

local function projectPlanSegments(p11, p12, ToolCallId, p13, p14)
	-- upvalues: makeSegmentKey (copy), StudioProposePlanTool (copy)
	local ToolCall = p11.toolCalls[ToolCallId]
	
	if ToolCall == nil then
		return {}
	end
	local PlanProposal = p13[ToolCallId]
	
	if PlanProposal == nil then
		local PlanByToolCallIdEntry = p14.planByToolCallId[ToolCallId]
		local ExtractPlanFromToolCallResult = StudioProposePlanTool.extractPlanFromToolCall(ToolCall)
		
		return if ExtractPlanFromToolCallResult == nil or PlanByToolCallIdEntry == nil then {} else {
			{
				kind = "client_tool",
				answerStackPrompt = nil,
				devProductProposal = nil,
				key = makeSegmentKey(p12, "client-tool", ToolCallId, 1),
				toolCallId = ToolCallId,
				callOrder = PlanByToolCallIdEntry.callOrder,
				isActive = PlanByToolCallIdEntry.isAccepted ~= true and (PlanByToolCallIdEntry.feedbackText == nil and not p14.submittedToolCallIds[ToolCallId]),
				planProposal = {
					title = ExtractPlanFromToolCallResult.title,
					isDefaultTitle = ExtractPlanFromToolCallResult.isDefaultTitle,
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
				devProductProposal = nil,
				key = makeSegmentKey(p12, "client-tool", ToolCallId, 1),
				toolCallId = ToolCallId,
				callOrder = PlanProposal.callOrder or 0,
				planProposal = PlanProposal
			}
		}
	end
end

local function projectDevProductSegments(p11, p12, ToolCallId, p13)
	-- upvalues: makeSegmentKey (copy)
	if p11.toolCalls[ToolCallId] == nil then
		return {}
	else
		local DevProductByToolCallId = p13.devProductByToolCallId
		local DevProductByToolCallIdEntry = if DevProductByToolCallId == nil then nil else DevProductByToolCallId[ToolCallId]
		
		return if DevProductByToolCallIdEntry == nil then {} else {
			{
				kind = "client_tool",
				answerStackPrompt = nil,
				planProposal = nil,
				key = makeSegmentKey(p12, "client-tool", ToolCallId, 1),
				toolCallId = ToolCallId,
				callOrder = DevProductByToolCallIdEntry.callOrder,
				isActive = DevProductByToolCallIdEntry.isApproved ~= true and (DevProductByToolCallIdEntry.isRejected ~= true and not p13.submittedToolCallIds[ToolCallId]),
				devProductProposal = DevProductByToolCallIdEntry
			}
		}
	end
end

local function projectLocalToolSegments(p11, p12, ToolCallId, p13, p14, p15, IsIncludeDevProductTools)
	-- upvalues: projectAskUserSegments (copy), projectPlanSegments (copy), projectDevProductSegments (copy)
	local ProjectAskUserSegmentsResult = projectAskUserSegments(p11, p12, ToolCallId, p13, p15)
	
	if #ProjectAskUserSegmentsResult > 0 then
		return ProjectAskUserSegmentsResult
	else
		local ProjectPlanSegmentsResult = projectPlanSegments(p11, p12, ToolCallId, p14, p15)
		
		return if #ProjectPlanSegmentsResult > 0 then ProjectPlanSegmentsResult elseif IsIncludeDevProductTools then projectDevProductSegments(p11, p12, ToolCallId, p15) else {}
	end
end

local function getActiveAskUserActivityLabel(p11, ToolCallId, p12)
	-- upvalues: ChatStringKeys (copy), StudioAskUserTool (copy), GetAskUserActivityLabelFunction (copy)
	local AskUserByToolCallIdEntry = p12.askUserByToolCallId[ToolCallId]
	local ToolCall = p11.toolCalls[ToolCallId]
	
	if AskUserByToolCallIdEntry == nil or ToolCall == nil then
		return nil
	elseif p12.submittedToolCallIds[ToolCallId] then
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

local function getDevProductStep(ToolCall, p11, IsActiveCall, IsSubmittedToolCallId, Callback)
	-- upvalues: LocalToolStepsModule (copy)
	local CallbackResult = if Callback == nil then nil else Callback(ToolCall)
	
	return if Callback == nil or CallbackResult ~= nil or p11 ~= nil or ToolCall.status ~= "completed" then LocalToolStepsModule.fromDevProduct(CallbackResult, p11, IsActiveCall, IsSubmittedToolCallId) else { isWaiting = false, isFailed = true }
end

local function projectWorkSegments(p11, TurnKey, p12, NoIsDone, p13)
	-- upvalues: getAnsweredPromptsByToolCallId (copy), getCompletedPlansByToolCallId (copy), makeSegmentKey (copy), makeActiveActivitySummary (copy), getRunningThoughtHeading (copy), getThinkingStartEmittedTime (copy), StepSentencesModule (copy), makeCompletedActivitySummary (copy), getItemsNamingTheHeader (copy), contentBlocksToText (copy), makeTurnActivityItem (copy), projectLocalToolSegments (copy), LocalToolStepsModule (copy), getDevProductStep (copy), getActiveAskUserActivityLabel (copy)
	local IsInlineLocalToolSteps = p13.inlineLocalToolSteps == true
	local IsIncludeServerEmittedTime = p13.includeServerEmittedTime == true
	local IsIncludeDevProductTools = p13.includeDevProductTools == true
	local GetDevProductFields = p13.getDevProductFields
	local List = {}
	local List1 = {}
	local v4 = nil
	local Flag = false
	local v5 = nil
	local T = if IsInlineLocalToolSteps then {} else nil
	local T1 = if IsInlineLocalToolSteps then {} else nil
	local Flag1 = nil
	local AnsweredPromptsByToolCallId = getAnsweredPromptsByToolCallId(p11)
	local CompletedPlansByToolCallId = getCompletedPlansByToolCallId(p11)
	local v6 = nil
	
	local function flushActivity(p14, PendingAgentMessageSequenceIndex)
		-- upvalues: makeSegmentKey (upval), TurnKey (copy), v6 (ref), List (copy), IsInlineLocalToolSteps (copy), T (ref), NoIsDone (copy), makeActiveActivitySummary (upval), List1 (ref), v4 (ref), Flag (ref), getRunningThoughtHeading (upval), v5 (ref), Flag1 (ref), IsIncludeServerEmittedTime (copy), getThinkingStartEmittedTime (upval), p11 (copy), p13 (copy), StepSentencesModule (upval), makeCompletedActivitySummary (upval), T1 (ref), getItemsNamingTheHeader (upval)
		local SegmentKey = makeSegmentKey(TurnKey, if v6 == nil and p14 then "activity-trailing" else "activity", v6 or (PendingAgentMessageSequenceIndex or #List + 1))
		local T2 = if IsInlineLocalToolSteps and T ~= nil and next(T) ~= nil then T else nil
		local CompletedActivitySummary = nil
		
		if NoIsDone and p14 then
			CompletedActivitySummary = makeActiveActivitySummary(List1, true, SegmentKey, v4, Flag, getRunningThoughtHeading(List1, T2), v5, T2, Flag1, IsInlineLocalToolSteps)
			
			if IsIncludeServerEmittedTime then
				local List2 = List1
				local Flag2 = Flag1
				local ThinkingStartEmittedTime = getThinkingStartEmittedTime(p11, p13.startSequenceId)
				
				if CompletedActivitySummary ~= nil and T2 == nil and Flag2 ~= true and not StepSentencesModule.hasSteps(List2) then
					CompletedActivitySummary.startEmittedTime = ThinkingStartEmittedTime
				end
			end
		else
			CompletedActivitySummary = makeCompletedActivitySummary(List1, SegmentKey, NoIsDone, T2, IsInlineLocalToolSteps)
		end
		if CompletedActivitySummary ~= nil then
			table.insert(List, CompletedActivitySummary)
		end
		if IsInlineLocalToolSteps and T1 ~= nil then
			for _, value in T1 do
				table.insert(List, value)
			end
			T1 = {}
			T = {}
		end
		if IsInlineLocalToolSteps and CompletedActivitySummary ~= nil and #getItemsNamingTheHeader(List1, T2) > 0 then
			Flag1 = nil
		end
		List1 = {}
		v6 = nil
		v4 = nil
		Flag = false
		v5 = nil
	end
	
	local ContentBlocksToTextResult = contentBlocksToText(p11.pendingAgentMessageContent)
	local Flag2 = false
	
	local function emitPendingAgentMessage()
		-- upvalues: Flag2 (ref), ContentBlocksToTextResult (copy), flushActivity (copy), p11 (copy), makeSegmentKey (upval), TurnKey (copy), List (copy)
		Flag2 = true
		
		if ContentBlocksToTextResult == "" then return end
		flushActivity(false, p11.pendingAgentMessageSequenceIndex)
		local PendingAgentMessage = if p11.pendingAgentMessageSequenceIndex == nil then makeSegmentKey(TurnKey, "pending-agent-message") else makeSegmentKey(TurnKey, "agent-message", p11.pendingAgentMessageSequenceIndex)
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
	
	local List2 = {}
	
	for activitySlot in p11.activitySlots do
		table.insert(List2, activitySlot)
	end
	table.sort(List2)
	
	for _, value in List2 do
		local PendingAgentMessageSequenceIndex = p11.pendingAgentMessageSequenceIndex
		
		if not Flag2 and PendingAgentMessageSequenceIndex ~= nil and PendingAgentMessageSequenceIndex < value then
			emitPendingAgentMessage()
		end
		local ActivitySlot = p11.activitySlots[value]
		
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
			local EmittedTime = nil
			if IsIncludeServerEmittedTime then
				local ValueDelta = if value == nil then nil else value - 1
				local EventMetaBySequenceId = p11.eventMetaBySequenceId
				local EventMetaBySequenceIdEntry = if EventMetaBySequenceId == nil or ValueDelta == nil then nil else EventMetaBySequenceId[ValueDelta]
				EmittedTime = if EventMetaBySequenceIdEntry == nil then nil else EventMetaBySequenceIdEntry.emittedTime
			else
				EmittedTime = nil
			end
			local TurnActivityItem = makeTurnActivityItem(p11, ActivitySlot, EmittedTime)
			
			if TurnActivityItem ~= nil then
				table.insert(List1, TurnActivityItem)
				v6 = v6 or value
			end
		elseif ActivitySlot.kind == "tool_call" then
			local ProjectLocalToolSegmentsResult = projectLocalToolSegments(p11, TurnKey, ActivitySlot.toolCallId, AnsweredPromptsByToolCallId, CompletedPlansByToolCallId, p12, IsIncludeDevProductTools)
			local ToolCall = if IsInlineLocalToolSteps then p11.toolCalls[ActivitySlot.toolCallId] else nil
			local HasDevProductToolName: boolean = IsInlineLocalToolSteps and (IsIncludeDevProductTools and LocalToolStepsModule.getDevProductToolName(ToolCall) ~= nil)
			local HasDevProductToolName1: boolean = IsInlineLocalToolSteps and (#ProjectLocalToolSegmentsResult == 0 and (HasDevProductToolName or LocalToolStepsModule.getPromptToolName(ToolCall) ~= nil))
			local TurnActivityItem = if IsInlineLocalToolSteps and (HasDevProductToolName1 or #ProjectLocalToolSegmentsResult > 0) then makeTurnActivityItem(p11, ActivitySlot) else nil
			
			if TurnActivityItem == nil then
				if #ProjectLocalToolSegmentsResult > 0 then
					flushActivity(false, value)
					
					for _, value3 in ProjectLocalToolSegmentsResult do
						table.insert(List, value3)
						
						if value3.isActive then
							Flag = true
						end
					end
					if NoIsDone then
						v5 = makeTurnActivityItem(p11, ActivitySlot)
						v4 = getActiveAskUserActivityLabel(p11, ActivitySlot.toolCallId, p12)
					end
				else
					local EmittedTime = nil
					if IsIncludeServerEmittedTime then
						local ValueDelta = if value == nil then nil else value - 1
						local EventMetaBySequenceId = p11.eventMetaBySequenceId
						local EventMetaBySequenceIdEntry = if EventMetaBySequenceId == nil or ValueDelta == nil then nil else EventMetaBySequenceId[ValueDelta]
						EmittedTime = if EventMetaBySequenceIdEntry == nil then nil else EventMetaBySequenceIdEntry.emittedTime
					else
						EmittedTime = nil
					end
					local TurnActivityItem1 = makeTurnActivityItem(p11, ActivitySlot, EmittedTime)
					
					if TurnActivityItem1 ~= nil then
						table.insert(List1, TurnActivityItem1)
						v6 = v6 or value
					end
				end
			else
				local DevProductToolName = if HasDevProductToolName then LocalToolStepsModule.getDevProductToolName(ToolCall) else LocalToolStepsModule.getPromptToolName(ToolCall)
				
				if DevProductToolName ~= nil and TurnActivityItem.kind == "tool_call" then
					TurnActivityItem.title = DevProductToolName
				end
				table.insert(List1, TurnActivityItem)
				v6 = v6 or value
				local DevProductStep = if HasDevProductToolName then getDevProductStep(ToolCall, ProjectLocalToolSegmentsResult[1], NoIsDone and StepSentencesModule.isActiveCall(TurnActivityItem), p12.submittedToolCallIds[ActivitySlot.toolCallId] == true, GetDevProductFields) elseif #ProjectLocalToolSegmentsResult > 0 then LocalToolStepsModule.fromSegments(ProjectLocalToolSegmentsResult) else {
					isWaiting = StepSentencesModule.isActiveCall(TurnActivityItem)
				}
				T[ActivitySlot.toolCallId] = DevProductStep
				
				if DevProductStep.isFailed == true and TurnActivityItem.kind == "tool_call" then
					TurnActivityItem.status = "failed"
				end
				local t = {}
				
				for _, value1 in ProjectLocalToolSegmentsResult do
					if value1.isActive then
						Flag = true
					end
					if LocalToolStepsModule.keepsCard(value1) then
						table.insert(if DevProductStep.isWaiting then T1 else t, value1)
					end
				end
				if NoIsDone then
					v4 = getActiveAskUserActivityLabel(p11, ActivitySlot.toolCallId, p12)
					Flag1 = true
				end
				if #t > 0 then
					flushActivity(false, value)
					
					for _, value2 in t do
						table.insert(List, value2)
					end
				end
			end
		end
	end
	if not Flag2 then
		emitPendingAgentMessage()
	end
	flushActivity(true, nil)
	
	return List
end

local function makeTurnWorkSegment(TurnKey, Segments, EventMetaBySequenceId, StartSequenceId, EndSequenceId, p15)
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
			Largest = if p15 == nil then UnixTimestampMillisRatio else math.max(0, UnixTimestampMillisRatio - p15)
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

local function addTerminalAssistantMessageSegments(List, p15, TurnKey)
	-- upvalues: getAssistantMessageTexts (copy), makeSegmentKey (copy)
	for i, Text in getAssistantMessageTexts(p15) do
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

local function projectTurnSegments(p16, p17, OptimisticLocalTools)
	-- upvalues: projectWorkSegments (copy), GetLocalToolWaitSecondsFunction (copy), makeTurnWorkSegment (copy), addTerminalAssistantMessageSegments (copy), makeSegmentKey (copy), ChatStringKeys (copy), ASSISTANTSTOPPEDTEXT (copy), PublishToolUtils (copy)
	local TurnKey = nil
	if p17.turnKey == nil then
		local SessionId = p17.sessionId or (if p16 == nil then "pending-session" else p16.sessionId)
		local SequenceId = if p17.turnFeedbackIds == nil or typeof(p17.turnFeedbackIds) == "function" then nil else p17.turnFeedbackIds.sequenceId
		TurnKey = if SequenceId == nil then SessionId else `{SessionId}:{SequenceId}`
	else
		TurnKey = p17.turnKey
	end
	local List = {}
	local TurnWorkSegment = makeTurnWorkSegment(TurnKey, projectWorkSegments(p16, TurnKey, OptimisticLocalTools, not p16.isDone, p17), p16.eventMetaBySequenceId, p17.startSequenceId, p17.endSequenceId, (GetLocalToolWaitSecondsFunction(p16)))
	
	if TurnWorkSegment ~= nil then
		table.insert(List, TurnWorkSegment)
	end
	addTerminalAssistantMessageSegments(List, p16, TurnKey)
	
	if p17.extractExtraSegments ~= nil then
		for _, value in p17.extractExtraSegments(p16, TurnKey) do
			table.insert(List, value)
		end
	end
	if p16.status == "failed" or p16.stopReason == "error" then
		local Failure = makeSegmentKey(TurnKey, "failure")
		local CHATASSISTANTRESPONSEFAILED = ChatStringKeys.CHAT_ASSISTANT_RESPONSE_FAILED
		local ErrorCode = p16.errorCode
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
	elseif p16.status == "cancelled" or p16.stopReason == "cancelled" then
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
	if p16.isDone and PublishToolUtils.includesPublishPlaceTool(p16) and p17.showPlaytestCta == true then
		table.insert(List, {
			kind = "playtest_cta",
			key = makeSegmentKey(TurnKey, "playtest-cta")
		})
	end
	return List
end

return {
	getFinalAssistantMessageText = function(p18)
		-- upvalues: getAssistantMessageTexts (copy)
		local AssistantMessageTexts = getAssistantMessageTexts(p18)
		
		return AssistantMessageTexts[#AssistantMessageTexts]
	end,
	projectActiveTurnSegments = function(p18, p19)
		-- upvalues: projectTurnSegments (copy), config (copy)
		return (projectTurnSegments(p18, p19 or {}, if p19 and p19.optimisticLocalTools then p19.optimisticLocalTools else config))
	end,
	projectLoadingTurnSegments = function(p18)
		-- upvalues: makeActiveActivitySummary (copy), makeSegmentKey (copy), countActionsInSegments (copy), ChatStringKeys (copy)
		local P101 = p18 or {}
		local TurnKey = nil
		
		if P101.turnKey == nil then
			local SessionId = P101.sessionId or "pending-session"
			local SequenceId = if P101.turnFeedbackIds == nil or typeof(P101.turnFeedbackIds) == "function" then nil else P101.turnFeedbackIds.sequenceId
			TurnKey = if SequenceId == nil then SessionId else `{SessionId}:{SequenceId}`
		else
			TurnKey = P101.turnKey
		end
		local ActiveActivitySummary = makeActiveActivitySummary({}, true, makeSegmentKey(TurnKey, "activity-trailing"), nil, nil, nil, nil, nil, nil, P101.inlineLocalToolSteps == true)
		local Segments = {}
		
		if ActiveActivitySummary ~= nil then
			table.insert(Segments, ActiveActivitySummary)
		end
		local v7 = nil
		if #Segments == 0 then
			v7 = nil
		else
			local CountActionsInSegmentsResult = countActionsInSegments(Segments)
			local CHATTURNACTIVITY = nil
			local WorkedDurationSeconds = nil
			
			if WorkedDurationSeconds == nil and CountActionsInSegmentsResult == 0 then
				CHATTURNACTIVITY = ChatStringKeys.CHAT_TURN_ACTIVITY
			end
			v7 = {
				kind = "turn_work",
				key = makeSegmentKey(TurnKey, "work"),
				label = CHATTURNACTIVITY,
				segments = Segments,
				actionCount = CountActionsInSegmentsResult,
				workedDurationSeconds = WorkedDurationSeconds
			}
		end
		return if v7 == nil then {} else { v7 }
	end,
	projectSetupErrorSegments = function(Text, p18)
		-- upvalues: makeSegmentKey (copy)
		local TurnKey = nil
		if p18 == nil then
			TurnKey = "setup-error"
		elseif p18.turnKey == nil then
			local SessionId = p18.sessionId or "pending-session"
			local SequenceId = if p18.turnFeedbackIds == nil or typeof(p18.turnFeedbackIds) == "function" then nil else p18.turnFeedbackIds.sequenceId
			TurnKey = if SequenceId == nil then SessionId else `{SessionId}:{SequenceId}`
		else
			TurnKey = p18.turnKey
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