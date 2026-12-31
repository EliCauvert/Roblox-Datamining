local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local LocalizationModule = require(Parent.Localization)
local _ = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceGameListTurnEndRefetchModule = require(BuildExperience.Flags.FFlagBuildExperienceGameListTurnEndRefetch)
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

local function _(List, List1): boolean
	for i, value in List do
		if List1[i] ~= value then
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

local _ = function(Callback)
	return if typeof(Callback) == "function" then Callback(false) else Callback
end

local function getCallsWorkWentOn(p1)
	local t = {}
	local ActivityItems = p1.activityItems
	
	for i = 1, #ActivityItems - 1 do
		local ActivityItem = ActivityItems[i]
		
		if ActivityItem.kind == "tool_call" then
			t[ActivityItem.toolCallId] = true
		end
	end
	return t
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
	
	for _, value in TurnProjectionModule.projectActiveTurnSegments(WithAnsweredPromptsCompletedResult, { sessionId = SessionId }) do
		if value.kind == "turn_work" then
			v1 = value
		end
	end
	if v1 == nil then
		return nil
	end
	local SegmentsFunction = v1.segments
	local SegmentsResult = if typeof(SegmentsFunction) == "function" then SegmentsFunction(false) else SegmentsFunction
	local t = {}
	local NamedSteps = {}
	
	for _, value1 in SegmentsResult do
		if value1.kind == "activity_summary" then
			local ActivityItemsFunction = value1.activityItems
			local IsLoading = value1.isLoading or false
			local StepRows = UseStepRowsModule.buildStepRows(if typeof(ActivityItemsFunction) == "function" then ActivityItemsFunction(false) else ActivityItemsFunction, if typeof(IsLoading) == "function" then IsLoading(false) else IsLoading, value1.summaryKind == "completed", value1.localToolSteps, p3, UseContextResult)
			t[value1.key] = StepRows
			local NamedStep = UseStepRowsModule.getNamedStep(value1.key, StepRows)
			
			if NamedStep ~= nil then
				NamedSteps[value1.key] = NamedStep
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
		
		return (UseActivitySummaryLabelModule.getActivitySummaryLabel(HeaderSegment, if typeof(Label) == "function" then Label(false) else Label, if typeof(IsLoading) == "function" then IsLoading(false) else IsLoading, t[HeaderSegment.key], HeaderStretch.otherStep, p2, UseContextResult))
	end
end

local function getLastUpdateAt(ActiveTurnState, ActiveTurnSequenceIds)
	local EventMetaBySequenceId = ActiveTurnState.eventMetaBySequenceId
	
	if EventMetaBySequenceId == nil or ActiveTurnSequenceIds == nil then
		return nil
	end
	local v2 = nil
	
	for _, activeTurnSequenceId in ActiveTurnSequenceIds do
		local EventMetaBySequenceIdEntry = EventMetaBySequenceId[activeTurnSequenceId]
		
		if EventMetaBySequenceIdEntry ~= nil and EventMetaBySequenceIdEntry.emittedTime ~= nil and (v2 == nil or v2 < activeTurnSequenceId) then
			v2 = activeTurnSequenceId
		end
	end
	return if v2 == nil then nil else EventMetaBySequenceId[v2].emittedTime
end

local function getStringsKey(List): string
	-- upvalues: LocalizationModule (copy)
	local List1 = {}
	
	for i, value in List do
		if typeof(i) == "string" and typeof(value) == "string" then
			table.insert(List1, i)
		end
	end
	table.sort(List1)
	local List2 = {}
	
	for _, value1 in List1 do
		table.insert(List2, `{value1}={List[value1]}`)
	end
	table.insert(List2, `locale={List[LocalizationModule.RobloxLocaleIdKey]}`)
	
	return table.concat(List2, "\n")
end

local _ = function(p4, p5, p6): boolean
	if p6 == nil then
		return p5 == nil
	elseif p4 == nil then
		return false
	else
		local _DateTime = DateTime.fromIsoDate(p4)
		local _DateTime1 = DateTime.fromIsoDate(p6)
		
		return _DateTime ~= nil and _DateTime1 ~= nil and _DateTime1.UnixTimestampMillis < _DateTime.UnixTimestampMillis
	end
end

