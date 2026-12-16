local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CASDataHydrationModule = require(BuildUI.CASDataHydration)
local ChatHostModule = require(BuildUI.ChatHost)
local _ = require(script.Parent.chatTypes)
local CreateAssistantTurnModule = require(script.Parent.createAssistantTurn)
local CancelledTurnResumeModule = require(script.Parent.cancelledTurnResume)
local ChatConstantsModule = require(script.Parent.chatConstants)
local GetActiveAnswerFormModule = require(script.Parent.getActiveAnswerForm)
local HasPendingLocalToolResponseModule = require(script.Parent.hasPendingLocalToolResponse)
local ParseSessionStreamModule = require(script.Parent.parseSessionStream)
local SessionPromptMessageFilterModule = require(script.Parent.sessionPromptMessageFilter)
local UseChatComposerModule = require(script.Parent.useChatComposer)
local UseChatOpenTelemetryModule = require(script.Parent.useChatOpenTelemetry)
local UseChatScrollModule = require(script.Parent.useChatScroll)
local ChatStringKeys = ChatHostModule.ChatStringKeys
local Signal = SignalsModule.createSignal({
	submittedToolCallIds = {},
	askUserByToolCallId = {},
	planByToolCallId = {}
})
local Signal1 = SignalsModule.createSignal({
	onAnswerSelectedByToolCallId = {},
	onAnswerConfirmedByToolCallId = {},
	onPlanAcceptedByToolCallId = {}
})
local Signal2 = SignalsModule.createSignal(nil)
local Signal3 = SignalsModule.createSignal({ session = nil, sessionId = nil, events = {} })

local function _(Text: string): string
	return string.gsub(Text, "^%s*(.-)%s*$", "%1")
end

local _ = function(p1, Session, CasSessionId): boolean
	return p1 ~= nil and p1.session == Session and (CasSessionId == nil or CasSessionId == "" or (p1.sessionId == CasSessionId or p1.sessionId == nil and p1.session.getCasSessionId() == CasSessionId))
end

local _ = function(Current)
	local CasSessionId = Current.getCasSessionId()
	
	if typeof(CasSessionId) == "string" and CasSessionId ~= "" then
		return CasSessionId
	else
		local UniverseId = Current.universeId
		local PlaceId = Current.placeId
		
		return if UniverseId == nil or PlaceId == nil then nil else `{UniverseId}:{PlaceId}`
	end
end

local function buildPromptPayload(Text, Current)
	if #Current == 0 then
		return Text
	end
	local List = {}
	
	if Text ~= "" then
		table.insert(List, { type = "text", text = Text })
	end
	for _, value in Current do
		if value.type == "resource_link" then
			table.insert(List, {
				type = value.type,
				uri = value.uri,
				name = value.name,
				mimeType = value.mimeType
			})
		else
			table.insert(List, {
				type = value.type,
				resource = {
					blob = nil,
					uri = value.resource.uri,
					text = value.resource.text,
					mimeType = value.resource.mimeType
				}
			})
		end
	end
	return List
end

local function translate(ErrorKey)
	-- upvalues: ChatHostModule (copy)
	return ChatHostModule.Translator:FormatByKey(ErrorKey)
end

