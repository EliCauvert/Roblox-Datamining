local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(BuildUI.CASDataHydration)
local ChatCardEmphasisModule = require(script.Parent.ChatCardEmphasis)
local ChatCoreModule = require(BuildUI.ChatCore)
local ChatDensityContextModule = require(script.Parent.ChatDensityContext)
local ChatHostModule = require(BuildUI.ChatHost)
local ChatScrollAnchorContextModule = require(script.Parent.ChatScrollAnchorContext)
local _ = require(BuildUI.ChatCore.chatTypes)
local _ = require(script.Parent.types)
local ClientToolSegmentViewModule = require(script.Parent.ClientToolSegmentView)
local MarkdownMessageViewModule = require(script.Parent.MarkdownMessageView)
local StepActivityRowModule = require(script.Parent.StepActivityRow)
local UseReactiveValueModule = require(script.Parent.useReactiveValue)
local Icon = FoundationModule.Icon
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local IconVariant = FoundationModule.Enums.IconVariant
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ChatStringKeys = ChatHostModule.ChatStringKeys
local Translator = ChatHostModule.Translator
local config = { affordance = StateLayerAffordance.None }
local t = {}
local config1 = {
	onAnswerSelectedByToolCallId = {},
	onAnswerConfirmedByToolCallId = {},
	onPlanAcceptedByToolCallId = {}
}
local config2 = {
	[ChatStringKeys.CHAT_ASSIGNING_TASKS] = true,
	[ChatStringKeys.CHAT_QUESTION_COMPOSER_ANSWER] = true,
	[ChatStringKeys.CHAT_QUESTION_MULTIPLE] = true,
	[ChatStringKeys.CHAT_QUESTION_SINGLE] = true
}

local function _(p1)
	-- upvalues: ChatStringKeys (copy), Translator (copy)
	local ChatToolRunningKey = ChatStringKeys.getChatToolRunningKey(p1)
	
	return if ChatToolRunningKey == nil or not Translator:HasKey(ChatToolRunningKey) then nil else Translator:FormatByKey(ChatToolRunningKey)
end

local function formatToolLabel(SummaryToolActivity)
	-- upvalues: ChatStringKeys (copy), Translator (copy)
	if SummaryToolActivity.kind ~= "tool_call" then
		return SummaryToolActivity.text
	end
	local IsNotDisplaySummaryMatch: boolean = typeof(SummaryToolActivity.displaySummary) == "string" and SummaryToolActivity.displaySummary ~= ""
	local DisplaySummary = if IsNotDisplaySummaryMatch then SummaryToolActivity.displaySummary else nil
	
	if SummaryToolActivity.status == "failed" then
		local FormatByKeyResult = DisplaySummary
		
		if not FormatByKeyResult then
			local ChatToolRunningKey = ChatStringKeys.getChatToolRunningKey(SummaryToolActivity.title)
			FormatByKeyResult = (if ChatToolRunningKey == nil or not Translator:HasKey(ChatToolRunningKey) then nil else Translator:FormatByKey(ChatToolRunningKey)) or (if typeof(SummaryToolActivity.title) == "string" and SummaryToolActivity.title ~= "" then SummaryToolActivity.title else Translator:FormatByKey(ChatStringKeys.CHAT_TOOL))
		end
		return Translator:FormatByKey(ChatStringKeys.CHAT_TOOL_FAILED_WITH_TITLE, { TITLE = FormatByKeyResult })
	elseif DisplaySummary == nil then
		local ChatToolRunningKey = ChatStringKeys.getChatToolRunningKey(SummaryToolActivity.title)
		local FormatByKeyResult = if ChatToolRunningKey == nil or not Translator:HasKey(ChatToolRunningKey) then nil else Translator:FormatByKey(ChatToolRunningKey)
		
		return if FormatByKeyResult == nil then if typeof(SummaryToolActivity.title) == "string" and SummaryToolActivity.title ~= "" then SummaryToolActivity.title else Translator:FormatByKey(ChatStringKeys.CHAT_TOOL) else FormatByKeyResult
	else
		return DisplaySummary
	end