return function(p4, p5, p6, Callback)
	-- upvalues: UseLocalizationFunction (copy), UseActivitySummaryLabelModule (copy), UseStepRowsModule (copy), ReactModule (copy), LocalizationRoactContext (copy), getStringsKey (copy), FFlagBuildExperienceGameListTurnEndRefetchModule (copy), SignalsModule (copy), ActivityLabelHelpersModule (copy), ParseSessionStreamModule (copy), getHeaderLabel (copy), getLastUpdateAt (copy), UseSignalStateFunction (copy)
	local UseLocalizationResult = UseLocalizationFunction(UseActivitySummaryLabelModule.LABEL_STRINGS)
	local UseLocalizationResult1 = UseLocalizationFunction(UseStepRowsModule.STEP_ROW_STRINGS)
	local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
	local StringsKey = getStringsKey(UseLocalizationResult)
	local StringsKey1 = getStringsKey(UseLocalizationResult1)
	local UseRefResult = ReactModule.useRef({})
	local UseRefResult1 = if FFlagBuildExperienceGameListTurnEndRefetchModule then ReactModule.useRef({}) else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(0)
		
		return { get = Signal, set = Signal2 }
	end, {})
	local UseRefResult2 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy)
		return function()
			-- upvalues: UseRefResult2 (upval)
			if UseRefResult2.current ~= nil then
				task.cancel(UseRefResult2.current)
				UseRefResult2.current = nil
			end
		end
	end, {})
	local UseMemoResult1 = ReactModule.useMemo(function()
		return { current = {} }
	end, { StringsKey, StringsKey1, UseContextResult })
	
	return UseSignalStateFunction((ReactModule.useCallback(function(Callback1: (any) -> ())
		-- upvalues: ActivityLabelHelpersModule (upval), UseMemoResult (copy), p6 (copy), UseRefResult (copy), FFlagBuildExperienceGameListTurnEndRefetchModule (upval), UseRefResult1 (copy), p5 (copy), p4 (copy), UseMemoResult1 (copy), ParseSessionStreamModule (upval), getHeaderLabel (upval), UseLocalizationResult (copy), UseLocalizationResult1 (copy), UseContextResult (copy), getLastUpdateAt (upval), Callback (copy), UseRefResult2 (copy)
		if typeof(Callback1) == "function" then
			Callback1(ActivityLabelHelpersModule.constantSource)
		end
		UseMemoResult.get(Callback1 or false)
		
		if not p6 then
			return UseRefResult.current
		end
		local Current = {}
		local Current1 = {}
		local Flag = false
		local Copy = if FFlagBuildExperienceGameListTurnEndRefetchModule then table.clone(UseRefResult1.current) else {}
		local List = {}
		
		for _, value in p5 do
			local ChatSession = p4.findChatSession(value.sessionId, Callback1)
			
			if ChatSession ~= nil then
				local MergedHistory = ChatSession.getMergedHistory(Callback1)
				local CurrentEntry = UseMemoResult1.current[value.sessionId]
				local Inverted: boolean = not ChatSession.hasLoadedHistory() or ChatSession.getNextHistoryPageToken() ~= nil
				local NoCurrentEntry: boolean = CurrentEntry == nil or (CurrentEntry.history ~= MergedHistory or CurrentEntry.startedMidTurn ~= Inverted)
				
				if NoCurrentEntry and CurrentEntry ~= nil and CurrentEntry.startedMidTurn == Inverted and os.clock() - CurrentEntry.parsedAt < 1 then
					Flag = true
				elseif NoCurrentEntry then
					local ParseSessionStreamModuleResult = ParseSessionStreamModule(MergedHistory, { sessionId = value.sessionId, startsMidTurn = Inverted })
					local ActiveTurnState = ParseSessionStreamModuleResult.activeTurnState
					CurrentEntry = {
						history = MergedHistory,
						startedMidTurn = Inverted,
						parsedAt = os.clock(),
						label = if ActiveTurnState == nil then nil else getHeaderLabel(ActiveTurnState, value.sessionId, UseLocalizationResult, UseLocalizationResult1, UseContextResult),
						lastUpdateAt = if ActiveTurnState == nil then nil else getLastUpdateAt(ActiveTurnState, ParseSessionStreamModuleResult.activeTurnSequenceIds),
						isRunning = if FFlagBuildExperienceGameListTurnEndRefetchModule then ActiveTurnState ~= nil or ParseSessionStreamModuleResult.openTurnState ~= nil else nil
					}
				end
				local CurrentEntry1 = CurrentEntry
				Current1[value.sessionId] = CurrentEntry1
				
				if CurrentEntry1.label ~= nil then
					if value.sessionStatus ~= "working" then
						local LastUpdateAt = CurrentEntry1.lastUpdateAt
						local SessionStatus = value.sessionStatus
						local SessionStatusUpdatedAt = value.sessionStatusUpdatedAt
						local NoSessionStatus = nil
						
						if SessionStatusUpdatedAt == nil then
							NoSessionStatus = SessionStatus == nil
						elseif LastUpdateAt == nil then
							NoSessionStatus = false
						else
							local _DateTime = DateTime.fromIsoDate(LastUpdateAt)
							local _DateTime1 = DateTime.fromIsoDate(SessionStatusUpdatedAt)
							NoSessionStatus = _DateTime ~= nil and _DateTime1 ~= nil and _DateTime.UnixTimestampMillis > _DateTime1.UnixTimestampMillis
						end
						if not NoSessionStatus then
							if FFlagBuildExperienceGameListTurnEndRefetchModule then
								if CurrentEntry1.isRunning then
									Copy[value.sessionId] = true
								elseif Copy[value.sessionId] then
									Copy[value.sessionId] = nil
									table.insert(List, value.sessionId)
								end
								continue
							end
							continue
						end
					end
					Current[value.sessionId] = CurrentEntry1.label
				end
			end
		end
		UseMemoResult1.current = Current1
		
		if FFlagBuildExperienceGameListTurnEndRefetchModule then
			UseRefResult1.current = Copy
			
			if Callback ~= nil and #List > 0 then
				Callback(List)
			end
		end
		if Flag and UseRefResult2.current == nil then
			UseRefResult2.current = task.delay(1, function()
				-- upvalues: UseRefResult2 (upval), UseMemoResult (upval)
				UseRefResult2.current = nil
				UseMemoResult.set(UseMemoResult.get(false) + 1)
			end)
		end
		local Current2 = UseRefResult.current
		local Flag1 = nil
		
		for i, value1 in Current do
			if Current2[i] ~= value1 then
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
		
		for i1 in Current2 do
			if Current[i1] == nil then
				Flag1 = false
				break
			end
		end
	end, {
		p4, p5, p6, Callback or false, UseMemoResult, UseMemoResult1, StringsKey,
		StringsKey1, UseContextResult
	})))
end