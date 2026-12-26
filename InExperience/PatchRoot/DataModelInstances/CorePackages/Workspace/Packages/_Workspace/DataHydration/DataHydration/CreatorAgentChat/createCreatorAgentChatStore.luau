-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 22.6ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local SignalsModule = require(Parent.Signals)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsUtilsModule = require(Parent.SignalsUtils)
local FFlagBuildAgentAdCampaignCardModule = require(script.Parent.FFlagBuildAgentAdCampaignCard)
local FFlagBuildExperiencePromptQueueModule = require(script.Parent.FFlagBuildExperiencePromptQueue)
local FFlagBuildExperienceGameListLiveHeaderModule = require(script.Parent.FFlagBuildExperienceGameListLiveHeader)
local FFlagBuildAgentAdCampaignToolCallStatusFallback = require(Parent.SharedFlags).FFlagBuildAgentAdCampaignToolCallStatusFallback
local DecodeAdCampaignToolCallStatusResultModule = if FFlagBuildAgentAdCampaignToolCallStatusFallback then require(script.Parent.decodeAdCampaignToolCallStatusResult) else nil
local AcpProtocolModule = require(script.Parent.Acp.AcpProtocol)
local ClassifyRequestFailureModule = require(script.Parent.classifyRequestFailure)
local HistoryIngestModule = require(script.Parent.CasStore.historyIngest)
local IngestFrameHandlerModule = require(script.Parent.CasStore.ingestFrameHandler)
local SessionRegistryModule = require(script.Parent.CasStore.sessionRegistry)
local ConstantsModule = require(script.Parent.ChatSession.constants)
local CreateTurnHandleModule = require(script.Parent.createTurnHandle)
local ExperimentOverrideModule = require(script.Parent.experimentOverride)
local OnTerminalModule = require(script.Parent.onTerminal)
local RpcDecoderModule = require(script.Parent.rpcDecoder)
local GetFundingErrorModule = require(script.Parent.getFundingError)
local _ = require(script.Parent.types)
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)
local FFlagDataHydrationAccountReset = SharedFlagsModule.FFlagDataHydrationAccountReset
local FFlagBuildExperienceChatOpenId = SharedFlagsModule.FFlagBuildExperienceChatOpenId
local FFlagBuildExperiencePromptFailureTelemetry = SharedFlagsModule.FFlagBuildExperiencePromptFailureTelemetry
local FFlagBuildExperienceLibrary = SharedFlagsModule.FFlagBuildExperienceLibrary

local function validateModelTier(Model) --[[ Line: 57 | Recovered 2 calls inlined by the compiler ]]
	assert(Model == nil or (Model == "default" or Model == "advanced"), "invalid model tier")
end

local function getNoRtnConnectionState(_)
	return nil
end

local function noopSetRtnConnectionState(_) end

local function normalizeNextPageToken(NextPageToken) --[[ Line: 68 | Recovered 2 calls inlined by the compiler ]]
	return if typeof(NextPageToken) == "string" and NextPageToken ~= "" then NextPageToken else nil
end

local function appendSessionListEntries(List, Sessions)
	local T = {}
	local List1 = {}
	
	for _, Value in List do
		local SessionId = Value.sessionId
		
		if typeof(SessionId) == "string" and SessionId ~= "" then
			T[SessionId] = true
		end
		table.insert(List1, Value)
	end
	for _, Session in Sessions do
		local SessionId = Session.sessionId
		
		if typeof(SessionId) == "string" and SessionId ~= "" and not T[SessionId] then
			T[SessionId] = true
			table.insert(List1, Session)
		end
	end
	return List1
end

local function normalizePrompt(Text) --[[ Line: 100 | Recovered 1 call inlined by the compiler ]]
	return if typeof(Text) == "string" then { { type = "text", text = Text } } else Text
end

local Methods = {
	debug = function() end,
	info = function() end,
	warning = function() end,
	error = function() end
}