end

local function formatDoneLabel(Segment, p1)
	-- upvalues: Translator (copy), ChatStringKeys (copy)
	local WorkedDurationSeconds: number = Segment.workedDurationSeconds
	
	if WorkedDurationSeconds == nil then
		local ActionCount = Segment.actionCount or 0
		
		return if ActionCount == 1 then Translator:FormatByKey(ChatStringKeys.CHAT_ONE_TASK_COMPLETED) elseif ActionCount > 1 then Translator:FormatByKey(ChatStringKeys.CHAT_TASKS_COMPLETED, { NUM_COMPLETED_TASKS = tostring(ActionCount) }) elseif p1 == "" then Translator:FormatByKey(ChatStringKeys.CHAT_TURN_ACTIVITY) else Translator:FormatByKey(p1)
	else
		local Largest = math.max(0, (math.floor(WorkedDurationSeconds + 0.5)))
		
		return if Largest < 60 then Translator:FormatByKey(ChatStringKeys.CHAT_WORKED_SECONDS, { SECONDS = tostring(Largest) }) else Translator:FormatByKey(ChatStringKeys.CHAT_WORKED_MINUTES_SECONDS, {
			MINUTES = tostring((math.floor(Largest / 60))),
			REM_SECONDS = tostring(Largest % 60)
		})
	end
end

local function formatTitleForDuration(FormatByKeyResult, Largest: number)
	-- upvalues: Translator (copy), ChatStringKeys (copy)
	return if Largest < 60 then Translator:FormatByKey(ChatStringKeys.CHAT_STEP_FOR_SECONDS, { TITLE = FormatByKeyResult, SECONDS = tostring(Largest) }) else Translator:FormatByKey(ChatStringKeys.CHAT_STEP_FOR_MINUTES_SECONDS, {
		TITLE = FormatByKeyResult,
		MINUTES = tostring((math.floor(Largest / 60))),
		REM_SECONDS = tostring(Largest % 60)
	})
end

local function getLocalToolBody(p1)
	-- upvalues: ChatCoreModule (copy)
	return if p1.plan == nil then nil else ChatCoreModule.localToolSteps.getPlanBody(p1.plan)
end

local function TurnStepCounter(p1)
	-- upvalues: ReactModule (copy), ChatCoreModule (copy), UseReactiveValueModule (copy), t (copy), formatToolLabel (copy), getLocalToolBody (copy)
	local UseContextResult = ReactModule.useContext(ChatCoreModule.TurnWorkTelemetryContext)
	local Segment = p1.segment
	local UseReactiveValueModuleResult = UseReactiveValueModule(Segment.activityItems or t)
	local IsUseReactiveValueModuleResult = UseReactiveValueModule(Segment.isLoading or false) == true
	local IsUseReactiveValueModuleResult1: boolean = not p1.isTurnDone and IsUseReactiveValueModuleResult
	local IsCompleted = Segment.summaryKind == "completed"
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ChatCoreModule (upval), UseReactiveValueModuleResult (copy), formatToolLabel (upval), IsUseReactiveValueModuleResult1 (copy), IsCompleted (copy), Segment (copy), getLocalToolBody (upval)
		return ChatCoreModule.summarizeSteps.summarizeSteps((ChatCoreModule.stepSentences.buildStepRows(UseReactiveValueModuleResult, formatToolLabel, IsUseReactiveValueModuleResult1, IsCompleted, Segment.localToolSteps, getLocalToolBody)))
	end, {
		UseReactiveValueModuleResult,
		IsUseReactiveValueModuleResult1,
		IsCompleted,
		Segment.localToolSteps
	})
	local Count = UseMemoResult.count
	local OnRowCountFunction = p1.onRowCount
	ReactModule.useLayoutEffect(function()
		-- upvalues: OnRowCountFunction (copy), Segment (copy), Count (copy)
		OnRowCountFunction(Segment.key, Count)
		
		return function()
			-- upvalues: OnRowCountFunction (upval), Segment (upval)
			OnRowCountFunction(Segment.key, 0)
		end
	end, { OnRowCountFunction, Segment.key, Count })
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseContextResult (copy), Segment (copy), UseMemoResult (copy)
		if UseContextResult == nil then
			return nil
		else
			UseContextResult.setSegmentSteps(Segment.key, UseMemoResult)
			
			return function()
				-- upvalues: UseContextResult (upval), Segment (upval)
				UseContextResult.setSegmentSteps(Segment.key, nil)
			end
		end
	end, { UseContextResult, Segment.key, UseMemoResult })
	
	return nil
