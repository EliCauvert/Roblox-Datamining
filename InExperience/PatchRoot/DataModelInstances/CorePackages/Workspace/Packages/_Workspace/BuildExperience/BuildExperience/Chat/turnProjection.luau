-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 27.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local CreatorAgentChatModule = require(BuildExperience.Parent.DataHydration.CreatorAgentChat)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local _ = require(script.Parent.chatTypes)
local TurnDisplayModule = require(script.Parent.turnDisplay)
local FFlagBuildExperienceManageDevProductModule = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildAgentAdCampaignCardModule = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildExperienceToolDisplaySummaryModule = require(BuildExperience.Flags.FFlagBuildExperienceToolDisplaySummary)
local GetToolDisplaySummaryFunction = require(script.Parent.toolDisplaySummary).getToolDisplaySummary
local FFlagBuildExperienceStepListModule = require(BuildExperience.Flags.FFlagBuildExperienceStepList)
local StepSentencesModule = if FFlagBuildExperienceStepListModule then require(script.Parent.stepSentences) else nil
local LocalToolStepsModule = if FFlagBuildExperienceStepListModule then require(script.Parent.localToolSteps) else nil
local DevProductCallModule = if FFlagBuildExperienceStepListModule then require(script.Parent.devProductCall) else nil
local FFlagBuildExperienceThoughtStatus = CreatorAgentChatModule.FFlagBuildExperienceThoughtStatus
local GetThoughtHeadingFunction = require(script.Parent.thoughtHeading).getThoughtHeading
local SplitThoughtFunction = require(script.Parent.thoughtHeading).splitThought
local PublishToolUtils = CreatorAgentChatModule.PublishToolUtils
local AdCampaignEligibilityToolModule = if FFlagBuildAgentAdCampaignCardModule then require(BuildExperience.Chat.adCampaignEligibilityTool) else nil
local StudioAskUserTool = CreatorAgentChatModule.StudioAskUserTool
local StudioProposePlanTool = CreatorAgentChatModule.StudioProposePlanTool
local AssistantStoppedText = TurnDisplayModule.ASSISTANT_STOPPED_TEXT
local CountToolCallsFunction = TurnDisplayModule.countToolCalls
local GetAskUserActivityLabelFunction = TurnDisplayModule.getAskUserActivityLabel
local GetLocalToolWaitSecondsFunction = TurnDisplayModule.getLocalToolWaitSeconds
local GetSummaryToolActivityFunction = TurnDisplayModule.getSummaryToolActivity
local Config = {
	submittedToolCallIds = {},
	askUserByToolCallId = {},
	planByToolCallId = {},
	devProductByToolCallId = {}
}

local function contentBlocksToText(AssistantMessage): string
	local List = {}
	
	for _, Value in AssistantMessage do
		if Value.type == "text" and typeof(Value.text) == "string" then
			table.insert(List, Value.text)
		end
	end
	return table.concat(List)
end

local function getAssistantMessageTexts(p1)
	-- upvalues: contentBlocksToText (copy)
	local List = {}
	
	for _, Value in p1.assistantMessageOrder do
		local AssistantMessage = p1.assistantMessages[Value]
		
		if AssistantMessage ~= nil then
			local ContentBlocksToTextResult = contentBlocksToText(AssistantMessage)
			
			if ContentBlocksToTextResult ~= "" then
				table.insert(List, ContentBlocksToTextResult)
			end
		end
	end
	return List
end

local function makeTurnKey(p2, p3) --[[ Line: 100 | Recovered 1 call inlined by the compiler ]]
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
	
	for _, Value in { ... } do
		table.insert(List, (tostring(Value)))
	end
	return table.concat(List, ":")
end

local function getSortedActivitySlotIndexes(p2)
	local List = {}
	
	for ActivitySlot in p2.activitySlots do
		table.insert(List, ActivitySlot)
	end
	table.sort(List)
	
	return List
end

