-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local LocalizationModule = require(Parent.Localization)
local _ = require(Parent.DataHydration.CreatorAgentChat)
local _ = require(BuildExperience.Chat.chatTypes)
local TurnProjectionModule = require(BuildExperience.Chat.turnProjection)
local IsWaitingOnUserInputModule = require(BuildExperience.Chat.isWaitingOnUserInput)
local ParseSessionStreamModule = require(BuildExperience.Chat.parseSessionStream)
local ActivityLabelHelpersModule = require(BuildExperience.Components.Chat.activityLabelHelpers)
local UseActivitySummaryLabelModule = require(BuildExperience.Components.Chat.useActivitySummaryLabel)
local UseStepRowsModule = require(BuildExperience.Components.Chat.useStepRows)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local LocalizationRoactContext = LocalizationModule.LocalizationRoactContext
local UseSignalStateFunction = SignalsReactModule.useSignalState

local function haveSameLabels(List, List1): boolean
	for i, Value in List do
		if List1[i] ~= Value then
			return false
		end
	end
	for i1 in List1 do
		if List[i1] == nil then
			return false
		end
	end
	return true
end

local function read(Callback)
	if typeof(Callback) == "function" then
		return Callback(false)
	else
		return Callback
	end
end

local function getCallsWorkWentOn(p1)
	local T = {}
	local ActivityItems = p1.activityItems
	
	for i = 1, #ActivityItems - 1 do
		local ActivityItem = ActivityItems[i]
		
		if ActivityItem.kind == "tool_call" then
			T[ActivityItem.toolCallId] = true
		end
	end
	return T
end

local function isPromptForUser(Tbl, p2, ToolCall)
	-- upvalues: IsWaitingOnUserInputModule (copy)
	local Copy = table.clone(Tbl)
	Copy.toolCalls = { [p2] = ToolCall }
	
	return IsWaitingOnUserInputModule(Copy, {})
end

local function withAnsweredPromptsCompleted(Tbl, List)
	-- upvalues: isPromptForUser (copy)
	local ToolCalls = nil
	
	for i in List do
		local ToolCall = Tbl.toolCalls[i]
		
		if ToolCall ~= nil and (ToolCall.status == nil or ToolCall.status == "in_progress" or ToolCall.status == "pending") and isPromptForUser(Tbl, i, ToolCall) then
			local ToolCalls1 = ToolCalls or table.clone(Tbl.toolCalls)
			local Copy = table.clone(ToolCall)
			Copy.status = "completed"
			ToolCalls1[i] = Copy
			ToolCalls = ToolCalls1
		end
	end
	if ToolCalls == nil then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		Copy.toolCalls = ToolCalls
		
		return Copy
	end
end

local function getHeaderLabel(ActiveTurnState, SessionId, p2, p3, UseContextResult)
	-- upvalues: getCallsWorkWentOn (copy), withAnsweredPromptsCompleted (copy), IsWaitingOnUserInputModule (copy), TurnProjectionModule (copy), UseStepRowsModule (copy), UseActivitySummaryLabelModule (copy)
	local CallsWorkWentOn = getCallsWorkWentOn(ActiveTurnState)
	local WithAnsweredPromptsCompletedResult = withAnsweredPromptsCompleted(ActiveTurnState, CallsWorkWentOn)
	
	if IsWaitingOnUserInputModule(WithAnsweredPromptsCompletedResult, CallsWorkWentOn) then
		return nil
	end
	local v1 = nil
	
	for _, Value in TurnProjectionModule.projectActiveTurnSegments(WithAnsweredPromptsCompletedResult, { sessionId = SessionId }) do
		if Value.kind == "turn_work" then
			v1 = Value
		end
	end
	if v1 == nil then
		return nil
	end
	local SegmentsFunction = v1.segments
	local SegmentsResult = if typeof(SegmentsFunction) == "function" then SegmentsFunction(false) else SegmentsFunction
	local T = {}
	local NamedSteps = {}
	
	for _, Value in SegmentsResult do
		if Value.kind == "activity_summary" then
			local ActivityItemsFunction = Value.activityItems
			local IsLoading = Value.isLoading or false
			local StepRows = UseStepRowsModule.buildStepRows(if typeof(ActivityItemsFunction) == "function" then ActivityItemsFunction(false) else ActivityItemsFunction, if typeof(IsLoading) == "function" then IsLoading(false) else IsLoading, Value.summaryKind == "completed", Value.localToolSteps, p3, UseContextResult)
			T[Value.key] = StepRows
			local NamedStep = UseStepRowsModule.getNamedStep(Value.key, StepRows)
			
			if NamedStep ~= nil then
				NamedSteps[Value.key] = NamedStep
			end
		end
	end
	local HeaderStretch = UseStepRowsModule.getHeaderStretch(SegmentsResult, NamedSteps)
	local HeaderSegment = HeaderStretch.headerSegment
	
	if HeaderSegment == nil then
		return nil
	else
		local Label = HeaderSegment.label or ""
		local IsLoading = HeaderSegment.isLoading or false
		
		return (UseActivitySummaryLabelModule.getActivitySummaryLabel(HeaderSegment, if typeof(Label) == "function" then Label(false) else Label, if typeof(IsLoading) == "function" then IsLoading(false) else IsLoading, T[HeaderSegment.key], HeaderStretch.otherStep, p2, UseContextResult))
	end