return function(p1)
	-- upvalues: ChatHostModule (copy), ReactModule (copy), Signal3 (copy), SignalsModule (copy), SignalsReactModule (copy), UseChatOpenTelemetryModule (copy), Signal (copy), Signal1 (copy), Signal2 (copy), SessionPromptMessageFilterModule (copy), ParseSessionStreamModule (copy), HasPendingLocalToolResponseModule (copy), UseChatComposerModule (copy), UseChatScrollModule (copy), ReactUtilsModule (copy), CreateAssistantTurnModule (copy), translate (copy), CancelledTurnResumeModule (copy), buildPromptPayload (copy), CASDataHydrationModule (copy), ChatStringKeys (copy), ChatConstantsModule (copy), GetActiveAnswerFormModule (copy)
	local UseChatHostResult = ChatHostModule.useChatHost()
	local Store = UseChatHostResult.store
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		return nil
	end)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(function()
		return nil
	end)
	local UniverseId = p1.universeId
	local PlaceId = p1.placeId
	local SessionId = p1.sessionId
	
	if (SessionId == nil or SessionId == "") and (UseStateResult ~= nil and UseStateResult.universeId == UniverseId and UseStateResult.placeId == PlaceId) then
		SessionId = UseStateResult.sessionId
	end
	local NoHydrateHistoryWhen = p1.hydrateHistoryWhen == nil or p1.hydrateHistoryWhen
	local NoSendMessageWhen = p1.sendMessageWhen == nil or p1.sendMessageWhen
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UniverseId (copy), SessionId (ref), UseStateResult1 (copy), Store (copy), PlaceId (copy)
		return if UniverseId == nil and (SessionId == nil or SessionId == "") then UseStateResult1 else Store.getSessionForProject(UniverseId, PlaceId, SessionId)
	end, {
		UniverseId,
		PlaceId,
		SessionId,
		Store,
		UseStateResult1
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseMemoResult (copy), SessionId (ref)
		if UseMemoResult ~= nil and SessionId ~= nil and SessionId ~= "" then
			UseMemoResult.setCasSessionId(SessionId)
			
			return
		end
	end, { UseMemoResult, SessionId })
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), Signal3 (upval), SignalsModule (upval)
		return if UseMemoResult == nil then Signal3 else SignalsModule.createComputed(function(p2)
			-- upvalues: UseMemoResult (upval)
			return {
				session = UseMemoResult,
				sessionId = UseMemoResult.getCasSessionId(),
				events = UseMemoResult.getMergedHistory(p2)
			}
		end)
	end, { UseMemoResult })))
	local CasSessionId = if UseMemoResult == nil then nil else UseMemoResult.getCasSessionId()
	local UseChatOpenTelemetryModuleResult = UseChatOpenTelemetryModule({
		chatOpenId = p1.chatOpenId,
		universeId = UniverseId,
		placeId = PlaceId,
		sessionId = CasSessionId or SessionId,
		manageLifecycle = p1.manageChatOpenTelemetry
	})
	local Events = if UseSignalStateResult.session == UseMemoResult and UseSignalStateResult.sessionId == CasSessionId then UseSignalStateResult.events else {}
	local IsNotSessionIdMatch: boolean = SessionId ~= nil and SessionId ~= "" or UniverseId ~= nil and UniverseId ~= 0
	local Inverted: boolean = NoHydrateHistoryWhen and (UseMemoResult ~= nil and (IsNotSessionIdMatch and not (UseMemoResult.hasLoadedHistory() and #Events > 0)))
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(function()
		-- upvalues: UseMemoResult (copy), SessionId (ref), UniverseId (copy), NoHydrateHistoryWhen (copy), Inverted (copy)
		return {
			session = UseMemoResult,
			sessionId = SessionId,
			universeId = UniverseId,
			hydrateHistoryWhen = NoHydrateHistoryWhen,
			isLoading = Inverted
		}
	end)
	local IsHydrateHistoryWhenMatch: boolean = UseStateResult3.session == UseMemoResult and (UseStateResult3.sessionId == SessionId and UseStateResult3.universeId == UniverseId) and UseStateResult3.hydrateHistoryWhen == NoHydrateHistoryWhen
	local NoIsLoading: boolean = if IsHydrateHistoryWhenMatch then not UseStateResult3.isLoading else not Inverted
	local NoNoIsLoading: boolean = not NoIsLoading or UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(function()
		return nil
	end)
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState(function()
		return nil
	end)
	local UseStateResult6, UseStateResult2_5 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(false)
	local UseRefResult1 = ReactModule.useRef({
		universeId = p1.universeId,
		placeId = p1.placeId,
		sessionId = p1.sessionId
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2_4 (copy)
		UseStateResult2_4(nil)
	end, { UseMemoResult, SessionId })
	local SessionId1 = SessionId
	local NoSessionId: boolean = UseStateResult5 ~= nil and UseStateResult5.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (UseStateResult5.sessionId == SessionId1 or UseStateResult5.sessionId == nil and UseStateResult5.session.getCasSessionId() == SessionId1))
	local UseStateResult7 = if NoSessionId then UseStateResult5 else nil
	local UseStateResult8, UseStateResult2_6 = ReactModule.useState(function()
		return nil
	end)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseRefResult4 = ReactModule.useRef(0)
	local UseRefResult5 = ReactModule.useRef(nil)
	local UseRefResult6 = ReactModule.useRef(nil)
	local UseRefResult7 = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(Current, Session)
		-- upvalues: UseRefResult2 (copy), UseRefResult3 (copy), UseStateResult2_6 (copy)
		assert(Current == nil or Session ~= nil, "Active turns require an owning session")
		UseRefResult2.current = Current
		UseRefResult3.current = if Current == nil then nil else { session = Session, sessionId = Session.getCasSessionId() }
		UseStateResult2_6(Current)
	end, { UseStateResult2_6 })
	local Current = UseRefResult3.current
	local SessionId2 = SessionId
	local NoSessionId1: boolean = Current ~= nil and Current.session == UseMemoResult and (SessionId2 == nil or SessionId2 == "" or (Current.sessionId == SessionId2 or Current.sessionId == nil and Current.session.getCasSessionId() == SessionId2))
	local UseStateResult9 = if NoSessionId1 then UseStateResult8 else nil
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(if UseStateResult9 == nil then Signal else UseStateResult9.getOptimisticLocalTools)
	local UseSignalStateResult11 = SignalsReactModule.useSignalState(if UseStateResult9 == nil then Signal1 else UseStateResult9.getLocalToolActions)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(if UseStateResult9 == nil then Signal2 else UseStateResult9.getSetupErrorKey)
	local FormatByKeyResult = if UseSignalStateResult2 == nil then nil else ChatHostModule.Translator:FormatByKey(UseSignalStateResult2)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseStateResult9 (copy), UseStateResult6 (copy), FormatByKeyResult (copy)
		return if UseStateResult9 == nil and not UseStateResult6 then nil else { setupErrorText = FormatByKeyResult }
	end, { UseStateResult9, UseStateResult6, FormatByKeyResult })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseStateResult4 (copy), SessionPromptMessageFilterModule (upval), ParseSessionStreamModule (upval), Events (copy), UseMemoResult (copy), SessionId (ref), UniverseId (copy), PlaceId (copy), UseSignalStateResult1 (copy), UseMemoResult1 (copy), UseStateResult7 (copy)
		local ShouldOptimisticallyDisplay = UseStateResult4 ~= nil and SessionPromptMessageFilterModule.shouldOptimisticallyDisplay(UseStateResult4.text)
		
		return ParseSessionStreamModule(Events, {
			sessionId = if UseMemoResult == nil then SessionId else UseMemoResult.getCasSessionId() or SessionId,
			universeId = if UseMemoResult == nil then UniverseId else UseMemoResult.universeId,
			placeId = if UseMemoResult == nil then PlaceId else UseMemoResult.placeId,
			optimisticLocalTools = UseSignalStateResult1,
			pendingUserMessage = if ShouldOptimisticallyDisplay and UseStateResult4 ~= nil then UseStateResult4.text else nil,
			pendingUserResourceAttachments = if ShouldOptimisticallyDisplay and UseStateResult4 ~= nil then UseStateResult4.resourceAttachments else nil,
			pendingUserMessageAfterSequenceId = if UseStateResult4 == nil then nil else UseStateResult4.afterSequenceId,
			liveAssistantMessage = UseMemoResult1,
			optimisticCancelledStartSequenceId = if UseStateResult7 == nil then nil else UseStateResult7.startSequenceId
		})
	end, {
		Events, UseMemoResult, SessionId, UniverseId, PlaceId, UseSignalStateResult1,
		UseStateResult4, UseMemoResult1, UseStateResult7
	})
	local Messages = UseMemoResult2.messages
	local HasNextHistoryPageToken: boolean = UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil
	local NoUseMemoResult = UseMemoResult == nil or (not IsNotSessionIdMatch or UseMemoResult.hasLoadedHistory())
	local NoHasNextHistoryPageToken: boolean = NoIsLoading and (NoUseMemoResult and (UseMemoResult == nil or (#Messages > 0 or not HasNextHistoryPageToken))) and not HasNextHistoryPageToken
	local Message = Messages[#Messages]
	local HasUseStateResult = UseStateResult9 ~= nil or (UseStateResult6 or (UseMemoResult2.hasOpenTurn or Message ~= nil and (Message.kind == "assistant_turn" and not Message.isDone)))
	local HasPendingLocalToolResponseModule1 = HasUseStateResult and HasPendingLocalToolResponseModule(UseSignalStateResult1)
	local ActiveTurnState = UseMemoResult2.activeTurnState
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult9 (copy), ActiveTurnState (copy)
		if UseStateResult9 ~= nil and ActiveTurnState ~= nil then
			UseStateResult9.syncFromTurnState(ActiveTurnState)
			
			return
		end
	end, { UseStateResult9, ActiveTurnState })
	local UseChatComposerModuleResult = UseChatComposerModule({
		draftKey = CasSessionId,
		draftStorage = UseChatHostResult.draftStorage,
		projectKey = `{tostring(p1.universeId)}:{tostring(p1.placeId)}`,
		autoFocusComposer = p1.autoFocusComposer,
		focusComposerWhen = p1.focusComposerWhen
	})
	local UseChatScrollModuleResult = UseChatScrollModule(p1.preserveScrollBottomOnResize)
	local UseClockResult = ReactUtilsModule.useClock()
	local UseResult1 = ReactModule.useCallback(function(Callback)
		-- upvalues: UseChatScrollModuleResult (copy), UseMemoResult (copy)
		local function v107()
			-- upvalues: Callback (copy)
			return Callback ~= nil and Callback()
		end
		
		UseChatScrollModuleResult.captureDistanceFromBottom()
		
		if UseMemoResult ~= nil then
			UseMemoResult.requestOlderHistoryWhile(v107, function()
				-- upvalues: UseChatScrollModuleResult (upval)
				return UseChatScrollModuleResult.isNearTopRef.current
			end)
			
			return
		end
	end, { UseMemoResult, UseChatScrollModuleResult })
	local UseResult2 = ReactModule.useCallback(function(Callback)
		-- upvalues: UseMemoResult (copy), UseChatScrollModuleResult (copy), UseResult1 (copy)
		task.delay(0.1, function()
			-- upvalues: Callback (copy), UseMemoResult (upval), UseChatScrollModuleResult (upval), UseResult1 (upval)
			if Callback() or UseMemoResult == nil or UseMemoResult.getNextHistoryPageToken() == nil then return end
			if UseChatScrollModuleResult.isNearTopRef.current then
				UseResult1(Callback)
				
				return
			end
		end)
	end, { UseResult1, UseChatScrollModuleResult, UseMemoResult })
	local UseResult3 = ReactModule.useCallback(function(p2)
		-- upvalues: UseMemoResult (copy), UseResult2 (copy)
		if UseMemoResult ~= nil and UseMemoResult.getNextHistoryPageToken() ~= nil then
			UseResult2(p2)
			
			return
		end
	end, { UseResult2, UseMemoResult })
	local UseRefResult8 = ReactModule.useRef(UseResult3)
	UseRefResult8.current = UseResult3
	ReactModule.useEffect(function()
		-- upvalues: UseChatScrollModuleResult (copy), UseResult1 (copy)
		UseChatScrollModuleResult.setOnScrolledToTop(function()
			-- upvalues: UseResult1 (upval)
			UseResult1(nil)
		end)
		
		return function()
			-- upvalues: UseChatScrollModuleResult (upval)
			UseChatScrollModuleResult.setOnScrolledToTop(nil)
		end
	end, { UseChatScrollModuleResult.setOnScrolledToTop, UseResult1 })
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), SessionId (ref), UseRefResult8 (copy)
		if UseMemoResult == nil then return end
		local CasSessionId = UseMemoResult.getCasSessionId()
		
		if (CasSessionId == nil or CasSessionId == "") and (SessionId ~= nil and SessionId ~= "") then
			CasSessionId = SessionId
		end
		if CasSessionId ~= nil and CasSessionId ~= "" then
			task.spawn(function()
				-- upvalues: UseMemoResult (upval), UseRefResult8 (upval)
				if UseMemoResult.refreshSession(function(): boolean
					return false
				end, true) then
					UseRefResult8.current(function(): boolean
						return false
					end)
				end
			end)
			
			return
		end
	end, { UseMemoResult, SessionId })
	ReactModule.useEffect(function()
		-- upvalues: NoHydrateHistoryWhen (copy), UseMemoResult (copy), SessionId (ref), UniverseId (copy), UseStateResult2_2 (copy), UseRefResult8 (copy), Store (copy), UseRefResult2 (copy), UseRefResult (copy), UseStateResult2 (copy), PlaceId (copy), p1 (copy)
		if not NoHydrateHistoryWhen or UseMemoResult == nil then
			UseStateResult2_2({
				isLoading = false,
				session = UseMemoResult,
				sessionId = SessionId,
				universeId = UniverseId,
				hydrateHistoryWhen = NoHydrateHistoryWhen
			})
			
			return
		end
		local Flag = false
		
		local function _(IsLoading)
			-- upvalues: Flag (ref), UseMemoResult (upval), SessionId (upval), UniverseId (upval), NoHydrateHistoryWhen (upval), UseStateResult2_2 (upval)
			if not Flag then
				UseStateResult2_2({
					session = UseMemoResult,
					sessionId = SessionId,
					universeId = UniverseId,
					hydrateHistoryWhen = NoHydrateHistoryWhen,
					isLoading = IsLoading
				})
				
				return
			end
		end
		
		local Inverted = not (UseMemoResult.hasLoadedHistory() and #UseMemoResult.getMergedHistory(false) > 0)
		
		if not Flag then
			UseStateResult2_2({
				session = UseMemoResult,
				sessionId = SessionId,
				universeId = UniverseId,
				hydrateHistoryWhen = NoHydrateHistoryWhen,
				isLoading = Inverted
			})
		end
		local CasSessionId = SessionId
		
		local function isHydrateCancelled(): boolean
			-- upvalues: Flag (ref), CasSessionId (copy), UseMemoResult (upval)
			return if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId
		end
		
		local function hydrateKnownSession(SessionId1)
			-- upvalues: UseMemoResult (upval), Flag (ref), CasSessionId (copy), UseRefResult8 (upval), isHydrateCancelled (copy), SessionId (upval), UniverseId (upval), NoHydrateHistoryWhen (upval), UseStateResult2_2 (upval)
			UseMemoResult.setCasSessionId(SessionId1)
			
			if UseMemoResult.hasLoadedHistory() and #UseMemoResult.getMergedHistory(false) > 0 then
				if not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) then
					UseRefResult8.current(isHydrateCancelled)
				end
				if not Flag then
					UseStateResult2_2({
						isLoading = false,
						session = UseMemoResult,
						sessionId = SessionId,
						universeId = UniverseId,
						hydrateHistoryWhen = NoHydrateHistoryWhen
					})
					
					return
				end
				return
			else
				if UseMemoResult.refreshSession(isHydrateCancelled, true) and not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) then
					UseRefResult8.current(isHydrateCancelled)
				end
				if not Flag then
					UseStateResult2_2({
						isLoading = false,
						session = UseMemoResult,
						sessionId = SessionId,
						universeId = UniverseId,
						hydrateHistoryWhen = NoHydrateHistoryWhen
					})
					
					return
				end
			end
		end
		
		task.spawn(function()
			-- upvalues: SessionId (upval), hydrateKnownSession (copy), UniverseId (upval), UseMemoResult (upval), Flag (ref), NoHydrateHistoryWhen (upval), UseStateResult2_2 (upval), Store (upval), CasSessionId (copy), UseRefResult2 (upval), UseRefResult (upval), UseStateResult2 (upval), PlaceId (upval), p1 (upval)
			if SessionId ~= nil and SessionId ~= "" then
				hydrateKnownSession(SessionId)
				
				return
			end
			if UniverseId ~= nil and UniverseId ~= 0 and (not UseMemoResult.hasLoadedHistory() or #UseMemoResult.getMergedHistory(false) <= 0) then
				local SessionFindByUniverseResult = Store.sessionFindByUniverse({ sort = "desc", universeId = UniverseId })
				while SessionFindByUniverseResult.state(false).status == "pending" and not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) do
					task.wait()
				end
				if not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) and SessionFindByUniverseResult.state(false).status == "succeeded" then
					local Result = SessionFindByUniverseResult.state(false).result
					local Sessions = if Result == nil then nil else Result.sessions
					local Session = if typeof(Sessions) == "table" then Sessions[1] else nil
					local SessionId1 = if typeof(Session) == "table" then Session.sessionId else nil
					
					if typeof(SessionId1) == "string" and SessionId1 ~= "" then
						local CasSessionId1 = UseMemoResult.getCasSessionId()
						
						if not (if Flag then true else CasSessionId ~= nil and CasSessionId ~= "" and UseMemoResult.getCasSessionId() ~= CasSessionId) and UseRefResult2.current == nil and not UseRefResult.current and (CasSessionId1 == nil or CasSessionId1 == SessionId1) then
							UseStateResult2({
								universeId = UniverseId,
								placeId = PlaceId,
								sessionId = SessionId1
							})
							
							if p1.onSessionDiscovered ~= nil then
								p1.onSessionDiscovered(SessionId1)
							end
							return
						elseif not Flag then
							UseStateResult2_2({
								isLoading = false,
								session = UseMemoResult,
								sessionId = SessionId,
								universeId = UniverseId,
								hydrateHistoryWhen = NoHydrateHistoryWhen
							})
							
							return
						else
							return
						end
					else
						UseMemoResult.markHistoryLoaded()
						
						if not Flag then
							UseStateResult2_2({
								isLoading = false,
								session = UseMemoResult,
								sessionId = SessionId,
								universeId = UniverseId,
								hydrateHistoryWhen = NoHydrateHistoryWhen
							})
							
							return
						end
						return
					end
				elseif not Flag then
					UseStateResult2_2({
						isLoading = false,
						session = UseMemoResult,
						sessionId = SessionId,
						universeId = UniverseId,
						hydrateHistoryWhen = NoHydrateHistoryWhen
					})
					
					return
				else
					return
				end
			elseif not Flag then
				UseStateResult2_2({
					isLoading = false,
					session = UseMemoResult,
					sessionId = SessionId,
					universeId = UniverseId,
					hydrateHistoryWhen = NoHydrateHistoryWhen
				})
				
				return
			else
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, {
		UseMemoResult, SessionId, UniverseId, PlaceId, Store, NoHydrateHistoryWhen,
		p1.onSessionDiscovered
	})
	ReactModule.useEffect(function()
		-- upvalues: NoHydrateHistoryWhen (copy), UseChatScrollModuleResult (copy)
		if NoHydrateHistoryWhen then
			UseChatScrollModuleResult.lockToBottom()
			
			return
		end
	end, {
		NoHydrateHistoryWhen,
		UseMemoResult,
		SessionId,
		UseChatScrollModuleResult
	})
	local UseResult5 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult4 (copy), UseRefResult3 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult2 (copy), UseChatComposerModuleResult (copy), CreateAssistantTurnModule (upval), translate (upval)
		return function(p2, p3)
			-- upvalues: UseRefResult4 (upval), Current (copy), UseRefResult3 (upval), UseMemoResult (upval), SessionId (upval), UseRefResult2 (upval), UseChatComposerModuleResult (upval), CreateAssistantTurnModule (upval), translate (upval)
			if UseRefResult4.current == Current then
				local Current1 = UseRefResult3.current
				local SessionId1 = SessionId
				
				if Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1)) then
					local HasNextEntry = false
					local Current2 = UseRefResult2.current
					
					if Current2 ~= nil then
						HasNextEntry = next(Current2.getLocalToolActions(false).onAnswerSelectedByToolCallId) ~= nil
					end
					if p2 ~= nil and UseChatComposerModuleResult.composerTextRef.current == "" and not HasNextEntry then
						UseChatComposerModuleResult.setComposerText(p2)
					end
					UseChatComposerModuleResult.setComposerErrorText(translate((CreateAssistantTurnModule.getToolResultFailureErrorKey(p3))))
					
					return
				end
			end
		end
	end, {
		UseMemoResult,
		SessionId,
		UseChatComposerModuleResult.setComposerText,
		UseChatComposerModuleResult.setComposerErrorText,
		translate
	})
	local UseResult6 = ReactModule.useCallback(function(Current, p2, p3, p4, p5)
		-- upvalues: UseRefResult4 (copy), UseResult (copy), UseRefResult6 (copy), UseRefResult5 (copy), UseStateResult2_3 (copy), p1 (copy), UseChatComposerModuleResult (copy), CreateAssistantTurnModule (upval), translate (upval), UseChatScrollModuleResult (copy)
		if UseRefResult4.current ~= Current then return end
		UseResult(nil, nil)
		UseRefResult6.current = nil
		UseRefResult5.current = nil
		UseStateResult2_3(nil)
		
		if p2 == nil then
			UseChatScrollModuleResult.scrollToBottomAfterSend()
			local CasSessionId = p5.getCasSessionId()
			
			if CasSessionId ~= nil and CasSessionId ~= "" then
				task.spawn(function()
					-- upvalues: p5 (copy), UseRefResult4 (upval), Current (copy)
					p5.refreshSession(function(): boolean
						-- upvalues: UseRefResult4 (upval), Current (upval)
						return UseRefResult4.current ~= Current
					end)
				end)
			end
			return
		else
			if p1.onPromptFailure ~= nil then
				p1.onPromptFailure(p2.errorCode, p2.outOfCreditsReason)
			end
			if p4 ~= nil and #UseChatComposerModuleResult.composerResourceAttachmentsRef.current == 0 then
				UseChatComposerModuleResult.setComposerResourceAttachments(p4)
			end
			if p3 ~= nil then
				if UseChatComposerModuleResult.composerTextRef.current == "" then
					UseChatComposerModuleResult.setComposerText(p3)
				end
				UseChatComposerModuleResult.setComposerErrorText(translate((CreateAssistantTurnModule.getPromptFailureErrorKey(p2))))
			end
			task.spawn(function()
				-- upvalues: p5 (copy), UseRefResult4 (upval), Current (copy)
				p5.refreshSession(function(): boolean
					-- upvalues: UseRefResult4 (upval), Current (upval)
					return UseRefResult4.current ~= Current
				end)
			end)
		end
	end, {
		p1.onPromptFailure, UseChatComposerModuleResult.setComposerResourceAttachments,
		UseChatComposerModuleResult.setComposerText,
		UseChatComposerModuleResult.setComposerErrorText, translate,
		UseChatScrollModuleResult, UseResult, UseStateResult2_3
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy), UseRefResult3 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult4 (copy), UseRefResult5 (copy), CreateAssistantTurnModule (upval), UseChatHostResult (copy), UseResult6 (copy), UseResult5 (copy), UseResult (copy), UseChatScrollModuleResult (copy), UseStateResult7 (copy), CancelledTurnResumeModule (upval), UseMemoResult2 (copy), UseStateResult2_4 (copy), UseStateResult9 (copy), Store (copy)
		if UseRefResult2.current ~= nil then
			local Current = UseRefResult3.current
			local SessionId1 = SessionId
			
			if Current ~= nil and Current.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current.sessionId == SessionId1 or Current.sessionId == nil and Current.session.getCasSessionId() == SessionId1)) then return end
		end
		if UseMemoResult == nil then return end
		local CasSessionId = UseMemoResult.getCasSessionId()
		local Text = nil
		
		if typeof(CasSessionId) == "string" and CasSessionId ~= "" then
			Text = CasSessionId
		else
			local UniverseId = UseMemoResult.universeId
			local PlaceId = UseMemoResult.placeId
			Text = if UniverseId == nil or PlaceId == nil then nil else `{UniverseId}:{PlaceId}`
		end
		if Text == nil then return end
		local function attachResumedTurn(ActiveTurnHandle, Current: number)
			-- upvalues: UseRefResult4 (upval), UseRefResult5 (upval), CreateAssistantTurnModule (upval), UseChatHostResult (upval), UseMemoResult (upval), UseResult6 (upval), UseResult5 (upval), UseResult (upval), UseChatScrollModuleResult (upval)
			UseRefResult4.current += 1
			local Current1 = UseRefResult4.current
			UseRefResult5.current = Current
			local ResumedAssistantTurn = CreateAssistantTurnModule.createResumedAssistantTurn(UseChatHostResult, UseMemoResult, ActiveTurnHandle, {
				onTerminal = function(p2)
					-- upvalues: UseResult6 (upval), Current1 (copy), UseMemoResult (upval)
					UseResult6(Current1, p2, nil, nil, UseMemoResult)
				end,
				onToolResultFailure = UseResult5(Current1)
			}, if Current == nil then nil else Current - 1)
			UseResult(ResumedAssistantTurn, UseMemoResult)
			ResumedAssistantTurn.start()
			UseChatScrollModuleResult.scrollToBottomUnconditionally()
		end
		
		local UseStateResult = UseStateResult7
		
		if UseStateResult ~= nil and CancelledTurnResumeModule.isCancelConfirmed(UseStateResult, UseMemoResult2) then
			UseStateResult2_4(nil)
			UseStateResult = nil
		end
		local NoIsDone: boolean = UseMemoResult2.activeTurnState ~= nil and (UseMemoResult2.activeTurnItemIndex ~= nil and not UseMemoResult2.activeTurnState.isDone)
		local NoIsDone1: boolean = not NoIsDone and (UseMemoResult2.openTurnState ~= nil and not UseMemoResult2.openTurnState.isDone)
		
		if NoIsDone or NoIsDone1 then
			local ActiveTurnState = if NoIsDone then UseMemoResult2.activeTurnState else UseMemoResult2.openTurnState
			local ActiveTurnStartSequenceId = if NoIsDone then UseMemoResult2.activeTurnStartSequenceId else UseMemoResult2.openTurnStartSequenceId
			local ActiveTurnSequenceIds = if NoIsDone then UseMemoResult2.activeTurnSequenceIds else UseMemoResult2.openTurnSequenceIds
			
			if UseStateResult ~= nil then
				local StartSequenceId = UseStateResult.startSequenceId
				local BaselineSequenceId = UseStateResult.baselineSequenceId
				
				if if StartSequenceId == nil then if BaselineSequenceId == nil or ActiveTurnStartSequenceId == nil then ActiveTurnStartSequenceId == nil else ActiveTurnStartSequenceId <= BaselineSequenceId else ActiveTurnStartSequenceId == StartSequenceId then return end
				UseStateResult2_4(nil)
			end
			if UseRefResult5.current == ActiveTurnStartSequenceId and UseStateResult9 ~= nil then return end
			local ResumeTurnFromHistoryResult = Store.resumeTurnFromHistory(Text, ActiveTurnState, ActiveTurnSequenceIds)
			
			if ResumeTurnFromHistoryResult ~= nil then
				attachResumedTurn(ResumeTurnFromHistoryResult, ActiveTurnStartSequenceId)
			end
			return
		else
			UseRefResult5.current = nil
			
			if UseStateResult ~= nil then return end
			local ActiveTurnHandle = Store.getActiveTurnHandle(Text)
			local StateResult = if ActiveTurnHandle == nil then nil else ActiveTurnHandle.state(false)
			
			if ActiveTurnHandle ~= nil and StateResult ~= nil and not StateResult.isDone then
				attachResumedTurn(ActiveTurnHandle, nil)
			end
		end
	end, {
		UseChatHostResult, UseMemoResult2, UseMemoResult, SessionId, Store,
		UseStateResult9, UseResult6, UseChatScrollModuleResult, UseResult,
		UseStateResult7, UseResult5
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult1 (copy), p1 (copy), UseStateResult1 (copy), UseStateResult2_1 (copy), UseRefResult (copy), UseRefResult4 (copy), UseStateResult2_5 (copy), UseStateResult2_3 (copy), UseStateResult2_4 (copy), UseStateResult8 (copy), UseRefResult3 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult5 (copy), UseRefResult6 (copy), UseResult (copy)
		local Current = UseRefResult1.current
		
		if Current.universeId ~= p1.universeId or (Current.placeId ~= p1.placeId or Current.sessionId ~= p1.sessionId) then
			local function _(p2, p3): boolean
				return p2 ~= nil and (p2 ~= "" and p2 ~= p3)
			end
			
			local UniverseId = Current.universeId
			local UniverseId1 = p1.universeId
			local IsNotUniverseIdMatch: boolean = UniverseId ~= nil and (UniverseId ~= "" and UniverseId ~= UniverseId1)
			
			if not IsNotUniverseIdMatch then
				local PlaceId = Current.placeId
				local PlaceId1 = p1.placeId
				IsNotUniverseIdMatch = PlaceId ~= nil and (PlaceId ~= "" and PlaceId ~= PlaceId1)
				
				if not IsNotUniverseIdMatch then
					local SessionId1 = Current.sessionId
					local SessionId2 = p1.sessionId
					IsNotUniverseIdMatch = SessionId1 ~= nil and (SessionId1 ~= "" and SessionId1 ~= SessionId2)
				end
			end
			UseRefResult1.current = {
				universeId = p1.universeId,
				placeId = p1.placeId,
				sessionId = p1.sessionId
			}
			
			if UseStateResult1 ~= nil then
				UseStateResult2_1(nil)
			end
			if IsNotUniverseIdMatch and UseRefResult.current then
				UseRefResult4.current += 1
				UseRefResult.current = false
				UseStateResult2_5(false)
				UseStateResult2_3(nil)
				UseStateResult2_4(nil)
			end
		end
		if UseStateResult8 ~= nil then
			local Current1 = UseRefResult3.current
			local SessionId3 = SessionId
			
			if Current1 == nil or Current1.session ~= UseMemoResult or SessionId3 ~= nil and SessionId3 ~= "" and (Current1.sessionId ~= SessionId3 and (Current1.sessionId ~= nil or Current1.session.getCasSessionId() ~= SessionId3)) then
				UseRefResult4.current += 1
				UseRefResult5.current = nil
				UseStateResult8.detach()
				
				if UseRefResult6.current ~= nil then
					UseRefResult6.current = nil
					UseRefResult6.current()
				end
				UseResult(nil, nil)
				UseStateResult2_3(nil)
				UseStateResult2_4(nil)
				
				return
			end
		end
	end, {
		p1.universeId, p1.placeId, p1.sessionId, UseStateResult1, UseMemoResult,
		SessionId, UseStateResult8, UseResult
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult4 (copy), UseRefResult (copy), UseRefResult2 (copy), UseRefResult3 (copy), UseRefResult6 (copy)
		return function()
			-- upvalues: UseRefResult4 (upval), UseRefResult (upval), UseRefResult2 (upval), UseRefResult3 (upval), UseRefResult6 (upval)
			UseRefResult4.current += 1
			UseRefResult.current = false
			local Current = UseRefResult2.current
			
			if Current ~= nil then
				UseRefResult2.current = nil
				UseRefResult3.current = nil
				Current.detach()
			end
			if UseRefResult6.current ~= nil then
				UseRefResult6.current = nil
				UseRefResult6.current()
			end
		end
	end, {})
	local UseResult7 = ReactModule.useCallback(function(p2, Text, p3, p4, Current, AfterSequenceId, Callback, p5)
		-- upvalues: UseStateResult2_3 (copy), CreateAssistantTurnModule (upval), UseChatHostResult (copy), UseResult6 (copy), UseResult5 (copy), UseRefResult7 (copy), UseChatComposerModuleResult (copy), SessionId (ref), UseRefResult6 (copy), UseResult (copy), UseChatScrollModuleResult (copy)
		local Flag = false
		
		local function _(p6)
			-- upvalues: Flag (ref), p5 (copy)
			if Flag or p5 == nil then return end
			Flag = true
			
			if p6 == "terminal" then
				if p5.onTerminal ~= nil then
					p5.onTerminal()
					
					return
				end
			elseif p5.onDetach ~= nil then
				p5.onDetach()
				
				return
			else
				if p5.onTerminal ~= nil then
					p5.onTerminal()
				end
			end
		end
		
		UseStateResult2_3({
			text = Text,
			resourceAttachments = if #p4 > 0 then p4 else nil,
			afterSequenceId = AfterSequenceId
		})
		local LiveAssistantTurn = CreateAssistantTurnModule.createLiveAssistantTurn(UseChatHostResult, p2, p3, {
			onTerminal = function(p6)
				-- upvalues: UseResult6 (upval), Current (copy), Text (copy), p4 (copy), p2 (copy), Flag (ref), p5 (copy)
				UseResult6(Current, p6, Text, p4, p2)
				
				if not Flag then
					if p5 == nil then return end
					Flag = true
					
					if p5.onTerminal ~= nil then
						p5.onTerminal()
					end
				end
			end,
			onToolResultFailure = UseResult5(Current),
			onReceived = function(_)
				-- upvalues: UseRefResult7 (upval), Current (copy), UseChatComposerModuleResult (upval), Text (copy), p2 (copy), SessionId (upval)
				UseRefResult7.current = Current
				UseChatComposerModuleResult.clearSentDraft(Text, p2.getCasSessionId() or SessionId)
			end,
			onAccepted = if Callback == nil then nil else function()
				-- upvalues: UseChatComposerModuleResult (upval), Text (copy), p2 (copy), SessionId (upval), Callback (copy)
				UseChatComposerModuleResult.clearSentDraft(Text, p2.getCasSessionId() or SessionId)
				Callback(p2.getCasSessionId())
			end
		}, if p5 == nil then nil else {
			sendConfiguration = p5.sendConfiguration,
			expectedSessionId = p5.expectedSessionId,
			isCancelled = p5.isCancelled
		})
		UseRefResult6.current = if p5 == nil then nil else function()
			-- upvalues: Flag (ref), p5 (copy)
			if not Flag then
				if p5 == nil then return end
				Flag = true
				
				if p5.onDetach ~= nil then
					p5.onDetach()
					
					return
				end
				if p5.onTerminal ~= nil then
					p5.onTerminal()
				end
			end
		end
		UseResult(LiveAssistantTurn, p2)
		UseChatScrollModuleResult.scrollToBottomAfterSend()
		LiveAssistantTurn.start()
	end, {
		UseChatHostResult, SessionId, UseResult6, UseResult5,
		UseChatComposerModuleResult.clearSentDraft, UseResult,
		UseChatScrollModuleResult
	})
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult11 (copy), UseChatComposerModuleResult (copy)
		local OnAnswerSelectedByToolCallId = {}
		
		for i, value in UseSignalStateResult11.onAnswerSelectedByToolCallId do
			OnAnswerSelectedByToolCallId[i] = function(p2, p3, p4)
				-- upvalues: UseChatComposerModuleResult (upval), value (copy)
				UseChatComposerModuleResult.setComposerErrorText(nil)
				value(p2, p3, p4)
			end
		end
		local OnAnswerConfirmedByToolCallId = {}
		
		for i1, value1 in UseSignalStateResult11.onAnswerConfirmedByToolCallId do
			OnAnswerConfirmedByToolCallId[i1] = function()
				-- upvalues: UseChatComposerModuleResult (upval), value1 (copy)
				UseChatComposerModuleResult.setComposerErrorText(nil)
				value1()
			end
		end
		local OnAnswerBackByToolCallId = nil
		
		if UseSignalStateResult11.onAnswerBackByToolCallId ~= nil then
			local t = {}
			
			for i2, value2 in UseSignalStateResult11.onAnswerBackByToolCallId do
				t[i2] = function()
					-- upvalues: UseChatComposerModuleResult (upval), value2 (copy)
					UseChatComposerModuleResult.setComposerErrorText(nil)
					value2()
				end
			end
			OnAnswerBackByToolCallId = t
		end
		return {
			onAnswerSelectedByToolCallId = OnAnswerSelectedByToolCallId,
			onAnswerConfirmedByToolCallId = OnAnswerConfirmedByToolCallId,
			onAnswerBackByToolCallId = OnAnswerBackByToolCallId,
			onPlanAcceptedByToolCallId = UseSignalStateResult11.onPlanAcceptedByToolCallId
		}
	end, {
		UseSignalStateResult11,
		UseChatComposerModuleResult.setComposerErrorText
	})
	
	return {
		session = UseMemoResult,
		currentSessionId = CasSessionId,
		chatOpenId = UseChatOpenTelemetryModuleResult,
		messages = Messages,
		localToolActions = UseMemoResult3,
		answerForm = ReactModule.useMemo(function()
			-- upvalues: GetActiveAnswerFormModule (upval), ActiveTurnState (copy), UseSignalStateResult1 (copy), UseMemoResult3 (copy)
			return GetActiveAnswerFormModule(ActiveTurnState, UseSignalStateResult1, UseMemoResult3)
		end, { ActiveTurnState, UseSignalStateResult1, UseMemoResult3 }),
		submitAnswerText = ReactModule.useCallback(function(p2, p3, p4)
			-- upvalues: UseRefResult2 (copy), UseRefResult3 (copy), UseMemoResult (copy), SessionId (ref), UseChatComposerModuleResult (copy)
			local Current = UseRefResult2.current
			
			if Current ~= nil then
				local Current1 = UseRefResult3.current
				local SessionId1 = SessionId
				
				if Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1)) then
					UseChatComposerModuleResult.setComposerErrorText(nil)
					
					return Current.trySubmitAnswerText(p2, p3, p4)
				end
			end
			return false
		end, {
			UseMemoResult,
			SessionId,
			UseChatComposerModuleResult.setComposerErrorText
		}),
		composerText = UseChatComposerModuleResult.composerText,
		composerErrorText = UseChatComposerModuleResult.composerErrorText,
		setComposerText = UseChatComposerModuleResult.setComposerText,
		setPrefilledComposerText = UseChatComposerModuleResult.setPrefilledComposerText,
		composerResourceAttachments = UseChatComposerModuleResult.composerResourceAttachments,
		findComposerResourceAttachmentIndexByUri = UseChatComposerModuleResult.findComposerResourceAttachmentIndexByUri,
		addComposerResourceAttachment = UseChatComposerModuleResult.addComposerResourceAttachment,
		removeComposerResourceAttachmentAtIndex = UseChatComposerModuleResult.removeComposerResourceAttachmentAtIndex,
		clearComposerResourceAttachments = UseChatComposerModuleResult.clearComposerResourceAttachments,
		isComposerSendBlocked = UseStateResult6 or UseChatComposerModuleResult.composerErrorText ~= nil and not UseChatComposerModuleResult.isRetryableComposerError,
		isAssistantResponding = HasUseStateResult,
		canStopAssistantResponse = UseStateResult9 ~= nil or UseStateResult6,
		canSendWhileResponding = HasPendingLocalToolResponseModule1,
		sendMessage = ReactModule.useCallback(function(p2): boolean
			-- upvalues: NoSendMessageWhen (copy), UseStateResult6 (copy), UseChatComposerModuleResult (copy), UseRefResult3 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult2 (copy), HasUseStateResult (copy), UseChatScrollModuleResult (copy), UseChatHostResult (copy), UseRefResult4 (copy), UseMemoResult2 (copy), UseStateResult2_4 (copy), buildPromptPayload (upval), UseResult7 (copy), UseChatOpenTelemetryModuleResult (copy), CASDataHydrationModule (upval), UniverseId (copy), UseRefResult (copy), UseStateResult2_5 (copy), UseStateResult2_3 (copy), PlaceId (copy), ChatStringKeys (upval), ChatHostModule (upval), ChatConstantsModule (upval), translate (upval), p1 (copy), UseStateResult2_1 (copy)
			if not NoSendMessageWhen or UseStateResult6 then
				return false
			end
			local Replaced = string.gsub(UseChatComposerModuleResult.composerTextRef.current, "^%s*(.-)%s*$", "%1")
			local Current = UseChatComposerModuleResult.composerResourceAttachmentsRef.current
			
			if Replaced == "" then
				UseChatComposerModuleResult.setComposerText("")
				
				return false
			end
			local Current1 = UseRefResult3.current
			local SessionId1 = SessionId
			local NoSessionId: boolean = Current1 ~= nil and Current1.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current1.sessionId == SessionId1 or Current1.sessionId == nil and Current1.session.getCasSessionId() == SessionId1))
			local Current2 = if NoSessionId then UseRefResult2.current else nil
			
			if HasUseStateResult then
				if #Current > 0 then
					return false
				end
				if Current2 == nil or not Current2.trySubmitComposerText(Replaced) then
					return false
				end
				UseChatComposerModuleResult.setComposerText("")
				
				if UseChatComposerModuleResult.textBoxRef.current ~= nil then
					UseChatComposerModuleResult.textBoxRef.current.releaseFocus()
				end
				UseChatScrollModuleResult.scrollToBottomAfterSend()
				
				return true
			else
				if UseMemoResult == nil and UseChatHostResult.prepareSend == nil then
					return false
				end
				UseChatScrollModuleResult.captureStickToBottomForSend()
				UseRefResult4.current += 1
				local Current3 = UseRefResult4.current
				local LatestSequenceId = UseMemoResult2.latestSequenceId
				UseStateResult2_4(nil)
				UseChatComposerModuleResult.flushDraft(Replaced)
				UseChatComposerModuleResult.updateComposerTextWithoutPersist("")
				UseChatComposerModuleResult.setComposerResourceAttachments({})
				
				if UseChatComposerModuleResult.textBoxRef.current ~= nil then
					UseChatComposerModuleResult.textBoxRef.current.releaseFocus()
				end
				local PromptPayload = buildPromptPayload(Replaced, Current)
				
				if UseChatHostResult.prepareSend == nil then
					UseResult7(UseMemoResult, Replaced, PromptPayload, Current, Current3, LatestSequenceId, p2, nil)
					
					return true
				else
					local PrepareSend = UseChatHostResult.prepareSend
					local ClockTime = os.clock()
					local UseChatOpenTelemetryModuleResult1 = UseChatOpenTelemetryModuleResult or CASDataHydrationModule.chatOpenTelemetry.getChatOpenIdForUniverse(UniverseId)
					UseRefResult.current = true
					UseStateResult2_5(true)
					UseStateResult2_3({
						text = Replaced,
						resourceAttachments = if #Current > 0 then Current else nil,
						afterSequenceId = LatestSequenceId
					})
					task.spawn(function()
						-- upvalues: PrepareSend (copy), UseMemoResult (upval), UniverseId (upval), PlaceId (upval), SessionId (upval), Replaced (copy), PromptPayload (copy), UseRefResult4 (upval), Current3 (copy), UseRefResult (upval), UseStateResult2_5 (upval), UseStateResult2_3 (upval), UseChatComposerModuleResult (upval), Current (copy), ChatStringKeys (upval), ChatHostModule (upval), ClockTime (copy), UseChatHostResult (upval), UseChatOpenTelemetryModuleResult1 (copy), ChatConstantsModule (upval), translate (upval), p1 (upval), UseStateResult2_1 (upval), UseResult7 (upval), LatestSequenceId (copy), p2 (copy)
						local Success, Result, Result3 = pcall(PrepareSend, {
							session = UseMemoResult,
							universeId = UniverseId,
							placeId = PlaceId,
							sessionId = SessionId,
							text = Replaced,
							prompt = PromptPayload
						})
						
						if UseRefResult4.current == Current3 then
							if Success and Result ~= nil then
								UseRefResult.current = false
								UseStateResult2_5(false)
								
								if UseMemoResult == nil then
									UseStateResult2_1(Result.session)
								end
								UseResult7(Result.session, Replaced, PromptPayload, Current, Current3, LatestSequenceId, p2, Result)
								
								return
							else
								UseRefResult.current = false
								UseStateResult2_5(false)
								UseStateResult2_3(nil)
								
								if UseChatComposerModuleResult.composerTextRef.current == "" then
									UseChatComposerModuleResult.setComposerText(Replaced)
								end
								if #UseChatComposerModuleResult.composerResourceAttachmentsRef.current == 0 then
									UseChatComposerModuleResult.setComposerResourceAttachments(Current)
								end
								local ErrorKey = if Success and Result3 ~= nil and Result3.errorKey ~= nil then Result3.errorKey else ChatStringKeys.CHAT_DEFAULT_FAILURE
								local Observer = ChatHostModule.chatTelemetry.getObserver()
								local Largest = math.max(0, (math.round((os.clock() - ClockTime) * 1000)))
								local config = {
									application = UseChatHostResult.application,
									universeId = UniverseId,
									placeId = PlaceId,
									sessionId = SessionId,
									chatOpenId = UseChatOpenTelemetryModuleResult1
								}
								local config1 = {
									isContentPolicy = false,
									errorCode = if Success and Result3 ~= nil then Result3.errorCode else nil,
									outOfCreditsReason = if Success and Result3 ~= nil then Result3.outOfCreditsReason else nil,
									setupStage = if Success and Result3 ~= nil then Result3.setupStage else nil,
									requestFailure = if Success and Result3 ~= nil then Result3.requestFailure else nil,
									errorCopyKey = ErrorKey
								}
								local config2 = {
									receivedResponse = "false",
									elapsedMs = tostring(Largest),
									stalled = tostring(ChatConstantsModule.PROMPT_STALL_SECONDS * 1000 <= Largest)
								}
								
								if Observer.onPromptStart ~= nil then
									Observer.onPromptStart(config)
								end
								if Observer.onPromptFailed ~= nil then
									Observer.onPromptFailed(config, config1, config2)
								end
								if Success and Result3 ~= nil and Result3.retryable then
									UseChatComposerModuleResult.setRetryableComposerErrorText(translate(ErrorKey))
								else
									UseChatComposerModuleResult.setComposerErrorText(translate(ErrorKey))
								end
								if Success and Result3 ~= nil and p1.onPromptFailure ~= nil then
									p1.onPromptFailure(Result3.errorCode, Result3.outOfCreditsReason)
								end
								return
							end
						elseif Success and Result ~= nil then
							if Result.onDetach ~= nil then
								Result.onDetach()
								
								return
							end
							if Result.onTerminal ~= nil then
								Result.onTerminal()
							end
						end
					end)
					
					return true
				end
			end
		end, {
			NoSendMessageWhen, UseStateResult6, UseChatComposerModuleResult, UseMemoResult,
			SessionId, UniverseId, PlaceId, HasUseStateResult,
			UseChatHostResult.application, UseChatHostResult.prepareSend,
			UseChatOpenTelemetryModuleResult, UseChatScrollModuleResult,
			UseMemoResult2.latestSequenceId, UseResult7, translate, p1.onPromptFailure
		}),
		stopAssistantResponse = ReactModule.useCallback(function()
			-- upvalues: UseStateResult6 (copy), UseRefResult (copy), UseRefResult4 (copy), UseStateResult2_5 (copy), UseStateResult4 (copy), UseChatComposerModuleResult (copy), UseStateResult2_3 (copy), UseRefResult3 (copy), UseMemoResult (copy), SessionId (ref), UseRefResult2 (copy), UseResult (copy), UseRefResult6 (copy), UseRefResult5 (copy), UseRefResult7 (copy), UseMemoResult2 (copy), UseStateResult2_4 (copy)
			if UseStateResult6 or UseRefResult.current then
				UseRefResult4.current += 1
				UseRefResult.current = false
				UseStateResult2_5(false)
				
				if UseStateResult4 ~= nil and UseChatComposerModuleResult.composerTextRef.current == "" and #UseChatComposerModuleResult.composerResourceAttachmentsRef.current == 0 then
					UseChatComposerModuleResult.setComposerText(UseStateResult4.text)
					
					if UseStateResult4.resourceAttachments ~= nil then
						UseChatComposerModuleResult.setComposerResourceAttachments(UseStateResult4.resourceAttachments)
					end
				end
				UseStateResult2_3(nil)
				
				return
			else
				local Current = UseRefResult3.current
				local SessionId1 = SessionId
				local NoSessionId: boolean = Current ~= nil and Current.session == UseMemoResult and (SessionId1 == nil or SessionId1 == "" or (Current.sessionId == SessionId1 or Current.sessionId == nil and Current.session.getCasSessionId() == SessionId1))
				local Current1 = if NoSessionId then UseRefResult2.current else nil
				
				if Current1 == nil then return end
				local Current11 = UseRefResult4.current
				UseRefResult4.current += 1
				
				if Current1.reportUserStop ~= nil then
					Current1.reportUserStop()
				end
				Current1.stop()
				UseResult(nil, nil)
				
				if UseRefResult6.current ~= nil then
					UseRefResult6.current = nil
					UseRefResult6.current()
				end
				UseRefResult5.current = nil
				
				if UseRefResult7.current ~= Current11 and UseStateResult4 ~= nil and UseChatComposerModuleResult.composerTextRef.current == "" and UseMemoResult2.isAwaitingUserMessageEcho then
					UseChatComposerModuleResult.setComposerText(UseStateResult4.text)
					
					if UseStateResult4.resourceAttachments ~= nil and #UseChatComposerModuleResult.composerResourceAttachmentsRef.current == 0 then
						UseChatComposerModuleResult.setComposerResourceAttachments(UseStateResult4.resourceAttachments)
					end
				end
				UseStateResult2_3(nil)
				
				if UseMemoResult ~= nil then
					UseStateResult2_4({
						session = UseMemoResult,
						sessionId = UseMemoResult.getCasSessionId(),
						startSequenceId = UseMemoResult2.activeTurnStartSequenceId or UseMemoResult2.openTurnStartSequenceId,
						baselineSequenceId = UseMemoResult2.latestSequenceId
					})
				end
			end
		end, {
			UseStateResult6, UseStateResult4, UseChatComposerModuleResult, UseMemoResult,
			SessionId, UseMemoResult2.isAwaitingUserMessageEcho,
			UseMemoResult2.activeTurnStartSequenceId,
			UseMemoResult2.openTurnStartSequenceId, UseMemoResult2.latestSequenceId,
			UseResult
		}),
		refreshSession = UseResult4,
		setScrollingFrame = UseChatScrollModuleResult.setScrollingFrame,
		anchorScrollToInstance = UseChatScrollModuleResult.anchorToInstance,
		textBoxRef = UseChatComposerModuleResult.textBoxRef,
		clockBinding = UseClockResult,
		hasPublishedTurn = UseMemoResult2.includesPublishTool,
		subagentTaskState = UseMemoResult2.subagentTaskState,
		isHistoryHydrationComplete = NoIsLoading,
		isHistoryLoading = NoNoIsLoading,
		isHistoryExhausted = NoHasNextHistoryPageToken,
		latestSequenceId = UseMemoResult2.latestSequenceId
	}
end