local function makeTurnActivityItem(p3, ActivitySlot)
	-- upvalues: FFlagBuildExperienceThoughtStatus (copy), FFlagBuildExperienceToolDisplaySummaryModule (copy), GetToolDisplaySummaryFunction (copy)
	if FFlagBuildExperienceThoughtStatus and ActivitySlot.kind == "thought" then
		return { kind = "thought", text = ActivitySlot.text }
	elseif ActivitySlot.kind == "tool_call" then
		local ToolCall = p3.toolCalls[ActivitySlot.toolCallId]
		
		return {
			kind = "tool_call",
			toolCallId = ActivitySlot.toolCallId,
			title = if ToolCall then ToolCall.title else nil,
			status = if ToolCall then ToolCall.status else nil,
			displaySummary = if FFlagBuildExperienceToolDisplaySummaryModule and ToolCall then GetToolDisplaySummaryFunction(ToolCall.title, ToolCall.rawInput) else nil
		}
	else
		return nil
	end
end

local function makeAgentMessageSegment(Key, Text, IsError, ErrorCode)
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
	for _, ActivityItem in ActivityItems do
		if ActivityItem.kind == "thought" and SplitThoughtFunction(ActivityItem.text).title ~= nil then
			return true
		end
	end
	return false
end

local function makeCompletedActivitySummary(ActivityItems, Key, p3, LocalToolSteps)
	-- upvalues: FFlagBuildExperienceThoughtStatus (copy), CountToolCallsFunction (copy), FFlagBuildExperienceStepListModule (copy), hasHeadedThought (copy), GetSummaryToolActivityFunction (copy)
	return if #ActivityItems == 0 then nil elseif FFlagBuildExperienceThoughtStatus and CountToolCallsFunction(ActivityItems) == 0 and (not FFlagBuildExperienceStepListModule or not hasHeadedThought(ActivityItems)) then nil else {
		kind = "activity_summary",
		summaryKind = "completed",
		key = Key,
		summaryToolActivity = GetSummaryToolActivityFunction(ActivityItems, "completed"),
		activityItems = ActivityItems,
		actionCount = CountToolCallsFunction(ActivityItems),
		isLoading = FFlagBuildExperienceStepListModule and p3,
		localToolSteps = LocalToolSteps
	}
end

local function getLatestThoughtHeading(p3)
	-- upvalues: GetThoughtHeadingFunction (copy)
	local TurnActivityItem = nil
	for i = #p3, 1, -1 do
		TurnActivityItem = p3[i]
		
		if TurnActivityItem.kind == "thought" then
			return GetThoughtHeadingFunction(TurnActivityItem.text)
		end
	end
	return nil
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
	if LocalToolSteps == nil then
		return ActivityItems
	end
	local List = {}
	
	for _, ActivityItem in ActivityItems do
		local LocalToolStep = if ActivityItem.kind == "tool_call" then LocalToolSteps[ActivityItem.toolCallId] else nil
		
		if LocalToolStep == nil or LocalToolStep.isWaiting then
			table.insert(List, ActivityItem)
		end
	end
	return List
end