end

local function getLastUpdateAt(ActiveTurnState, ActiveTurnSequenceIds)
	local EventMetaBySequenceId = ActiveTurnState.eventMetaBySequenceId
	
	if EventMetaBySequenceId == nil or ActiveTurnSequenceIds == nil then
		return nil
	end
	local v2 = nil
	
	for _, ActiveTurnSequenceId in ActiveTurnSequenceIds do
		local EventMetaBySequenceIdEntry = EventMetaBySequenceId[ActiveTurnSequenceId]
		
		if EventMetaBySequenceIdEntry ~= nil and EventMetaBySequenceIdEntry.emittedTime ~= nil and (v2 == nil or v2 < ActiveTurnSequenceId) then
			v2 = ActiveTurnSequenceId
		end
	end
	return if v2 == nil then nil else EventMetaBySequenceId[v2].emittedTime
end

local function getStringsKey(List): string
	-- upvalues: LocalizationModule (copy)
	local List1 = {}
	
	for i, Value in List do
		if typeof(i) == "string" and typeof(Value) == "string" then
			table.insert(List1, i)
		end
	end
	table.sort(List1)
	local List2 = {}
	
	for _, Value1 in List1 do
		table.insert(List2, `{Value1}={List[Value1]}`)
	end
	table.insert(List2, `locale={List[LocalizationModule.RobloxLocaleIdKey]}`)
	
	return table.concat(List2, "\n")
end

local function isNewerThanList(LastUpdateAt, SessionStatus, SessionStatusUpdatedAt): boolean --[[ Line: 225 | Recovered 1 call inlined by the compiler ]]
	if SessionStatusUpdatedAt == nil then
		return SessionStatus == nil
	elseif LastUpdateAt == nil then
		return false
	else
		local _DateTime = DateTime.fromIsoDate(LastUpdateAt)
		local _DateTime1 = DateTime.fromIsoDate(SessionStatusUpdatedAt)
		
		return _DateTime ~= nil and _DateTime1 ~= nil and _DateTime1.UnixTimestampMillis < _DateTime.UnixTimestampMillis
	end
end