end

local _ = function(p1): boolean
	return p1.body ~= nil or p1.isRunning ~= true and (p1.answers ~= nil and #p1.answers > 0)
end

local function TurnStepList(Frame)
	-- upvalues: UseReactiveValueModule (copy), t (copy), ReactModule (copy), ChatCoreModule (copy), formatToolLabel (copy), getLocalToolBody (copy), StepActivityRowModule (copy), View (copy)
	local Segment = Frame.segment
	local UseReactiveValueModuleResult = UseReactiveValueModule(Segment.activityItems or t)
	local IsUseReactiveValueModuleResult = UseReactiveValueModule(Segment.isLoading or false) == true
	local IsUseReactiveValueModuleResult1: boolean = not Frame.isTurnDone and IsUseReactiveValueModuleResult
	local IsCompleted = Segment.summaryKind == "completed"
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ChatCoreModule (upval), UseReactiveValueModuleResult (copy), formatToolLabel (upval), IsUseReactiveValueModuleResult1 (copy), IsCompleted (copy), Segment (copy), getLocalToolBody (upval)
		return ChatCoreModule.stepSentences.buildStepRows(UseReactiveValueModuleResult, formatToolLabel, IsUseReactiveValueModuleResult1, IsCompleted, Segment.localToolSteps, getLocalToolBody)
	end, {
		UseReactiveValueModuleResult,
		IsUseReactiveValueModuleResult1,
		IsCompleted,
		Segment.localToolSteps
	})
	local Key = nil
	
	for i = #UseMemoResult, 1, -1 do
		local UseMemoResultEntry = UseMemoResult[i]
		
		if UseMemoResultEntry.body == nil and (UseMemoResultEntry.isRunning == true or (UseMemoResultEntry.answers == nil or #UseMemoResultEntry.answers <= 0)) then
			continue
		end
		Key = UseMemoResult[i].key
		break
	end
	local OnNewestSummaryFunction = Frame.onNewestSummary
	ReactModule.useLayoutEffect(function()
		-- upvalues: OnNewestSummaryFunction (copy), Segment (copy), Key (ref)
		OnNewestSummaryFunction(Segment.key, Key)
		
		return nil
	end, { OnNewestSummaryFunction, Segment.key, Key })
	
	if #UseMemoResult == 0 then
		return nil
	end
	local Elements = {}
	
	for LayoutOrder, value in UseMemoResult do
		local IsIsRunning = value.isRunning == true
		local Text: string = `{Segment.key}:{value.key}`
		local OpenRow = Frame.openRows[Text]
		local IsTextMatch = if OpenRow == nil then Text == Frame.autoOpenRowId else OpenRow
		Elements[value.key] = ReactModule.createElement(StepActivityRowModule, {
			LayoutOrder = LayoutOrder,
			index = Frame.startIndex + LayoutOrder,
			title = value.title,
			body = if IsIsRunning then nil else value.body,
			markdown = if IsIsRunning then nil else value.markdown,
			answers = if IsIsRunning then nil else value.answers,
			isRunning = IsIsRunning,
			isFailed = value.isFailed,
			isLast = Frame.isLastList and LayoutOrder == #UseMemoResult,
			isExpanded = IsTextMatch,
			onToggle = function()
				-- upvalues: Frame (copy), Text (copy), IsTextMatch (copy)
				Frame.onToggleRow(Text, not IsTextMatch)
			end
		})
	end
	return ReactModule.createElement(View, {
		tag = "col gap-xsmall size-full-0 auto-y padding-left-large",
		testId = "ChatUI.TurnWork.StepList",
		LayoutOrder = Frame.LayoutOrder
	}, Elements)
end

local function WorkAgentMessage(Frame: Frame)
	-- upvalues: UseTokensFunction (copy), ChatDensityContextModule (copy), UseReactiveValueModule (copy), Translator (copy), ChatStringKeys (copy), ReactModule (copy), View (copy), Icon (copy), IconName (copy), IconVariant (copy), IconSize (copy), Text (copy), MarkdownMessageViewModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseChatTypographyTagsResult = ChatDensityContextModule.useChatTypographyTags()
	local UseReactiveValueModuleResult = UseReactiveValueModule(Frame.segment.text)
	
	if UseReactiveValueModuleResult == "" then
		return nil
	end
	local FormatByKeyResult = if Translator:HasKey(UseReactiveValueModuleResult) then Translator:FormatByKey(UseReactiveValueModuleResult) else UseReactiveValueModuleResult
	
	if Frame.segment.errorCode ~= nil then
		FormatByKeyResult = Translator:FormatByKey(ChatStringKeys.CHAT_ERROR_CODE_TEXT, {
			ERROR_CODE = tostring(Frame.segment.errorCode),
			ERROR_TEXT = FormatByKeyResult
		})
	end
	return if Frame.segment.isError then ReactModule.createElement(View, {
		tag = "row align-y-center gap-xsmall size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder,
		testId = `ChatUI.TurnWork.Error.{Frame.index}`
	}, {
		Icon = ReactModule.createElement(Icon, {
			LayoutOrder = 1,
			name = IconName.CircleX,
			variant = IconVariant.Filled,
			size = IconSize.Small,
			style = UseTokensResult.Color.System.Alert
		}),
		Text = ReactModule.createElement(Text, {
			LayoutOrder = 2,
			Text = FormatByKeyResult,
			tag = `fill auto-y {UseChatTypographyTagsResult.body} text-wrap text-align-x-left content-emphasis`
		})
	}) else ReactModule.createElement(View, {
		tag = "size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder,
		testId = `ChatUI.TurnWork.Message.{Frame.index}`
	}, {
		Content = if Frame.renderMarkdown == nil then ReactModule.createElement(MarkdownMessageViewModule, {
			markdown = FormatByKeyResult,
			isStreaming = not Frame.isTurnDone,
			telemetryContext = Frame.telemetryContext
		}) else Frame.renderMarkdown(FormatByKeyResult)
	})
end

local function TurnWorkHeader(Frame)
	-- upvalues: UseTokensFunction (copy), UseReactiveValueModule (copy), t (copy), ReactModule (copy), ChatCoreModule (copy), formatToolLabel (copy), getLocalToolBody (copy), config2 (copy), Translator (copy), ChatStringKeys (copy), formatTitleForDuration (copy), ChatDensityContextModule (copy), View (copy), config (copy), Icon (copy), IconName (copy), IconSize (copy), Text (copy)
	local UseTokensResult = UseTokensFunction()
	local Segment = Frame.segment
	local UseReactiveValueModuleResult = UseReactiveValueModule(Segment.label or "")
	local UseReactiveValueModuleResult1 = UseReactiveValueModule(Segment.activityItems or t)
	local IsUseReactiveValueModuleResult = UseReactiveValueModule(Segment.isLoading or false) == true
	local IsUseReactiveValueModuleResult1: boolean = not Frame.isDone and IsUseReactiveValueModuleResult
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ChatCoreModule (upval), UseReactiveValueModuleResult1 (copy), formatToolLabel (upval), IsUseReactiveValueModuleResult1 (copy), Segment (copy), getLocalToolBody (upval)
		return ChatCoreModule.stepSentences.buildStepRows(UseReactiveValueModuleResult1, formatToolLabel, IsUseReactiveValueModuleResult1, Segment.summaryKind == "completed", Segment.localToolSteps, getLocalToolBody)
	end, {
		UseReactiveValueModuleResult1,
		IsUseReactiveValueModuleResult1,
		Segment.summaryKind,
		Segment.localToolSteps
	})
	local IsIsWaitingForLocalTool = Segment.isWaitingForLocalTool == true
	local IsIsWaitingForLocalTool1: boolean = IsIsWaitingForLocalTool or config2[UseReactiveValueModuleResult] == true
	local v1 = nil
	
	if IsUseReactiveValueModuleResult1 and not IsIsWaitingForLocalTool1 then
		for _, value in UseMemoResult do
			if value.isRunning == true then
				v1 = value
				break
			end
		end
	end
	local FormatByKeyResult = nil
	FormatByKeyResult = if v1 == nil then if Segment.summaryToolActivity == nil or config2[UseReactiveValueModuleResult] == true then if UseReactiveValueModuleResult == "" then Translator:FormatByKey(ChatStringKeys.CHAT_ASSISTANT_LOADING) else Translator:FormatByKey(UseReactiveValueModuleResult) else formatToolLabel(Segment.summaryToolActivity) else v1.title
	local Current = ReactModule.useRef({
		segment = nil,
		label = "",
		activityCount = 0,
		lastProgressAt = nil
	}).current
	
	if Current.segment ~= Segment or Current.label ~= UseReactiveValueModuleResult or Current.activityCount ~= #UseReactiveValueModuleResult1 then
		Current.segment = Segment
		Current.label = UseReactiveValueModuleResult
		Current.activityCount = #UseReactiveValueModuleResult1
		Current.lastProgressAt = nil
	end
	local ClockBinding = Frame.clockBinding
	local UseRefResult = ReactModule.useRef(nil)
	local Text1: string = if v1 == nil then `{Frame.agentMessageCount}:{UseReactiveValueModuleResult}` else `{Segment.key}:{v1.key}`
	
	if ClockBinding ~= nil and (UseRefResult.current == nil or UseRefResult.current.id ~= Text1) then
		UseRefResult.current = { id = Text1, startedAt = ClockBinding:getValue() }
	end
	local StartEmittedTime = if v1 == nil then if UseReactiveValueModuleResult == ChatCoreModule.chatConstants.ASSISTANT_LOADING_TEXT then Segment.startEmittedTime else nil else v1.startEmittedTime
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: ChatCoreModule (upval), StartEmittedTime (copy)
		return ChatCoreModule.turnDisplay.parseEmittedTimeMillis(StartEmittedTime)
	end, { StartEmittedTime })
	local IsUseReactiveValueModuleResultMatch = UseReactiveValueModuleResult == ChatCoreModule.chatConstants.ASSISTANT_LOADING_TEXT
	local FormatByKeyResult1 = Translator:FormatByKey(ChatStringKeys.CHAT_ASSISTANT_TAKING_LONGER)
	local DoneText = Frame.doneText
	
	return ReactModule.createElement(View, {
		tag = "row align-y-top gap-xsmall size-full-0 auto-y padding-y-xxsmall",
		testId = "ChatUI.TurnWork.Header",
		LayoutOrder = Frame.LayoutOrder,
		ref = Frame.summaryRef,
		onActivated = if Frame.isInteractive then Frame.onActivated else nil,
		stateLayer = if Frame.isInteractive then config else nil
	}, {
		Marker = if Frame.isInteractive then ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "align-x-center align-y-center",
			Size = UDim2.fromOffset(UseTokensResult.Size.Size_500, UseTokensResult.Size.Size_500)
		}, {
			Chevron = ReactModule.createElement(Icon, {
				testId = "ChatUI.TurnWork.Chevron",
				name = if Frame.isExpanded then IconName.ChevronLargeDown else IconName.ChevronLargeRight,
				size = IconSize.XSmall,
				style = UseTokensResult.Color.Content.Muted
			})
		}) else nil,
		Label = ReactModule.createElement(Text, {
			LayoutOrder = 2,
			testId = "ChatUI.TurnWork.Label",
			Text = ReactModule.useMemo(function()
				-- upvalues: Frame (copy), DoneText (copy), ClockBinding (copy), FormatByKeyResult (ref), IsUseReactiveValueModuleResultMatch (copy), IsIsWaitingForLocalTool (copy), Current (copy), ChatCoreModule (upval), FormatByKeyResult1 (copy), UseRefResult (copy), UseMemoResult1 (copy), formatTitleForDuration (upval)
				return if Frame.isDone then DoneText elseif ClockBinding == nil then FormatByKeyResult else ClockBinding:map(function(p1)
					-- upvalues: IsUseReactiveValueModuleResultMatch (upval), IsIsWaitingForLocalTool (upval), Current (upval), ChatCoreModule (upval), FormatByKeyResult1 (upval), FormatByKeyResult (upval), UseRefResult (upval), UseMemoResult1 (upval), formatTitleForDuration (upval)
					if IsUseReactiveValueModuleResultMatch and not IsIsWaitingForLocalTool then
						local LastProgressAt = Current.lastProgressAt or p1
						Current.lastProgressAt = LastProgressAt
						
						if ChatCoreModule.chatConstants.PROMPT_STALL_SECONDS <= p1 - LastProgressAt then
							return FormatByKeyResult1
						end
					end
					if IsIsWaitingForLocalTool then
						return FormatByKeyResult
					else
						local Current1 = UseRefResult.current
						local StartedAt = if Current1 == nil then p1 else Current1.startedAt
						
						return formatTitleForDuration(FormatByKeyResult, if UseMemoResult1 == nil then math.max(0, (math.floor(p1 - StartedAt))) else math.max(0, (math.floor((DateTime.now().UnixTimestampMillis - UseMemoResult1) / 1000))))
					end
				end)
			end, {
				Frame.isDone, DoneText, FormatByKeyResult, IsUseReactiveValueModuleResultMatch,
				IsIsWaitingForLocalTool, FormatByKeyResult1, Current, ClockBinding,
				UseMemoResult1
			}),
			tag = `fill auto-y {ChatDensityContextModule.useChatTypographyTags().body} text-wrap text-align-x-left content-muted`
		})
	})