local function makeActiveActivitySummary(ActivityItems, IsLoading, Key, ChatAssistantLoading, Enabled, p5, LocalToolSteps, Enabled1)
	-- upvalues: FFlagBuildExperienceStepListModule (copy), getItemsNamingTheHeader (copy), GetSummaryToolActivityFunction (copy), FFlagBuildExperienceToolDisplaySummaryModule (copy), FFlagBuildExperienceThoughtStatus (copy), LocalizationStringsModule (copy)
	if #ActivityItems == 0 and not IsLoading then
		return nil
	end
	local Enabled2: boolean = FFlagBuildExperienceStepListModule and #getItemsNamingTheHeader(ActivityItems, LocalToolSteps) > 0
	
	if Enabled2 and Enabled ~= true then
		ChatAssistantLoading = nil
	end
	local Active = if ChatAssistantLoading == nil then GetSummaryToolActivityFunction(if FFlagBuildExperienceStepListModule then getItemsNamingTheHeader(ActivityItems, LocalToolSteps) else ActivityItems, "active") else nil
	local ChatAssistantLoading1 = ChatAssistantLoading
	local HasDisplaySummary: boolean = FFlagBuildExperienceToolDisplaySummaryModule and (Active ~= nil and (Active.kind == "tool_call" and Active.displaySummary ~= nil))
	
	if FFlagBuildExperienceThoughtStatus and ChatAssistantLoading1 == nil and p5 ~= nil and not HasDisplaySummary then
		ChatAssistantLoading1 = p5
		Active = nil
	end
	if ChatAssistantLoading1 == nil and Active == nil then
		ChatAssistantLoading1 = LocalizationStringsModule.CHAT_ASSISTANT_LOADING
	end
	return {
		kind = "activity_summary",
		summaryKind = "active",
		key = Key,
		label = ChatAssistantLoading1,
		summaryToolActivity = Active,
		activityItems = ActivityItems,
		isLoading = IsLoading,
		isWaitingForLocalTool = Enabled,
		localToolSteps = LocalToolSteps,
		hasLabelOverride = if FFlagBuildExperienceStepListModule then ChatAssistantLoading ~= nil or Enabled1 == true and not Enabled2 else nil,
		ignoresEarlierSteps = if FFlagBuildExperienceStepListModule then Enabled1 else nil
	}
end

local function countActionsInSegments(Segments): number
	-- upvalues: CountToolCallsFunction (copy)
	local Total = 0
	
	for _, Segment in Segments do
		if Segment.kind == "activity_summary" then
			Total += Segment.actionCount or CountToolCallsFunction(Segment.activityItems)
		end
	end
	return Total
end

local function getAnsweredPromptsByToolCallId(p5)
	-- upvalues: StudioAskUserTool (copy)
	local T = {}
	
	for _, Value in StudioAskUserTool.getAnsweredPromptsFromTurnState(p5) do
		if Value.toolCallId ~= nil then
			local ToolCallId = Value.toolCallId
			
			if T[ToolCallId] == nil then
				T[ToolCallId] = {}
			end
			table.insert(T[ToolCallId], Value)
		end
	end
	return T
end

local function getCompletedPlansByToolCallId(p6)
	-- upvalues: StudioProposePlanTool (copy)
	local T = {}
	
	for _, Value in StudioProposePlanTool.getCompletedPlansFromTurnState(p6) do
		if Value.toolCallId ~= nil then
			T[Value.toolCallId] = Value
		end
	end
	return T
end

local function makeClientToolSegment(p7, ToolCallId, CallOrder, p8, IsActive, AnswerStackPrompt, PlanProposal, DevProductProposal)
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