return function(p4, p5, p6)
	-- upvalues: UseLocalizationFunction (copy), UseActivitySummaryLabelModule (copy), UseStepRowsModule (copy), ReactModule (copy), LocalizationRoactContext (copy), getStringsKey (copy), SignalsModule (copy), ActivityLabelHelpersModule (copy), ParseSessionStreamModule (copy), getHeaderLabel (copy), getLastUpdateAt (copy), UseSignalStateFunction (copy), isNewerThanList (copy)
	local UseLocalizationResult = UseLocalizationFunction(UseActivitySummaryLabelModule.LABEL_STRINGS)
	local UseLocalizationResult1 = UseLocalizationFunction(UseStepRowsModule.STEP_ROW_STRINGS)
	local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
	local StringsKey = getStringsKey(UseLocalizationResult)
	local StringsKey1 = getStringsKey(UseLocalizationResult1)
	local UseRefResult = ReactModule.useRef({})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(0)
		
		return { get = Signal, set = Signal2 }
	end, {})
	local UseRefResult1 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy)
		return function()
			-- upvalues: UseRefResult1 (upval)
			if UseRefResult1.current ~= nil then
				task.cancel(UseRefResult1.current)
				UseRefResult1.current = nil
			end
		end
	end, {})
	local UseMemoResult1 = ReactModule.useMemo(function()
		return { current = {} }
	end, { StringsKey, StringsKey1, UseContextResult })
	
	return UseSignalStateFunction((ReactModule.useCallback(function(Callback: (any) -> ())
		-- upvalues: ActivityLabelHelpersModule (upval), UseMemoResult (copy), p6 (copy), UseRefResult (copy), p5 (copy), p4 (copy), UseMemoResult1 (copy), ParseSessionStreamModule (upval), getHeaderLabel (upval), UseLocalizationResult (copy), UseLocalizationResult1 (copy), UseContextResult (copy), getLastUpdateAt (upval), UseRefResult1 (copy), isNewerThanList (upval)
		if typeof(Callback) == "function" then
			Callback(ActivityLabelHelpersModule.constantSource)
		end
		UseMemoResult.get(Callback or false)
		
		if not p6 then
			return UseRefResult.current
		end
		local Current = {}
		local Current1 = {}
		local Flag = false
		
		for _, Value in p5 do
			local ChatSession = p4.findChatSession(Value.sessionId, Callback)
			
			if ChatSession ~= nil then
				local MergedHistory = ChatSession.getMergedHistory(Callback)
				local CurrentEntry = UseMemoResult1.current[Value.sessionId]
				local Inverted: boolean = not ChatSession.hasLoadedHistory() or ChatSession.getNextHistoryPageToken() ~= nil
				local NoCurrentEntry: boolean = CurrentEntry == nil or (CurrentEntry.history ~= MergedHistory or CurrentEntry.startedMidTurn ~= Inverted)
				
				if NoCurrentEntry and CurrentEntry ~= nil and CurrentEntry.startedMidTurn == Inverted and os.clock() - CurrentEntry.parsedAt < 1 then
					Flag = true
				elseif NoCurrentEntry then
					local ParseSessionStreamModuleResult = ParseSessionStreamModule(MergedHistory, { sessionId = Value.sessionId, startsMidTurn = Inverted })
					local ActiveTurnState = ParseSessionStreamModuleResult.activeTurnState
					CurrentEntry = {
						history = MergedHistory,
						startedMidTurn = Inverted,
						parsedAt = os.clock(),
						label = if ActiveTurnState == nil then nil else getHeaderLabel(ActiveTurnState, Value.sessionId, UseLocalizationResult, UseLocalizationResult1, UseContextResult),
						lastUpdateAt = if ActiveTurnState == nil then nil else getLastUpdateAt(ActiveTurnState, ParseSessionStreamModuleResult.activeTurnSequenceIds)
					}
				end
				local CurrentEntry1 = CurrentEntry
				Current1[Value.sessionId] = CurrentEntry1
				
				if CurrentEntry1.label ~= nil then
					if Value.sessionStatus ~= "working" then
						local LastUpdateAt = CurrentEntry1.lastUpdateAt
						local SessionStatus = Value.sessionStatus
						local SessionStatusUpdatedAt = Value.sessionStatusUpdatedAt
						local IsNewerThanList: boolean = isNewerThanList(LastUpdateAt, SessionStatus, SessionStatusUpdatedAt)
						if not IsNewerThanList then
							continue
						end
					end
					Current[Value.sessionId] = CurrentEntry1.label
				end
			end
		end
		UseMemoResult1.current = Current1
		
		if Flag and UseRefResult1.current == nil then
			UseRefResult1.current = task.delay(1, function()
				-- upvalues: UseRefResult1 (upval), UseMemoResult (upval)
				UseRefResult1.current = nil
				UseMemoResult.set(UseMemoResult.get(false) + 1)
			end)
		end
		local Current2 = UseRefResult.current
		local Flag1 = nil
		
		for i1, Value in Current do
			if Current2[i1] ~= Value then
				Flag1 = false
				if Flag1 then
					return UseRefResult.current
				else
					UseRefResult.current = Current
					
					return Current
				end
			end
		end
		Flag1 = true
		
		for i in Current2 do
			if Current[i] == nil then
				Flag1 = false
				break
			end
		end
		if Flag1 then
			return UseRefResult.current
		else
			UseRefResult.current = Current
			
			return Current
		end
	end, {
		p4, p5, p6, UseMemoResult, UseMemoResult1, StringsKey, StringsKey1,
		UseContextResult
	})))
end