return function(p1)
	-- upvalues: WithCsrfRetryModule (copy), HttpClientModule (copy), AcpProtocolModule (copy), Methods (copy), FFlagDataHydrationAccountReset (copy), SignalsUtilsModule (copy), RpcDecoderModule (copy), FFlagBuildExperienceChatOpenId (copy), SignalsModule (copy), OnTerminalModule (copy), appendSessionListEntries (copy), FFlagBuildExperiencePromptQueueModule (copy), getNoRtnConnectionState (copy), noopSetRtnConnectionState (copy), FFlagBuildAgentAdCampaignCardModule (copy), DecodeAdCampaignToolCallStatusResultModule (copy), CreateTurnHandleModule (copy), ExperimentOverrideModule (copy), FFlagBuildExperienceLibrary (copy), FFlagBuildExperiencePromptFailureTelemetry (copy), ClassifyRequestFailureModule (copy), GetFundingErrorModule (copy), HistoryIngestModule (copy), FFlagBuildExperienceGameListLiveHeaderModule (copy), SessionRegistryModule (copy), ConstantsModule (copy), IngestFrameHandlerModule (copy), FFlagBuildAgentAdCampaignToolCallStatusFallback (copy), validateModelTier (copy), normalizeNextPageToken (copy), normalizePrompt (copy)
	local p2 = p1 or {}
	local Network = p2.network or WithCsrfRetryModule(HttpClientModule.createRequestInternalNetwork())
	local BaseUrl = p2.baseUrl or AcpProtocolModule.acpUrl()
	local Logger = p2.logger or Methods
	
	local function authHeaders() --[[ Line: 121 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p2 (copy)
		return if p2.getAuthHeaders then p2.getAuthHeaders() else {}
	end
	
	local Count = 0
	
	local function nextId()
		-- upvalues: p2 (copy), Count (ref)
		if p2.generateRequestId then
			return p2.generateRequestId()
		else
			Count += 1
			
			return Count
		end
	end
	
	local function createActiveTurns()
		return {
			activeBySession = {},
			activeByRequestId = {},
			publicBySession = {},
			pendingCancels = {}
		}
	end
	
	local ActiveTurns = createActiveTurns()
	local SessionScopedSignal = if FFlagDataHydrationAccountReset then SignalsUtilsModule.createSessionScopedSignal(createActiveTurns) else function(_)
		-- upvalues: ActiveTurns (copy)
		return ActiveTurns
	end
	
	local function requestIdKey(RequestId) --[[ Line: 149 | Recovered 1 call inlined by the compiler ]]
		return if RequestId == nil then nil else tostring(RequestId)
	end
	
	local function unregisterHandle(ActiveBySessionEntry)
		-- upvalues: SessionScopedSignal (copy), requestIdKey (copy)
		for i, Value in SessionScopedSignal(false).activeBySession do
			if Value == ActiveBySessionEntry then
				SessionScopedSignal(false).activeBySession[i] = nil
				SessionScopedSignal(false).publicBySession[i] = nil
				break
			end
		end
		local RequestId = ActiveBySessionEntry.requestId
		local RequestIdKeyResult = requestIdKey(RequestId)
		
		if RequestIdKeyResult and SessionScopedSignal(false).activeByRequestId[RequestIdKeyResult] == ActiveBySessionEntry then
			SessionScopedSignal(false).activeByRequestId[RequestIdKeyResult] = nil
		end
	end
	
	local function rpcCall(RequestId, SessionList: string, SessionPromptWireParams, p3)
		-- upvalues: Logger (copy), HttpClientModule (upval), Network (copy), BaseUrl (copy), p2 (copy), RpcDecoderModule (upval), authHeaders (copy)
		Logger:debug(`[CAS] -> {SessionList} id={tostring(RequestId)}`)
		
		return HttpClientModule.createRequest({
			method = "POST",
			networkImpl = Network,
			url = BaseUrl,
			headers = authHeaders(),
			body = {
				jsonrpc = "2.0",
				id = RequestId,
				method = SessionList,
				params = SessionPromptWireParams or {}
			},
			analyticsKey = "cas." .. SessionList:gsub("/", "-"):lower(),
			decode = RpcDecoderModule(p3)
		})
	end
	
	local function rpcCallSync(AdCampaignCreate, SessionNewWireParams, DecodeAdCampaignCheckFundsResultModule)
		-- upvalues: rpcCall (copy), p2 (copy), Count (ref)
		local RequestId = nil
		if p2.generateRequestId then
			RequestId = p2.generateRequestId()
		else
			Count += 1
			RequestId = Count
		end
		return rpcCall(RequestId, AdCampaignCreate, SessionNewWireParams, DecodeAdCampaignCheckFundsResultModule)
	end
	
	local function submitToolResult(p3)
		-- upvalues: p2 (copy), Count (ref), AcpProtocolModule (upval), HttpClientModule (upval), Network (copy), BaseUrl (copy), RpcDecoderModule (upval), authHeaders (copy)
		assert(typeof(p3.sessionId) == "string" and p3.sessionId ~= "", "sessionId is required")
		assert(typeof(p3.content) == "table" and typeof(p3.content.text) == "string", "content.text is required")
		
		if p3.turnId ~= nil then
			assert(typeof(p3.turnId) == "number" and p3.turnId > 0, "turnId must be a positive number")
		end
		if p3.referenceId ~= nil then
			assert(typeof(p3.referenceId) == "string" and p3.referenceId ~= "", "referenceId must be a string")
		end
		local RequestId = nil
		if p2.generateRequestId then
			RequestId = p2.generateRequestId()
		else
			Count += 1
			RequestId = Count
		end
		local Result = {
			sessionId = p3.sessionId,
			tool_name = AcpProtocolModule.AskTool.Name,
			content = p3.content,
			isError = p3.isError ~= nil and p3.isError
		}
		
		if p3.turnId ~= nil then
			Result.turnId = p3.turnId
		end
		if p3.referenceId ~= nil then
			Result.referenceId = p3.referenceId
		end
		return (HttpClientModule.createRequest({
			method = "POST",
			analyticsKey = "cas.ask-tool-result",
			networkImpl = Network,
			url = BaseUrl,
			headers = authHeaders(),
			body = { jsonrpc = "2.0", id = RequestId, result = Result },
			decode = RpcDecoderModule()
		}))
	end
	
	local function initialize(p3)
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval)
		return rpcCallSync(AcpProtocolModule.Methods.Initialize, p3 or { protocolVersion = AcpProtocolModule.ProtocolVersion })
	end
	
	local function unreadSummary()
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval)
		return rpcCallSync(AcpProtocolModule.Methods.UnreadSummary, {})
	end
	
	local function unreadList(p3)
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval)
		assert(p3.kind == "game" or p3.kind == "playtest", "kind must be game or playtest")
		
		return rpcCallSync(AcpProtocolModule.Methods.UnreadList, p3)
	end
	
	local function unreadAck(p3)
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval)
		assert(p3.kind == "game" or p3.kind == "playtest", "kind must be game or playtest")
		assert(typeof(p3.universeId) == "string" and p3.universeId ~= "", "universeId is required")
		
		return rpcCallSync(AcpProtocolModule.Methods.UnreadAck, {
			kind = p3.kind,
			universeId = p3.universeId,
			event = p3.event
		})
	end
	
	local function sessionNew(p3)
		-- upvalues: FFlagDataHydrationAccountReset (upval), rpcCallSync (copy), AcpProtocolModule (upval), FFlagBuildExperienceChatOpenId (upval), validateModelTier (upval)
		assert(p3 ~= nil, "sessionNew requires params")
		assert(typeof(p3.project) == "table", "sessionNew requires params.project")
		assert(typeof(p3.project.universeId) == "number", "sessionNew requires params.project.universeId")
		assert(typeof(p3.project.placeId) == "number", "sessionNew requires params.project.placeId")
		
		if FFlagDataHydrationAccountReset then
			local Model = p3.model
			validateModelTier(Model)
		end
		return rpcCallSync(AcpProtocolModule.Methods.SessionNew, AcpProtocolModule.buildSessionNewWireParams({
			cwd = p3.cwd or "/",
			mcpServers = p3.mcpServers,
			project = p3.project,
			model = if FFlagDataHydrationAccountReset then p3.model else nil,
			experiment = p3.experiment,
			application = p3.application,
			chatOpenId = if FFlagBuildExperienceChatOpenId then p3.chatOpenId else nil
		}))
	end
	
	local function sessionList(p3)
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval)
		return rpcCallSync(AcpProtocolModule.Methods.SessionList, p3 or {})
	end
	
	local Signal, Signal2 = SignalsModule.createSignal({})
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Pending, Pending2 = SignalsModule.createSignal("pending")
	local Signal3, Signal2_2 = SignalsModule.createSignal(nil)
	local v1 = nil
	local v2 = nil
	local Count1 = 0
	local Data = {
		getSessions = Signal,
		getNextPageToken = Signal1,
		getStatus = Pending,
		getLoadMoreStatus = Signal3,
		refresh = function()
			-- upvalues: v1 (ref), Count1 (ref), v2 (ref), Pending2 (copy), Signal2_2 (copy), AcpProtocolModule (upval), rpcCall (copy), p2 (copy), Count (ref), OnTerminalModule (upval), Signal2 (copy), Signal2_1 (copy), normalizeNextPageToken (upval)
			if v1 ~= nil then
				if v1.state(false).status == "pending" then
					return v1
				end
				v1 = nil
			end
			Count1 += 1
			local Count2: number = Count1
			v2 = nil
			Pending2("pending")
			Signal2_2(nil)
			local SessionList = AcpProtocolModule.Methods.SessionList
			local T = {}
			local RequestId = nil
			
			if p2.generateRequestId then
				RequestId = p2.generateRequestId()
			else
				Count += 1
				RequestId = Count
			end
			local RpcCallResult = rpcCall(RequestId, SessionList, T, nil)
			v1 = RpcCallResult
			OnTerminalModule(RpcCallResult.state, function(p3)
				-- upvalues: Count2 (copy), Count1 (upval), v1 (upval), Signal2 (upval), Signal2_1 (upval), Pending2 (upval), normalizeNextPageToken (upval)
				if Count2 == Count1 then
					v1 = nil
					local Sessions = p3.sessions or {}
					local NextPageToken = p3.nextPageToken
					local NormalizeNextPageTokenResult = normalizeNextPageToken(NextPageToken)
					Signal2(Sessions)
					Signal2_1(NormalizeNextPageTokenResult)
					Pending2("succeeded")
				end
			end, function(_)
				-- upvalues: Count2 (copy), Count1 (upval), v1 (upval), Pending2 (upval)
				if Count2 == Count1 then
					v1 = nil
					Pending2("failed")
				end
			end)
			
			return RpcCallResult
		end,
		loadMore = function()
			-- upvalues: Signal1 (copy), v1 (ref), v2 (ref), Pending (copy), Count1 (ref), Signal2_2 (copy), AcpProtocolModule (upval), rpcCall (copy), p2 (copy), Count (ref), OnTerminalModule (upval), appendSessionListEntries (upval), Signal (copy), Signal2 (copy), Signal2_1 (copy), normalizeNextPageToken (upval)
			local SignalResult = Signal1(false)
			
			if SignalResult == nil then
				return nil
			end
			if v1 ~= nil then
				return nil
			end
			if v2 ~= nil then
				return nil
			end
			if Pending(false) ~= "succeeded" then
				return nil
			end
			local Count2 = Count1
			Signal2_2("pending")
			local SessionList = AcpProtocolModule.Methods.SessionList
			local Data = { pageToken = SignalResult } or {}
			local RequestId = nil
			
			if p2.generateRequestId then
				RequestId = p2.generateRequestId()
			else
				Count += 1
				RequestId = Count
			end
			local RpcCallResult = rpcCall(RequestId, SessionList, Data, nil)
			v2 = RpcCallResult
			OnTerminalModule(RpcCallResult.state, function(p3)
				-- upvalues: Count2 (copy), Count1 (upval), v2 (upval), appendSessionListEntries (upval), Signal (upval), Signal2 (upval), Signal2_1 (upval), Signal2_2 (upval), normalizeNextPageToken (upval)
				if Count2 == Count1 then
					v2 = nil
					local Sessions = p3.sessions or {}
					local NextPageToken = p3.nextPageToken
					local NormalizeNextPageTokenResult = normalizeNextPageToken(NextPageToken)
					Signal2((appendSessionListEntries(Signal(false), Sessions)))
					Signal2_1(NormalizeNextPageTokenResult)
					Signal2_2("succeeded")
				end
			end, function(_)
				-- upvalues: Count2 (copy), Count1 (upval), v2 (upval), Signal2_2 (upval)
				if Count2 == Count1 then
					v2 = nil
					Signal2_2("failed")
				end
			end)
			
			return RpcCallResult
		end
	}
	
	local function sessionFindByUniverse(p3)
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval)
		assert(typeof(p3) == "table", "sessionFindByUniverse requires params")
		assert(typeof(p3.universeId) == "number" and p3.universeId ~= 0, "universeId is required")
		
		return rpcCallSync(AcpProtocolModule.Methods.SessionFindByUniverse, p3)
	end
	
	local function sessionLoad(SessionId, p3)
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval)
		assert(typeof(SessionId) == "string" and SessionId ~= "", "sessionId is required")
		
		return rpcCallSync(AcpProtocolModule.Methods.SessionLoad, {
			sessionId = SessionId,
			cwd = p3 and p3.cwd or "/",
			mcpServers = p3 and p3.mcpServers,
			historyPageToken = p3 and p3.historyPageToken
		})
	end
	
	local function sessionReadTasks(SessionId)
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval)
		assert(typeof(SessionId) == "string" and SessionId ~= "", "sessionId is required")
		
		return rpcCallSync(AcpProtocolModule.Methods.SessionReadTasks, { sessionId = SessionId })
	end
	
	local function queueGet(p3)
		-- upvalues: FFlagBuildExperiencePromptQueueModule (upval), rpcCallSync (copy), AcpProtocolModule (upval)
		assert(FFlagBuildExperiencePromptQueueModule, "the prompt queue is off")
		assert(typeof(p3) == "table" and typeof(p3.sessionId) == "string", "sessionId is required")
		
		return rpcCallSync(AcpProtocolModule.Methods.QueueGet, p3)
	end
	
	local function queueApply(p3)
		-- upvalues: FFlagBuildExperiencePromptQueueModule (upval), rpcCallSync (copy), AcpProtocolModule (upval)
		assert(FFlagBuildExperiencePromptQueueModule, "the prompt queue is off")
		assert(typeof(p3) == "table" and typeof(p3.sessionId) == "string", "sessionId is required")
		assert(typeof(p3.ops) == "table" and #p3.ops > 0, "ops is required")
		
		return rpcCallSync(AcpProtocolModule.Methods.QueueApply, p3)
	end
	
	local GetRtnConnectionState = getNoRtnConnectionState
	local NoteRtnConnectionState = noopSetRtnConnectionState
	
	if FFlagBuildExperiencePromptQueueModule then
		GetRtnConnectionState, NoteRtnConnectionState = SignalsModule.createSignal(nil)
	end
	local function postSessionCancel(SessionId)
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval)
		return rpcCallSync(AcpProtocolModule.Methods.SessionCancel, { sessionId = SessionId })
	end
	
	local function sessionCancel(SessionId)
		-- upvalues: SessionScopedSignal (copy), FFlagDataHydrationAccountReset (upval), AcpProtocolModule (upval), rpcCall (copy), p2 (copy), Count (ref), OnTerminalModule (upval), unregisterHandle (copy)
		assert(typeof(SessionId) == "string" and SessionId ~= "", "sessionId is required")
		local SessionScopedSignalResult = SessionScopedSignal(false)
		local ActiveBySessionEntry = SessionScopedSignalResult.activeBySession[SessionId]
		local PendingCancel = SessionScopedSignalResult.pendingCancels[SessionId]
		
		if FFlagDataHydrationAccountReset and PendingCancel ~= nil and PendingCancel.turn == ActiveBySessionEntry then
			return PendingCancel.handle
		end
		local SessionCancel = AcpProtocolModule.Methods.SessionCancel
		local Data = { sessionId = SessionId }
		local RequestId = nil
		
		if p2.generateRequestId then
			RequestId = p2.generateRequestId()
		else
			Count += 1
			RequestId = Count
		end
		local RpcCallResult = rpcCall(RequestId, SessionCancel, Data, nil)
		local PendingCancel1 = { handle = RpcCallResult, turn = ActiveBySessionEntry }
		
		if FFlagDataHydrationAccountReset then
			SessionScopedSignalResult.pendingCancels[SessionId] = PendingCancel1
		end
		OnTerminalModule(RpcCallResult.state, function()
			-- upvalues: SessionScopedSignalResult (copy), SessionId (copy), PendingCancel1 (copy), FFlagDataHydrationAccountReset (upval), ActiveBySessionEntry (copy), SessionScopedSignal (upval), unregisterHandle (upval)
			if SessionScopedSignalResult.pendingCancels[SessionId] == PendingCancel1 then
				SessionScopedSignalResult.pendingCancels[SessionId] = nil
			end
			local ActiveBySessionEntry1 = if FFlagDataHydrationAccountReset then ActiveBySessionEntry else SessionScopedSignal(false).activeBySession[SessionId]
			
			if ActiveBySessionEntry1 then
				ActiveBySessionEntry1.markCancelled()
				unregisterHandle(ActiveBySessionEntry1)
			end
		end, function()
			-- upvalues: SessionScopedSignalResult (copy), SessionId (copy), PendingCancel1 (copy)
			if SessionScopedSignalResult.pendingCancels[SessionId] == PendingCancel1 then
				SessionScopedSignalResult.pendingCancels[SessionId] = nil
			end
		end)
		
		return RpcCallResult
	end
	
	local function sessionDelete(SessionId)
		-- upvalues: AcpProtocolModule (upval), rpcCall (copy), p2 (copy), Count (ref), OnTerminalModule (upval), SessionScopedSignal (copy), unregisterHandle (copy)
		assert(typeof(SessionId) == "string" and SessionId ~= "", "sessionId is required")
		local SessionDelete = AcpProtocolModule.Methods.SessionDelete
		local Data = { sessionId = SessionId }
		local RequestId = nil
		
		if p2.generateRequestId then
			RequestId = p2.generateRequestId()
		else
			Count += 1
			RequestId = Count
		end
		local RpcCallResult = rpcCall(RequestId, SessionDelete, Data, nil)
		OnTerminalModule(RpcCallResult.state, function()
			-- upvalues: SessionScopedSignal (upval), SessionId (copy), AcpProtocolModule (upval), unregisterHandle (upval)
			local ActiveBySessionEntry = SessionScopedSignal(false).activeBySession[SessionId]
			
			if ActiveBySessionEntry then
				ActiveBySessionEntry.fail("Session deleted before prompt response", AcpProtocolModule.ErrorCodes.Gone)
				unregisterHandle(ActiveBySessionEntry)
			end
		end)
		
		return RpcCallResult
	end
	
	local function sessionUpdateInfo(SessionId, Title)
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval)
		assert(typeof(SessionId) == "string" and SessionId ~= "", "sessionId is required")
		
		return rpcCallSync(AcpProtocolModule.Methods.SessionUpdateInfo, { sessionId = SessionId, title = Title })
	end
	
	local function sessionSaveAndPublish(p3)
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval)
		assert(typeof(p3) == "table", "sessionSaveAndPublish requires params")
		assert(typeof(p3.placeId) == "number" and p3.placeId > 0, "placeId must be a positive number")
		assert(p3.title == nil or typeof(p3.title) == "string", "title must be a string")
		assert(p3.description == nil or typeof(p3.description) == "string", "description must be a string")
		
		return rpcCallSync(AcpProtocolModule.Methods.SessionSaveAndPublish, p3)
	end
	
	local function adCampaignEligibility(p3)
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval)
		assert(typeof(p3) == "table", "adCampaignEligibility requires params")
		assert(typeof(p3.universeId) == "number" and p3.universeId > 0, "universeId must be a positive number")
		
		return rpcCallSync(AcpProtocolModule.Methods.AdCampaignEligibility, p3, (require(script.Parent.decodeAdCampaignEligibilityResult)))
	end
	
	local function adCampaignCreate(p3)
		-- upvalues: FFlagBuildAgentAdCampaignCardModule (upval), rpcCallSync (copy), AcpProtocolModule (upval)
		assert(typeof(p3) == "table", "adCampaignCreate requires params")
		assert(typeof(p3.universeId) == "number" and p3.universeId > 0, "universeId must be a positive number")
		assert(typeof(p3.idempotencyKey) == "string" and p3.idempotencyKey ~= "", "idempotencyKey is required")
		local DecodeAdCampaignCreateResultModule = require(script.Parent.decodeAdCampaignCreateResult)
		
		if FFlagBuildAgentAdCampaignCardModule and p3.toolCallId ~= nil then
			assert(typeof(p3.toolCallId) == "string" and p3.toolCallId ~= "", "toolCallId is required")
			
			return rpcCallSync(AcpProtocolModule.Methods.AdCampaignCreate, p3, function(p4)
				-- upvalues: DecodeAdCampaignCreateResultModule (copy), p3 (copy)
				local DecodeAdCampaignCreateResultModuleResult, DecodeAdCampaignCreateResultModuleResult2 = DecodeAdCampaignCreateResultModule(p4)
				
				if DecodeAdCampaignCreateResultModuleResult == nil or DecodeAdCampaignCreateResultModuleResult.toolCallId == nil or DecodeAdCampaignCreateResultModuleResult.toolCallId == p3.toolCallId then
					return DecodeAdCampaignCreateResultModuleResult, DecodeAdCampaignCreateResultModuleResult2
				else
					return nil, "Ad campaign create response does not match the requested tool call"
				end
			end)
		else
			return rpcCallSync(AcpProtocolModule.Methods.AdCampaignCreate, p3, DecodeAdCampaignCreateResultModule)
		end
	end
	
	local function adCampaignToolCallStatus(p3)
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval), DecodeAdCampaignToolCallStatusResultModule (upval)
		assert(typeof(p3) == "table", "adCampaignToolCallStatus requires params")
		assert(typeof(p3.toolCallId) == "string" and p3.toolCallId ~= "", "toolCallId is required")
		
		return rpcCallSync(AcpProtocolModule.Methods.AdCampaignToolCallStatus, p3, DecodeAdCampaignToolCallStatusResultModule)
	end
	
	local function adCampaignCheckFunds(p3)
		-- upvalues: rpcCallSync (copy), AcpProtocolModule (upval)
		assert(typeof(p3) == "table", "adCampaignCheckFunds requires params")
		assert(p3.campaignOption == "feedback" or p3.campaignOption == "plays", "campaignOption must be feedback or plays")
		
		return rpcCallSync(AcpProtocolModule.Methods.AdCampaignCheckFunds, p3, (require(script.Parent.decodeAdCampaignCheckFundsResult)))
	end
	
	local function registerTurnHandle(SessionId, RequestId, p3, p4)
		-- upvalues: SessionScopedSignal (copy), CreateTurnHandleModule (upval), FFlagDataHydrationAccountReset (upval), sessionCancel (copy)
		local SessionScopedSignalResult = SessionScopedSignal(false)
		local TurnHandleModule, TurnHandleModule2 = CreateTurnHandleModule(SessionId, RequestId, function()
			-- upvalues: FFlagDataHydrationAccountReset (upval), SessionScopedSignal (upval), SessionScopedSignalResult (copy), sessionCancel (upval), SessionId (copy)
			if not FFlagDataHydrationAccountReset or SessionScopedSignal(false) == SessionScopedSignalResult then
				sessionCancel(SessionId)
			end
		end, p3, p4)
		SessionScopedSignal(false).activeBySession[SessionId] = TurnHandleModule2
		SessionScopedSignal(false).publicBySession[SessionId] = TurnHandleModule
		
		if RequestId ~= nil then
			SessionScopedSignal(false).activeByRequestId[tostring(RequestId)] = TurnHandleModule2
		end
		if FFlagDataHydrationAccountReset then
			function TurnHandleModule.isCurrentOwner(): boolean
				-- upvalues: SessionScopedSignal (upval), SessionScopedSignalResult (copy)
				return SessionScopedSignal(false) == SessionScopedSignalResult
			end
		end
		return TurnHandleModule
	end
	
	local function sessionPrompt(p3)
		-- upvalues: FFlagDataHydrationAccountReset (upval), p2 (copy), Count (ref), registerTurnHandle (copy), SessionScopedSignal (copy), AcpProtocolModule (upval), ExperimentOverrideModule (upval), rpcCall (copy), FFlagBuildExperienceLibrary (upval), OnTerminalModule (upval), FFlagBuildExperiencePromptFailureTelemetry (upval), ClassifyRequestFailureModule (upval), GetFundingErrorModule (upval), unregisterHandle (copy), validateModelTier (upval), normalizePrompt (upval)
		assert(p3 and (typeof(p3.sessionId) == "string" and p3.sessionId ~= ""), "sessionId is required")
		assert(p3.prompt, "prompt is required")
		
		if FFlagDataHydrationAccountReset then
			local Model = p3.model
			validateModelTier(Model)
			local Model1 = p3._meta and (p3._meta._roblox and p3._meta._roblox.model)
			assert(p3.model == nil or (Model1 == nil or Model1 == p3.model), "conflicting model tiers")
		end
		local SessionId = p3.sessionId
		local RequestId = nil
		
		if p2.generateRequestId then
			RequestId = p2.generateRequestId()
		else
			Count += 1
			RequestId = Count
		end
		local RegisterTurnHandleResult = registerTurnHandle(SessionId, RequestId, nil, nil)
		local ActiveBySessionEntry = SessionScopedSignal(false).activeBySession[SessionId]
		local Prompt = p3.prompt
		local SessionPromptWireParams = AcpProtocolModule.buildSessionPromptWireParams({
			sessionId = SessionId,
			prompt = normalizePrompt(Prompt),
			meta = p3._meta,
			model = if FFlagDataHydrationAccountReset then p3.model else nil,
			experiment = if FFlagDataHydrationAccountReset or ExperimentOverrideModule.isEnabled() then p3.experiment else nil
		})
		local RpcCallResult = rpcCall(RequestId, AcpProtocolModule.Methods.SessionPrompt, SessionPromptWireParams)
		OnTerminalModule(RpcCallResult.state, if FFlagBuildExperienceLibrary then ActiveBySessionEntry.markAccepted else nil, function(p4, p5)
			-- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), ClassifyRequestFailureModule (upval), RpcCallResult (copy), ActiveBySessionEntry (copy), FFlagDataHydrationAccountReset (upval), GetFundingErrorModule (upval), unregisterHandle (upval)
			local ClassifyRequestFailureModuleResult = if FFlagBuildExperiencePromptFailureTelemetry then ClassifyRequestFailureModule(RpcCallResult.state(false)) else nil
			task.defer(function()
				-- upvalues: ActiveBySessionEntry (upval), FFlagDataHydrationAccountReset (upval), GetFundingErrorModule (upval), RpcCallResult (upval), p4 (copy), p5 (copy), ClassifyRequestFailureModuleResult (copy), unregisterHandle (upval)
				if ActiveBySessionEntry.isDone() then return end
				local v3 = nil
				local v4 = nil
				
				if FFlagDataHydrationAccountReset then
					v3, v148 = GetFundingErrorModule(RpcCallResult.state(false))
				end
				ActiveBySessionEntry.fail(p4, p5, ClassifyRequestFailureModuleResult, v3, v4)
				
				if ActiveBySessionEntry.isDone() then
					unregisterHandle(ActiveBySessionEntry)
				end
			end)
		end)
		
		return RegisterTurnHandleResult
	end
	
	local function resumeTurnFromHistory(p3, p4, p5)
		-- upvalues: SessionScopedSignal (copy), registerTurnHandle (copy)
		assert(typeof(p3) == "string" and p3 ~= "", "sessionId is required")
		
		if p4.isDone then
			return nil
		else
			local PublicBySessionEntry = SessionScopedSignal(false).publicBySession[p3]
			
			return if PublicBySessionEntry == nil then registerTurnHandle(p3, nil, p4, p5) else PublicBySessionEntry
		end
	end
	
	local function getActiveTurnHandle(p3)
		-- upvalues: SessionScopedSignal (copy)
		return SessionScopedSignal(false).publicBySession[p3]
	end
	
	local function ingestSessionHistory(p3, p4, p5)
		-- upvalues: HistoryIngestModule (upval), SessionScopedSignal (copy), unregisterHandle (copy)
		return HistoryIngestModule.ingestSessionHistory({
			getActiveTurnInternals = function(p6)
				-- upvalues: SessionScopedSignal (upval)
				return SessionScopedSignal(false).activeBySession[p6]
			end,
			onTurnDone = unregisterHandle
		}, p3, p4, p5)
	end
	
	local Callback = nil
	local Callback1 = nil
	
	if FFlagBuildExperienceGameListLiveHeaderModule then
		Callback, Callback1 = SignalsModule.createSignal(0)
	end
	local SessionRegistry = SessionRegistryModule.createSessionRegistry({
		onCasSessionRegistered = if FFlagBuildExperienceGameListLiveHeaderModule then function()
			-- upvalues: Callback1 (ref), Callback (ref)
			task.defer(function()
				-- upvalues: Callback1 (upval), Callback (upval)
				Callback1(Callback(false) + 1)
			end)
		end else nil,
		initialize = initialize,
		sessionNew = sessionNew,
		sessionLoad = sessionLoad,
		sessionPrompt = sessionPrompt,
		ingestSessionHistory = ingestSessionHistory,
		submitToolResult = submitToolResult,
		getActiveTurnHandle = getActiveTurnHandle,
		onCasSessionIdChanged = function(_) end,
		rpcTimeoutSeconds = ConstantsModule.getRpcTimeoutSeconds()
	})
	
	return {
		initialize = initialize,
		unreadSummary = unreadSummary,
		unreadList = unreadList,
		unreadAck = unreadAck,
		sessionNew = sessionNew,
		sessionList = sessionList,
		getSessionListStore = function()
			-- upvalues: Data (copy)
			return Data
		end,
		sessionFindByUniverse = sessionFindByUniverse,
		sessionLoad = sessionLoad,
		sessionReadTasks = sessionReadTasks,
		queueGet = queueGet,
		queueApply = queueApply,
		getRtnConnectionState = GetRtnConnectionState,
		noteRtnConnectionState = NoteRtnConnectionState,
		sessionPrompt = sessionPrompt,
		submitToolResult = submitToolResult,
		sessionCancel = sessionCancel,
		sessionDelete = sessionDelete,
		sessionUpdateInfo = sessionUpdateInfo,
		sessionSaveAndPublish = sessionSaveAndPublish,
		adCampaignEligibility = adCampaignEligibility,
		adCampaignCheckFunds = adCampaignCheckFunds,
		adCampaignCreate = adCampaignCreate,
		adCampaignToolCallStatus = if FFlagBuildAgentAdCampaignToolCallStatusFallback then adCampaignToolCallStatus else nil,
		ingestSessionHistory = ingestSessionHistory,
		ingestFrame = function(p3, p4)
			-- upvalues: IngestFrameHandlerModule (upval), Logger (copy), SessionRegistry (copy), SessionScopedSignal (copy), unregisterHandle (copy)
			IngestFrameHandlerModule.ingestFrame({
				logger = Logger,
				getSessionByCasSessionId = SessionRegistry.getSessionByCasSessionId,
				getSessionForProject = SessionRegistry.getSessionForProject,
				getActiveTurnBySession = function(p5)
					-- upvalues: SessionScopedSignal (upval)
					return SessionScopedSignal(false).activeBySession[p5]
				end,
				getActiveTurnByRequestId = function(p5)
					-- upvalues: SessionScopedSignal (upval)
					return SessionScopedSignal(false).activeByRequestId[p5]
				end,
				onTurnDone = unregisterHandle
			}, p3, p4)
		end,
		resumeTurnFromHistory = resumeTurnFromHistory,
		getActiveTurnHandle = getActiveTurnHandle,
		getSessionForProject = SessionRegistry.getSessionForProject,
		findChatSession = if FFlagBuildExperienceGameListLiveHeaderModule then function(p3, p4)
			-- upvalues: Callback (ref), SessionRegistry (copy)
			Callback(p4)
			
			return SessionRegistry.getSessionByCasSessionId(p3)
		end else nil
	}
end