local function makeAnswersSegment(p7, ToolCallId, Entry)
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
	local ClientToolInfos = {}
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
		return ClientToolInfos
	end
	local Selection = nil
	for i, Question in ExtractQuestionsFromToolCallResult do
		Selection = AskUserByToolCallIdEntry.selections[i]
		
		if i == AskUserByToolCallIdEntry.currentIndex and not p10.submittedToolCallIds[ToolCallId] then
			table.insert(ClientToolInfos, {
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
		table.insert(ClientToolInfos, {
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
	if not p10.submittedToolCallIds[ToolCallId] or AskUserByToolCallIdEntry.isSubmitting or #ClientToolInfos <= 0 then
		return ClientToolInfos
	end
	local AnsweredPrompts1 = {}
	
	for _, ClientToolInfo in ClientToolInfos do
		table.insert(AnsweredPrompts1, ClientToolInfo.answerStackPrompt)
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
		local DevProductByToolCallIdEntry = p13.devProductByToolCallId[ToolCallId]
		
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

local function projectLocalToolSegments(p11, p12, ToolCallId, p13, p14, p15)
	-- upvalues: projectAskUserSegments (copy), projectPlanSegments (copy), FFlagBuildExperienceManageDevProductModule (copy), projectDevProductSegments (copy)
	local ProjectAskUserSegmentsResult = projectAskUserSegments(p11, p12, ToolCallId, p13, p15)
	
	if #ProjectAskUserSegmentsResult > 0 then
		return ProjectAskUserSegmentsResult
	else
		local ProjectPlanSegmentsResult = projectPlanSegments(p11, p12, ToolCallId, p14, p15)
		
		return if #ProjectPlanSegmentsResult > 0 then ProjectPlanSegmentsResult elseif FFlagBuildExperienceManageDevProductModule then projectDevProductSegments(p11, p12, ToolCallId, p15) else {}
	end
end

local function getActiveAskUserActivityLabel(p11, ToolCallId, p12)
	-- upvalues: LocalizationStringsModule (copy), StudioAskUserTool (copy), GetAskUserActivityLabelFunction (copy)
	local AskUserByToolCallIdEntry = p12.askUserByToolCallId[ToolCallId]
	local ToolCall = p11.toolCalls[ToolCallId]
	
	if AskUserByToolCallIdEntry == nil or ToolCall == nil then
		return nil
	elseif p12.submittedToolCallIds[ToolCallId] then
		return LocalizationStringsModule.CHAT_ASSISTANT_LOADING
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

local function isDevProductCall(ToolCall): boolean --[[ Line: 575 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagBuildExperienceStepListModule (copy), FFlagBuildExperienceManageDevProductModule (copy), LocalToolStepsModule (copy)
	return FFlagBuildExperienceStepListModule and (FFlagBuildExperienceManageDevProductModule and LocalToolStepsModule.getDevProductToolName(ToolCall) ~= nil)
end

local function getDevProductStep(ToolCall, p11, IsActiveCall, IsSubmittedToolCallId)
	-- upvalues: DevProductCallModule (copy), LocalToolStepsModule (copy)
	local Fields = DevProductCallModule.getFields(ToolCall)
	
	if Fields == nil and p11 == nil and ToolCall.status == "completed" then
		return { isWaiting = false, isFailed = true }
	else
		return LocalToolStepsModule.fromDevProduct(Fields, p11, IsActiveCall, IsSubmittedToolCallId)
	end
end

local function projectWorkSegments(p11, p12, p13, NoIsDone)
	-- upvalues: FFlagBuildExperienceStepListModule (copy), getAnsweredPromptsByToolCallId (copy), getCompletedPlansByToolCallId (copy), makeSegmentKey (copy), makeActiveActivitySummary (copy), getRunningThoughtHeading (copy), FFlagBuildExperienceThoughtStatus (copy), getLatestThoughtHeading (copy), makeCompletedActivitySummary (copy), getItemsNamingTheHeader (copy), contentBlocksToText (copy), makeTurnActivityItem (copy), projectLocalToolSegments (copy), FFlagBuildExperienceManageDevProductModule (copy), LocalToolStepsModule (copy), getDevProductStep (copy), StepSentencesModule (copy), getActiveAskUserActivityLabel (copy), isDevProductCall (copy)
	local List = {}
	local List1 = {}
	local v1 = nil
	local Flag = false
	local T = if FFlagBuildExperienceStepListModule then {} else nil
	local T1 = if FFlagBuildExperienceStepListModule then {} else nil
	local Flag1 = nil
	local AnsweredPromptsByToolCallId = getAnsweredPromptsByToolCallId(p11)
	local CompletedPlansByToolCallId = getCompletedPlansByToolCallId(p11)
	local v2 = nil
	
	local function flushActivity(Enabled, PendingAgentMessageSequenceIndex)
		-- upvalues: FFlagBuildExperienceStepListModule (upval), v2 (ref), makeSegmentKey (upval), p12 (copy), List (copy), T (ref), NoIsDone (copy), makeActiveActivitySummary (upval), List1 (ref), v1 (ref), Flag (ref), getRunningThoughtHeading (upval), FFlagBuildExperienceThoughtStatus (upval), getLatestThoughtHeading (upval), Flag1 (ref), makeCompletedActivitySummary (upval), T1 (ref), getItemsNamingTheHeader (upval)
		local v3 = if FFlagBuildExperienceStepListModule then v2 else nil
		local SegmentKey = makeSegmentKey(p12, if v3 == nil and Enabled then "activity-trailing" else "activity", v3 or (PendingAgentMessageSequenceIndex or #List + 1))
		local T2 = if FFlagBuildExperienceStepListModule and T ~= nil and next(T) ~= nil then T else nil
		local ActiveActivitySummary = if NoIsDone and Enabled then makeActiveActivitySummary(List1, true, SegmentKey, v1, Flag, if FFlagBuildExperienceStepListModule then getRunningThoughtHeading(List1, T2) elseif FFlagBuildExperienceThoughtStatus then getLatestThoughtHeading(List1) else nil, T2, Flag1) else makeCompletedActivitySummary(List1, SegmentKey, FFlagBuildExperienceStepListModule and NoIsDone, T2)
		
		if ActiveActivitySummary ~= nil then
			table.insert(List, ActiveActivitySummary)
		end
		if FFlagBuildExperienceStepListModule and T1 ~= nil then
			for _, Value in T1 do
				table.insert(List, Value)
			end
			T1 = {}
			T = {}
		end
		if FFlagBuildExperienceStepListModule and ActiveActivitySummary ~= nil and #getItemsNamingTheHeader(List1, T2) > 0 then
			Flag1 = nil
		end
		List1 = {}
		v2 = nil
		v1 = nil
		Flag = false
	end
	
	local ContentBlocksToTextResult = contentBlocksToText(p11.pendingAgentMessageContent)
	local Flag2 = false
	
	local function emitPendingAgentMessage()
		-- upvalues: Flag2 (ref), ContentBlocksToTextResult (copy), flushActivity (copy), p11 (copy), makeSegmentKey (upval), p12 (copy), List (copy)
		Flag2 = true
		
		if ContentBlocksToTextResult == "" then return end
		flushActivity(false, p11.pendingAgentMessageSequenceIndex)
		local PendingAgentMessage = if p11.pendingAgentMessageSequenceIndex == nil then makeSegmentKey(p12, "pending-agent-message") else makeSegmentKey(p12, "agent-message", p11.pendingAgentMessageSequenceIndex)
		local AgentMessageInfo = if ContentBlocksToTextResult == "" then nil else {
			kind = "agent_message",
			isError = nil,
			errorCode = nil,
			key = PendingAgentMessage,
			text = ContentBlocksToTextResult
		}
		
		if AgentMessageInfo ~= nil then
			table.insert(List, AgentMessageInfo)
		end
	end
	
	local List2 = {}
	
	for ActivitySlot in p11.activitySlots do
		table.insert(List2, ActivitySlot)
	end
	table.sort(List2)
	
	for _, Value in List2 do
		local PendingAgentMessageSequenceIndex = p11.pendingAgentMessageSequenceIndex
		
		if FFlagBuildExperienceThoughtStatus and not Flag2 and PendingAgentMessageSequenceIndex ~= nil and PendingAgentMessageSequenceIndex < Value then
			emitPendingAgentMessage()
		end
		local ActivitySlot1 = p11.activitySlots[Value]
		
		if ActivitySlot1.kind == "agent_message" then
			flushActivity(false, Value)
			local AgentMessage = makeSegmentKey(p12, "agent-message", Value)
			local Text = ActivitySlot1.text
			local AgentMessageInfo = if Text == "" then nil else {
				kind = "agent_message",
				isError = nil,
				errorCode = nil,
				key = AgentMessage,
				text = Text
			}
			
			if AgentMessageInfo ~= nil then
				table.insert(List, AgentMessageInfo)
			end
		elseif FFlagBuildExperienceThoughtStatus and ActivitySlot1.kind == "thought" then
			local TurnActivityItem = makeTurnActivityItem(p11, ActivitySlot1)
			
			if TurnActivityItem ~= nil then
				table.insert(List1, TurnActivityItem)
				v2 = v2 or Value
			end
		elseif ActivitySlot1.kind == "tool_call" then
			local ProjectLocalToolSegmentsResult = projectLocalToolSegments(p11, p12, ActivitySlot1.toolCallId, AnsweredPromptsByToolCallId, CompletedPlansByToolCallId, p13)
			local ToolCall = if FFlagBuildExperienceStepListModule then p11.toolCalls[ActivitySlot1.toolCallId] else nil
			local IsDevProductCall: boolean = isDevProductCall(ToolCall)
			local IsDevProductCall1: boolean = FFlagBuildExperienceStepListModule and (#ProjectLocalToolSegmentsResult == 0 and (IsDevProductCall or LocalToolStepsModule.getPromptToolName(ToolCall) ~= nil))
			local TurnActivityItem = if FFlagBuildExperienceStepListModule and (IsDevProductCall1 or #ProjectLocalToolSegmentsResult > 0) then makeTurnActivityItem(p11, ActivitySlot1) else nil
			
			if TurnActivityItem == nil then
				if #ProjectLocalToolSegmentsResult > 0 then
					flushActivity(false, Value)
					
					for _, Value3 in ProjectLocalToolSegmentsResult do
						table.insert(List, Value3)
						
						if Value3.isActive then
							Flag = true
						end
					end
					if NoIsDone then
						local TurnActivityItem1 = makeTurnActivityItem(p11, ActivitySlot1)
						
						if TurnActivityItem1 ~= nil then
							table.insert(List1, TurnActivityItem1)
						end
						v1 = getActiveAskUserActivityLabel(p11, ActivitySlot1.toolCallId, p13)
						
						if FFlagBuildExperienceStepListModule then
							Flag1 = true
						end
					end
				else
					local TurnActivityItem2 = makeTurnActivityItem(p11, ActivitySlot1)
					
					if TurnActivityItem2 ~= nil then
						table.insert(List1, TurnActivityItem2)
						v2 = v2 or Value
					end
				end
			else
				local DevProductToolName = if IsDevProductCall then LocalToolStepsModule.getDevProductToolName(ToolCall) else LocalToolStepsModule.getPromptToolName(ToolCall)
				
				if DevProductToolName ~= nil and TurnActivityItem.kind == "tool_call" then
					TurnActivityItem.title = DevProductToolName
				end
				table.insert(List1, TurnActivityItem)
				v2 = v2 or Value
				local FromSegmentsResults = T
				local DevProductStep = if IsDevProductCall then getDevProductStep(ToolCall, ProjectLocalToolSegmentsResult[1], NoIsDone and StepSentencesModule.isActiveCall(TurnActivityItem), p13.submittedToolCallIds[ActivitySlot1.toolCallId] == true) elseif #ProjectLocalToolSegmentsResult > 0 then LocalToolStepsModule.fromSegments(ProjectLocalToolSegmentsResult) else {
					isWaiting = StepSentencesModule.isActiveCall(TurnActivityItem)
				}
				FromSegmentsResults[ActivitySlot1.toolCallId] = DevProductStep
				
				if DevProductStep.isFailed == true and TurnActivityItem.kind == "tool_call" then
					TurnActivityItem.status = "failed"
				end
				local T2 = {}
				
				for _, Value1 in ProjectLocalToolSegmentsResult do
					if Value1.isActive then
						Flag = true
					end
					if LocalToolStepsModule.keepsCard(Value1) then
						table.insert(if DevProductStep.isWaiting then T1 else T2, Value1)
					end
				end
				if NoIsDone then
					v1 = getActiveAskUserActivityLabel(p11, ActivitySlot1.toolCallId, p13)
					Flag1 = true
				end
				if #T2 > 0 then
					flushActivity(false, Value)
					
					for _, Value2 in T2 do
						table.insert(List, Value2)
					end
				end
			end
		end
	end
	if not FFlagBuildExperienceThoughtStatus or not Flag2 then
		emitPendingAgentMessage()
	end
	flushActivity(true, nil)
	
	return List
end

local function makeTurnWorkSegment(p14, Segments, EventMetaBySequenceId, StartSequenceId, EndSequenceId, p15)
	-- upvalues: countActionsInSegments (copy), LocalizationStringsModule (copy), makeSegmentKey (copy)
	if #Segments == 0 then
		return nil
	end
	local CountActionsInSegmentsResult = countActionsInSegments(Segments)
	local ChatTurnActivity = nil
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
		ChatTurnActivity = LocalizationStringsModule.CHAT_TURN_ACTIVITY
	end
	return {
		kind = "turn_work",
		key = makeSegmentKey(p14, "work"),
		label = ChatTurnActivity,
		segments = Segments,
		actionCount = CountActionsInSegmentsResult,
		workedDurationSeconds = Largest
	}
end

local function addTerminalAssistantMessageSegments(List, p14, p15)
	-- upvalues: getAssistantMessageTexts (copy), makeSegmentKey (copy)
	for i, Text in getAssistantMessageTexts(p14) do
		local TerminalAgentMessage = makeSegmentKey(p15, "terminal-agent-message", i)
		local AgentMessageInfo = if Text == "" then nil else {
			kind = "agent_message",
			isError = nil,
			errorCode = nil,
			key = TerminalAgentMessage,
			text = Text
		}
		
		if AgentMessageInfo ~= nil then
			table.insert(List, AgentMessageInfo)
		end
	end
end

local function addAgentAdCampaignCardSegments(List, p16, p17)
	-- upvalues: AdCampaignEligibilityToolModule (copy), makeSegmentKey (copy)
	local T = {}
	local List1 = {}
	
	for ActivitySlot in p16.activitySlots do
		table.insert(List1, ActivitySlot)
	end
	table.sort(List1)
	
	for _, Value in List1 do
		local ActivitySlot1 = p16.activitySlots[Value]
		
		if ActivitySlot1.kind == "tool_call" then
			local ToolCall = p16.toolCalls[ActivitySlot1.toolCallId]
			
			if AdCampaignEligibilityToolModule.isCompletedEligibilityToolCall(ToolCall) and not T[ToolCall.toolCallId] then
				T[ToolCall.toolCallId] = true
				local DecodeCompletedEligibilityResult = AdCampaignEligibilityToolModule.decodeCompletedEligibility(ToolCall)
				local CardOffers = AdCampaignEligibilityToolModule.getCardOffers(DecodeCompletedEligibilityResult)
				table.insert(List, {
					kind = "agent_ad_campaign_card",
					key = makeSegmentKey(p17, "ad-campaign", ToolCall.toolCallId),
					toolCallId = ToolCall.toolCallId,
					availableCreditsSnapshot = if DecodeCompletedEligibilityResult == nil then 0 else DecodeCompletedEligibilityResult.freeCreditsRemaining,
					offers = CardOffers,
					shouldCheckCampaignStatus = DecodeCompletedEligibilityResult == nil or CardOffers ~= nil
				})
			end
		end
	end
end

local function projectTurnSegments(p18, p19, OptimisticLocalTools)
	-- upvalues: projectWorkSegments (copy), GetLocalToolWaitSecondsFunction (copy), makeTurnWorkSegment (copy), addTerminalAssistantMessageSegments (copy), FFlagBuildAgentAdCampaignCardModule (copy), addAgentAdCampaignCardSegments (copy), LocalizationStringsModule (copy), makeSegmentKey (copy), AssistantStoppedText (copy), PublishToolUtils (copy), makeTurnKey (copy)
	local TurnKey = makeTurnKey(p18, p19)
	local List = {}
	local TurnWorkSegment = makeTurnWorkSegment(TurnKey, projectWorkSegments(p18, TurnKey, OptimisticLocalTools, not p18.isDone), p18.eventMetaBySequenceId, p19.startSequenceId, p19.endSequenceId, (GetLocalToolWaitSecondsFunction(p18)))
	
	if TurnWorkSegment ~= nil then
		table.insert(List, TurnWorkSegment)
	end
	addTerminalAssistantMessageSegments(List, p18, TurnKey)
	
	if FFlagBuildAgentAdCampaignCardModule then
		addAgentAdCampaignCardSegments(List, p18, TurnKey)
	end
	if p18.status == "failed" or p18.stopReason == "error" then
		local ChatAssistantResponseFailed = LocalizationStringsModule.CHAT_ASSISTANT_RESPONSE_FAILED
		local ErrorCode = p18.errorCode
		local Failure = makeSegmentKey(TurnKey, "failure")
		local AgentMessageInfo = if ChatAssistantResponseFailed == "" then nil else {
			kind = "agent_message",
			isError = true,
			key = Failure,
			text = ChatAssistantResponseFailed,
			errorCode = ErrorCode
		}
		
		if AgentMessageInfo ~= nil then
			table.insert(List, AgentMessageInfo)
		end
	elseif p18.status == "cancelled" or p18.stopReason == "cancelled" then
		local Cancelled = makeSegmentKey(TurnKey, "cancelled")
		local AgentMessageInfo = if AssistantStoppedText == "" then nil else {
			kind = "agent_message",
			isError = nil,
			errorCode = nil,
			key = Cancelled,
			text = AssistantStoppedText
		}
		
		if AgentMessageInfo ~= nil then
			table.insert(List, AgentMessageInfo)
		end
	end
	if p18.isDone and PublishToolUtils.includesPublishPlaceTool(p18) and p19.showPlaytestCta == true then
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
		-- upvalues: projectTurnSegments (copy), Config (copy)
		return (projectTurnSegments(p18, p19 or {}, if p19 and p19.optimisticLocalTools then p19.optimisticLocalTools else Config))
	end,
	projectLoadingTurnSegments = function(p18)
		-- upvalues: makeActiveActivitySummary (copy), makeSegmentKey (copy), countActionsInSegments (copy), LocalizationStringsModule (copy)
		local TurnKey = nil
		if p18 == nil then
			TurnKey = "loading"
		elseif p18.turnKey == nil then
			local SessionId = p18.sessionId or "pending-session"
			local SequenceId = if p18.turnFeedbackIds == nil or typeof(p18.turnFeedbackIds) == "function" then nil else p18.turnFeedbackIds.sequenceId
			TurnKey = if SequenceId == nil then SessionId else `{SessionId}:{SequenceId}`
		else
			TurnKey = p18.turnKey
		end
		local ActiveActivitySummary = makeActiveActivitySummary({}, true, makeSegmentKey(TurnKey, "activity-trailing"), nil)
		local Segments = {}
		
		if ActiveActivitySummary ~= nil then
			table.insert(Segments, ActiveActivitySummary)
		end
		local TurnWorkInfo = nil
		if #Segments == 0 then
			TurnWorkInfo = nil
		else
			local CountActionsInSegmentsResult = countActionsInSegments(Segments)
			local ChatTurnActivity = nil
			local WorkedDurationSeconds = nil
			
			if CountActionsInSegmentsResult == 0 then
				ChatTurnActivity = LocalizationStringsModule.CHAT_TURN_ACTIVITY
			end
			TurnWorkInfo = {
				kind = "turn_work",
				key = makeSegmentKey(TurnKey, "work"),
				label = ChatTurnActivity,
				segments = Segments,
				actionCount = CountActionsInSegmentsResult,
				workedDurationSeconds = WorkedDurationSeconds
			}
		end
		return if TurnWorkInfo == nil then {} else { TurnWorkInfo }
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