end

return function(Frame)
	-- upvalues: ReactModule (copy), ChatCoreModule (copy), ChatScrollAnchorContextModule (copy), config1 (copy), UseReactiveValueModule (copy), formatDoneLabel (copy), t (copy), TurnStepCounter (copy), TurnStepList (copy), WorkAgentMessage (copy), ChatCardEmphasisModule (copy), ClientToolSegmentViewModule (copy), View (copy), TurnWorkHeader (copy)
	local UseContextResult = ReactModule.useContext(ChatCoreModule.TurnWorkTelemetryContext)
	local UseContextResult1 = ReactModule.useContext(ChatScrollAnchorContextModule)
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState({})
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState({})
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState({})
	local LocalToolActions = Frame.localToolActions or config1
	local Segment = Frame.segment
	local UseReactiveValueModuleResult = UseReactiveValueModule(Segment.segments)
	local FormatDoneLabelResult = formatDoneLabel(Segment, (UseReactiveValueModule(Segment.label or "")))
	local UseResult = ReactModule.useCallback(function(p1, p2)
		-- upvalues: UseStateResult2_3 (copy)
		UseStateResult2_3(function(Tbl)
			-- upvalues: p1 (copy), p2 (copy)
			local Copy = table.clone(Tbl)
			Copy[p1] = p2
			
			return Copy
		end)
	end, {})
	local UseResult1 = ReactModule.useCallback(function(p1, p2)
		-- upvalues: UseStateResult2_4 (copy)
		UseStateResult2_4(function(Tbl)
			-- upvalues: p1 (copy), p2 (copy)
			if Tbl[p1] == p2 then
				return Tbl
			end
			local Copy = table.clone(Tbl)
			
			if p2 == nil then
				Copy[p1] = nil
				
				return Copy
			else
				Copy[p1] = p2
				
				return Copy
			end
		end)
	end, {})
	local UseResult2 = ReactModule.useCallback(function(p1, p2)
		-- upvalues: UseStateResult2_2 (copy)
		UseStateResult2_2(function(Tbl)
			-- upvalues: p1 (copy), p2 (copy)
			if (Tbl[p1] or 0) == p2 then
				return Tbl
			end
			local Copy = table.clone(Tbl)
			
			if p2 > 0 then
				Copy[p1] = p2
				
				return Copy
			else
				Copy[p1] = nil
				
				return Copy
			end
		end)
	end, {})
	local Segment1 = nil
	local Count = 0
	local AgentMessageCount = 0
	local v2 = false
	local Flag = false
	local Totals = {}
	local Key = nil
	local AutoOpenRowId: string? = nil
	local Total = 0
	
	for _, value in UseReactiveValueModuleResult do
		if value.kind == "agent_message" then
			Count += 1
			
			if (if typeof(value.text) == "function" then value.text(false) else value.text) ~= "" then
				Flag = true
			end
		elseif value.kind == "activity_summary" then
			Segment1 = value
			AgentMessageCount = Count
			v2 = v2 or value.summaryKind == "completed"
			Totals[value.key] = Total
			local UseStateResultEntry = UseStateResult3[value.key] or 0
			
			if UseStateResultEntry > 0 then
				Total += UseStateResultEntry
				Key = value.key
			end
			local UseStateResultEntry1 = UseStateResult5[value.key]
			
			if UseStateResultEntry1 ~= nil then
				AutoOpenRowId = `{value.key}:{UseStateResultEntry1}`
			end
		end
	end
	local UseReactiveValueModuleResult1 = UseReactiveValueModule(if Segment1 == nil then t else Segment1.activityItems)
	local IsTotalAbove = Total > 0 or (v2 or ChatCoreModule.stepSentences.hasSteps(UseReactiveValueModuleResult1))
	local HasSegment = Segment1 ~= nil
	local IsTotalAbove1 = IsTotalAbove or Flag
	ReactModule.useLayoutEffect(function()
		-- upvalues: IsTotalAbove (copy), UseStateResult2_1 (copy)
		if IsTotalAbove then
			UseStateResult2_1(true)
		end
	end, { IsTotalAbove })
	local UseStateResult1_1 = if UseStateResult == nil then not Frame.isDone and (UseStateResult1 or IsTotalAbove) else UseStateResult
	local IsDone = HasSegment and (not UseStateResult1_1 and (Frame.isDone or UseStateResult ~= nil))
	local NoIsDone = not IsDone
	local NoIsDone1: boolean = HasSegment and (IsTotalAbove1 and NoIsDone)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseContextResult (copy), NoIsDone1 (copy)
		if UseContextResult ~= nil then
			UseContextResult.setHeaderExpanded(NoIsDone1)
		end
	end, { UseContextResult, NoIsDone1 })
	ReactModule.useEffect(function()
		-- upvalues: UseContextResult (copy), NoIsDone1 (copy)
		if UseContextResult == nil or not NoIsDone1 then
			return nil
		else
			UseContextResult.openHeaderSpan()
			
			return UseContextResult.closeHeaderSpan
		end
	end, { UseContextResult, NoIsDone1 })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: HasSegment (copy), IsTotalAbove1 (copy), UseContextResult1 (copy), UseRefResult (copy), NoIsDone (copy), UseStateResult2 (copy), UseContextResult (copy)
		if not HasSegment or not IsTotalAbove1 then return end
		if UseContextResult1 ~= nil then
			UseContextResult1(UseRefResult.current)
		end
		local NoNoIsDone = not NoIsDone
		UseStateResult2(NoNoIsDone)
		
		if UseContextResult ~= nil then
			UseContextResult.recordHeaderToggle(NoNoIsDone)
		end
	end, {
		UseContextResult1,
		HasSegment,
		IsTotalAbove1,
		NoIsDone,
		UseContextResult
	})
	local Elements = {}
	local Elements1 = {}
	local LayoutOrder = 1
	
	for Index, Segment11 in UseReactiveValueModuleResult do
		if Segment11.kind == "activity_summary" then
			Elements[Segment11.key] = ReactModule.createElement(TurnStepCounter, {
				segment = Segment11,
				isTurnDone = Frame.isDone,
				onRowCount = UseResult2
			})
			
			if not IsDone then
				Elements1[Segment11.key] = ReactModule.createElement(TurnStepList, {
					LayoutOrder = LayoutOrder,
					segment = Segment11,
					isTurnDone = Frame.isDone,
					startIndex = Totals[Segment11.key] or 0,
					isLastList = Segment11.key == Key,
					openRows = UseStateResult4,
					autoOpenRowId = AutoOpenRowId,
					onToggleRow = UseResult,
					onNewestSummary = UseResult1
				})
				LayoutOrder += 1
			end
		elseif Segment11.kind == "agent_message" then
			if not IsDone then
				Elements1[Segment11.key] = ReactModule.createElement(WorkAgentMessage, {
					LayoutOrder = LayoutOrder,
					index = Index,
					segment = Segment11,
					isTurnDone = Frame.isDone,
					renderMarkdown = Frame.renderMarkdown,
					telemetryContext = Frame.telemetryContext
				})
				LayoutOrder += 1
			end
		elseif Segment11.kind == "client_tool" then
			Elements1[Segment11.key] = ReactModule.createElement(ChatCardEmphasisModule.ChatCardEmphasisPositionProvider, { childOrder = LayoutOrder }, ReactModule.createElement(ClientToolSegmentViewModule, {
				LayoutOrder = LayoutOrder,
				segment = Segment11,
				localToolActions = LocalToolActions,
				renderMarkdown = Frame.renderMarkdown,
				renderDevProductCard = Frame.renderDevProductCard,
				hideActiveAskUserCard = Frame.hideActiveAskUserCard,
				isReadOnly = Frame.isReadOnly
			}))
			LayoutOrder += 1
		end
	end
	return ReactModule.createElement(View, {
		tag = "col gap-small size-full-0 auto-y",
		testId = "ChatUI.TurnWork",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Header = if Segment1 == nil then nil else ReactModule.createElement(TurnWorkHeader, {
			LayoutOrder = 1,
			segment = Segment1,
			isDone = Frame.isDone,
			doneText = FormatDoneLabelResult,
			agentMessageCount = AgentMessageCount,
			isExpanded = NoIsDone,
			isInteractive = IsTotalAbove1,
			onActivated = UseResult3,
			summaryRef = UseRefResult,
			clockBinding = Frame.clockBinding
		}),
		Work = if next(Elements1) == nil then nil else ReactModule.createElement(View, {
			tag = "col gap-xlarge size-full-0 auto-y",
			testId = "ChatUI.TurnWork.Content",
			LayoutOrder = if HasSegment then 2 else 1
		}, Elements1),
		StepCounters = if next(Elements) == nil then nil else ReactModule.createElement(ReactModule.Fragment, nil, Elements)
	})
end