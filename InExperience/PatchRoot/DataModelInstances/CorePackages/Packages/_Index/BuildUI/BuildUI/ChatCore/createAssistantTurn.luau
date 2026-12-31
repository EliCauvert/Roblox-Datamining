local BuildUI = script:FindFirstAncestor("BuildUI")
local SignalsModule = require(BuildUI.Parent.Signals)
local CASDataHydrationModule = require(BuildUI.CASDataHydration)
local ChatHostModule = require(BuildUI.ChatHost)
local _ = require(script.Parent.chatTypes)
local LocalToolOverlayModule = require(script.Parent.localToolOverlay)
local CreatePromptLifecycleTelemetryModule = require(script.Parent.createPromptLifecycleTelemetry)
local ChatStringKeys = ChatHostModule.ChatStringKeys
local ErrorCodes = CASDataHydrationModule.ErrorCodes
local TurnStateReducer = CASDataHydrationModule.TurnStateReducer
local ChatOpenTelemetry = CASDataHydrationModule.chatOpenTelemetry
local Forbidden = ErrorCodes.Forbidden
local config = {
	FreeTrialExhausted = "FreeTrialExhausted",
	DailyLimitReached = "DailyLimitReached",
	InsufficientRobuxBalance = "InsufficientRobuxBalance"
}
local config1 = {
	[ErrorCodes.InvalidParams] = ChatStringKeys.CHAT_ERROR_INVALID_PARAMS,
	[ErrorCodes.Unauthorized] = ChatStringKeys.CHAT_ERROR_UNAUTHORIZED,
	[ErrorCodes.Forbidden] = ChatStringKeys.CHAT_ERROR_FORBIDDEN,
	[ErrorCodes.NotFound] = ChatStringKeys.CHAT_ERROR_NOT_FOUND,
	[ErrorCodes.Conflict] = ChatStringKeys.CHAT_ERROR_CONFLICT,
	[ErrorCodes.Gone] = ChatStringKeys.CHAT_ERROR_GONE,
	[ErrorCodes.UpstreamUnavailable] = ChatStringKeys.CHAT_ERROR_UPSTREAM_UNAVAILABLE,
	[ErrorCodes.InternalError] = ChatStringKeys.CHAT_ERROR_INTERNAL,
	[ErrorCodes.OutOfCredits] = ChatStringKeys.CHAT_ERROR_OUT_OF_CREDITS
}
local config2 = {
	agent_message = true,
	agent_message_chunk = true,
	tool_call_update = true,
	tool_call_content_chunk = true
}
local config3 = { tool_call_update = true, tool_call_content_chunk = true }

local function _(p1)
	-- upvalues: config (copy)
	return if p1 == nil then nil else config[p1]
end

local function resolvePromptFailure(p1, SetupError)
	-- upvalues: ErrorCodes (copy), config (copy), Forbidden (copy), ChatStringKeys (copy), config1 (copy)
	if p1 == nil then
		if SetupError == nil then
			return nil
		end
		local config2 = { errorCode = SetupError.errorCode }
		local FundingReason = nil
		
		if SetupError.errorCode == ErrorCodes.OutOfCredits then
			FundingReason = SetupError.fundingReason
			
			if not FundingReason then
				local Message = SetupError.message
				FundingReason = if Message == nil then nil else config[Message]
			end
		else
			FundingReason = nil
		end
		config2.outOfCreditsReason = FundingReason
		config2.isContentPolicy = SetupError.errorCode == Forbidden
		config2.setupStage = SetupError.stage
		config2.requestFailure = SetupError.requestFailure
		local CHATPOLICYREJECTION = nil
		repeat
			if config2.isContentPolicy then
				CHATPOLICYREJECTION = ChatStringKeys.CHAT_POLICY_REJECTION
				break
			end
			if config2.setupStage == "missing_project" then
				CHATPOLICYREJECTION = ChatStringKeys.CHAT_MISSING_PROJECT
				break
			end
			if config2.errorCode ~= nil then
				local Entry = config1[config2.errorCode]
				
				if Entry ~= nil then
					CHATPOLICYREJECTION = Entry
					break
				end
			end
			CHATPOLICYREJECTION = ChatStringKeys.CHAT_DEFAULT_FAILURE
		until true
		config2.errorCopyKey = CHATPOLICYREJECTION
		
		return config2
	else
		if p1.status ~= "failed" then
			return nil
		end
		local config3 = { errorCode = p1.errorCode }
		local FundingReason = nil
		
		if p1.errorCode == ErrorCodes.OutOfCredits then
			FundingReason = p1.fundingReason
			
			if not FundingReason then
				local Error = p1.error
				FundingReason = if Error == nil then nil else config[Error]
			end
		else
			FundingReason = nil
		end
		config3.outOfCreditsReason = FundingReason
		config3.isContentPolicy = p1.errorCode == Forbidden
		config3.requestFailure = p1.requestFailure
		local CHATPOLICYREJECTION = nil
		repeat
			if config3.isContentPolicy then
				CHATPOLICYREJECTION = ChatStringKeys.CHAT_POLICY_REJECTION
				break
			end
			if config3.setupStage == "missing_project" then
				CHATPOLICYREJECTION = ChatStringKeys.CHAT_MISSING_PROJECT
				break
			end
			if config3.errorCode ~= nil then
				local Entry = config1[config3.errorCode]
				
				if Entry ~= nil then
					CHATPOLICYREJECTION = Entry
					break
				end
			end
			CHATPOLICYREJECTION = ChatStringKeys.CHAT_DEFAULT_FAILURE
		until true
		config3.errorCopyKey = CHATPOLICYREJECTION
		
		return config3
	end
end

local _ = function(p1): boolean
	return p1.status == "failed" or p1.stopReason == "error"
end

local _ = function(Application, TelemetryContext, ChatOpenId)
	return {
		application = Application,
		universeId = TelemetryContext.universeId,
		placeId = TelemetryContext.placeId,
		sessionId = TelemetryContext.getCasSessionId(),
		chatOpenId = ChatOpenId
	}
end

local function instantiateLocalToolHandlers(p1, Session, OnToolResultFailure, ShouldHandleRuntimeClientTools)
	-- upvalues: LocalToolOverlayModule (copy)
	local SubmittedToolCallIds = {}
	local LocalToolOverlayModuleResult = LocalToolOverlayModule()
	local List = {}
	local Definitions = {}
	
	for _, localToolHandler in p1.localToolHandlers do
		local v1 = localToolHandler({
			session = Session,
			submittedToolCallIds = SubmittedToolCallIds,
			onToolResultFailure = OnToolResultFailure,
			shouldHandleRuntimeClientTools = ShouldHandleRuntimeClientTools,
			overlay = LocalToolOverlayModuleResult
		})
		table.insert(List, v1)
		
		for _, definition in v1.definitions do
			table.insert(Definitions, definition)
		end
	end
	return {
		definitions = Definitions,
		getOptimisticLocalTools = LocalToolOverlayModuleResult.getOptimisticLocalTools,
		getLocalToolActions = LocalToolOverlayModuleResult.getLocalToolActions,
		syncFromTurnState = function(p2)
			-- upvalues: List (copy)
			for _, value in List do
				value.syncFromTurnState(p2)
			end
		end,
		isWaitingOnUserInput = function(p3): boolean
			-- upvalues: List (copy)
			for _, value in List do
				if value.isWaitingOnUserInput ~= nil and value.isWaitingOnUserInput(p3) then
					return true
				end
			end
			return false
		end,
		trySubmitComposerText = function(p4): boolean
			-- upvalues: List (copy)
			for _, value in List do
				if value.trySubmitComposerText ~= nil and value.trySubmitComposerText(p4) then
					return true
				end
			end
			return false
		end,
		trySubmitAnswerText = function(p5, p6, p7): boolean
			-- upvalues: List (copy)
			for _, value in List do
				if value.trySubmitAnswerText ~= nil and value.trySubmitAnswerText(p5, p6, p7) then
					return true
				end
			end
			return false
		end,
		stopPending = function()
			-- upvalues: List (copy)
			for _, value in List do
				if value.stopPending ~= nil then
					value.stopPending()
				end
			end
		end,
		detachPending = function()
			-- upvalues: List (copy)
			for _, value in List do
				if value.detachPending ~= nil then
					value.detachPending()
				elseif value.stopPending ~= nil then
					value.stopPending()
				end
			end
		end
	}
end

local _ = function(p8): boolean
	return #p8.pendingAgentMessageContent > 0 or (next(p8.assistantMessages) ~= nil or (#p8.activityItems > 0 or (p8.latestThought ~= nil or next(p8.toolCalls) ~= nil)))
end

local function trackPromptActivity(SendPromptResult, p8, Callback1, Callback)
	-- upvalues: TurnStateReducer (copy), config2 (copy), config3 (copy), SignalsModule (copy)
	local EmptyTurnState = TurnStateReducer.createEmptyTurnState("", nil)
	local v2 = nil
	local HasResponse = false
	local IsWaitingOnUser = false
	local TurnHandle = nil
	local OnUpdateResult = nil
	
	local function _()
		-- upvalues: v2 (ref), Callback (copy), EmptyTurnState (ref)
		return v2 ~= nil and Callback(v2) or Callback(EmptyTurnState)
	end
	
	local _ = function()
		-- upvalues: p8 (copy), HasResponse (ref), IsWaitingOnUser (ref)
		p8.markActivity({
			hasResponse = HasResponse,
			isWaitingOnUser = IsWaitingOnUser
		})
	end
	
	local function onUpdate(p9, SequenceNumber)
		-- upvalues: config2 (upval), HasResponse (ref), config3 (upval), EmptyTurnState (ref), TurnStateReducer (upval), IsWaitingOnUser (ref), v2 (ref), Callback (copy), p8 (copy)
		if config2[p9.sessionUpdate] == true then
			HasResponse = true
		end
		if config3[p9.sessionUpdate] == true then
			EmptyTurnState = TurnStateReducer.applySessionUpdate(EmptyTurnState, p9, { sequenceNumber = SequenceNumber })
			IsWaitingOnUser = v2 ~= nil and Callback(v2) or Callback(EmptyTurnState)
		end
		p8.markActivity({
			hasResponse = HasResponse,
			isWaitingOnUser = IsWaitingOnUser
		})
	end
	
	local Effect = SignalsModule.createEffect(function(p9)
		-- upvalues: SendPromptResult (copy), Callback1 (copy), TurnHandle (ref), OnUpdateResult (ref), onUpdate (copy), v2 (ref), Callback (copy), EmptyTurnState (ref), IsWaitingOnUser (ref), p8 (copy), HasResponse (ref)
		local TurnHandle1 = SendPromptResult.getTurnHandle(p9)
		local _ = Callback1(p9).submittedToolCallIds
		
		if TurnHandle1 ~= nil and TurnHandle1 ~= TurnHandle and TurnHandle1.onUpdate ~= nil then
			TurnHandle = TurnHandle1
			OnUpdateResult = TurnHandle1.onUpdate(onUpdate)
		end
		local CallbackResult = v2 ~= nil and Callback(v2) or Callback(EmptyTurnState)
		
		if CallbackResult ~= IsWaitingOnUser then
			IsWaitingOnUser = CallbackResult
			p8.markActivity({
				hasResponse = HasResponse,
				isWaitingOnUser = IsWaitingOnUser
			})
		end
	end)
	
	return {
		observeTurnState = function(p9)
			-- upvalues: v2 (ref), HasResponse (ref), IsWaitingOnUser (ref), Callback (copy), EmptyTurnState (ref), p8 (copy)
			if p9 == v2 then return end
			v2 = p9
			
			if #p9.pendingAgentMessageContent > 0 or (next(p9.assistantMessages) ~= nil or (#p9.activityItems > 0 or (p9.latestThought ~= nil or next(p9.toolCalls) ~= nil))) then
				HasResponse = true
			end
			IsWaitingOnUser = v2 ~= nil and Callback(v2) or Callback(EmptyTurnState)
			p8.markActivity({
				hasResponse = HasResponse,
				isWaitingOnUser = IsWaitingOnUser
			})
		end,
		stop = function()
			-- upvalues: Effect (copy), OnUpdateResult (ref)
			Effect()
			
			if OnUpdateResult ~= nil then
				OnUpdateResult()
				OnUpdateResult = nil
			end
		end
	}
end

return {
	createLiveAssistantTurn = function(p8, TelemetryContext, Prompt, p9, p10)
		-- upvalues: instantiateLocalToolHandlers (copy), ChatHostModule (copy), ChatOpenTelemetry (copy), CreatePromptLifecycleTelemetryModule (copy), resolvePromptFailure (copy), Forbidden (copy), ChatStringKeys (copy), config1 (copy), trackPromptActivity (copy)
		local InstantiateLocalToolHandlersResult = instantiateLocalToolHandlers(p8, TelemetryContext, p9.onToolResultFailure, p9.shouldHandleRuntimeClientTools)
		local Observer = ChatHostModule.chatTelemetry.getObserver()
		local ChatOpenIdForUniverse = ChatOpenTelemetry.getChatOpenIdForUniverse(TelemetryContext.universeId)
		local PromptLifecycleTelemetryModule = CreatePromptLifecycleTelemetryModule(Observer, function()
			-- upvalues: p8 (copy), TelemetryContext (copy), ChatOpenIdForUniverse (copy)
			return {
				application = p8.application,
				universeId = TelemetryContext.universeId,
				placeId = TelemetryContext.placeId,
				sessionId = TelemetryContext.getCasSessionId(),
				chatOpenId = ChatOpenIdForUniverse
			}
		end, {
			stallSeconds = if p10 == nil then nil else p10.stallSeconds
		})
		local SendPromptResult = nil
		local v2 = nil
		
		local function _()
			-- upvalues: v2 (ref), PromptLifecycleTelemetryModule (copy)
			if v2 ~= nil then
				v2.stop()
				v2 = nil
			end
			PromptLifecycleTelemetryModule.finish()
		end
		
		local Flag = false
		local config = {
			prompt = Prompt,
			promptMeta = {
				_roblox = {
					application = p8.application,
					localTools = InstantiateLocalToolHandlersResult.definitions,
					providerConfig = { universeId = TelemetryContext.universeId }
				}
			},
			onDroppedChatMessage = function(MessageId, p11)
				-- upvalues: Observer (copy), p8 (copy), TelemetryContext (copy), ChatOpenIdForUniverse (copy)
				if Observer ~= nil and Observer.onDroppedChatMessage ~= nil then
					Observer.onDroppedChatMessage({
						application = p8.application,
						universeId = TelemetryContext.universeId,
						placeId = TelemetryContext.placeId,
						sessionId = TelemetryContext.getCasSessionId(),
						chatOpenId = ChatOpenIdForUniverse,
						messageId = MessageId
					}, MessageId, p11)
				end
			end,
			onReceived = function(TurnId)
				-- upvalues: Flag (ref), Observer (copy), p8 (copy), TelemetryContext (copy), ChatOpenIdForUniverse (copy), p9 (copy)
				if not Flag and Observer ~= nil and Observer.onPromptReceived ~= nil then
					Flag = true
					Observer.onPromptReceived({
						application = p8.application,
						universeId = TelemetryContext.universeId,
						placeId = TelemetryContext.placeId,
						sessionId = TelemetryContext.getCasSessionId(),
						chatOpenId = ChatOpenIdForUniverse,
						turnId = TurnId
					}, TurnId)
				end
				if p9.onReceived ~= nil then
					p9.onReceived(TurnId)
				end
			end,
			onAccepted = if p9.onAccepted == nil and (Observer == nil or Observer.onPromptAccepted == nil) then nil else function()
				-- upvalues: Flag (ref), Observer (copy), p8 (copy), TelemetryContext (copy), ChatOpenIdForUniverse (copy), p9 (copy)
				if not Flag and Observer ~= nil and Observer.onPromptAccepted ~= nil then
					Flag = true
					Observer.onPromptAccepted({
						application = p8.application,
						universeId = TelemetryContext.universeId,
						placeId = TelemetryContext.placeId,
						sessionId = TelemetryContext.getCasSessionId(),
						chatOpenId = ChatOpenIdForUniverse
					})
				end
				if p9.onAccepted ~= nil then
					p9.onAccepted()
				end
			end,
			onCompleted = function(p11)
				-- upvalues: resolvePromptFailure (upval), SendPromptResult (ref), PromptLifecycleTelemetryModule (copy), Observer (copy), p8 (copy), TelemetryContext (copy), ChatOpenIdForUniverse (copy), v2 (ref), p9 (copy)
				local ResolvePromptFailureResult = resolvePromptFailure(p11, SendPromptResult.getSetupError(false))
				local LifecycleParameters = PromptLifecycleTelemetryModule.getLifecycleParameters()
				
				if ResolvePromptFailureResult == nil then
					if p11 ~= nil and ((p11.status == "failed" or p11.stopReason == "error") and Observer ~= nil and Observer.onAgentTurnFailed ~= nil) then
						Observer.onAgentTurnFailed({
							application = p8.application,
							universeId = TelemetryContext.universeId,
							placeId = TelemetryContext.placeId,
							sessionId = TelemetryContext.getCasSessionId(),
							chatOpenId = ChatOpenIdForUniverse
						}, p11, false, LifecycleParameters)
					end
				elseif Observer ~= nil and Observer.onPromptFailed ~= nil then
					Observer.onPromptFailed({
						application = p8.application,
						universeId = TelemetryContext.universeId,
						placeId = TelemetryContext.placeId,
						sessionId = TelemetryContext.getCasSessionId(),
						chatOpenId = ChatOpenIdForUniverse
					}, ResolvePromptFailureResult, LifecycleParameters)
				end
				if v2 ~= nil then
					v2.stop()
					v2 = nil
				end
				PromptLifecycleTelemetryModule.finish()
				p9.onTerminal(ResolvePromptFailureResult)
			end
		}
		
		if p10 ~= nil then
			config.model = p10.model
			config.sendConfiguration = p10.sendConfiguration
			config.expectedSessionId = p10.expectedSessionId
			config.isCancelled = p10.isCancelled
		end
		SendPromptResult = TelemetryContext.sendPrompt(config)
		
		return {
			getOptimisticLocalTools = InstantiateLocalToolHandlersResult.getOptimisticLocalTools,
			getLocalToolActions = InstantiateLocalToolHandlersResult.getLocalToolActions,
			getSetupErrorKey = function(p11)
				-- upvalues: SendPromptResult (ref), Forbidden (upval), ChatStringKeys (upval), config1 (upval)
				local SetupError = SendPromptResult.getSetupError(p11)
				
				if SetupError == nil then
					return nil
				end
				local config = {
					outOfCreditsReason = nil,
					errorCode = SetupError.errorCode,
					isContentPolicy = SetupError.errorCode == Forbidden,
					setupStage = SetupError.stage
				}
				
				if config.isContentPolicy then
					return ChatStringKeys.CHAT_POLICY_REJECTION
				end
				if config.setupStage == "missing_project" then
					return ChatStringKeys.CHAT_MISSING_PROJECT
				end
				if config.errorCode ~= nil then
					local Entry = config1[config.errorCode]
					
					if Entry ~= nil then
						return Entry
					end
				end
				return ChatStringKeys.CHAT_DEFAULT_FAILURE
			end,
			start = function()
				-- upvalues: PromptLifecycleTelemetryModule (copy), v2 (ref), trackPromptActivity (upval), SendPromptResult (ref), InstantiateLocalToolHandlersResult (copy)
				PromptLifecycleTelemetryModule.start()
				
				if v2 == nil then
					v2 = trackPromptActivity(SendPromptResult, PromptLifecycleTelemetryModule, InstantiateLocalToolHandlersResult.getOptimisticLocalTools, InstantiateLocalToolHandlersResult.isWaitingOnUserInput)
				end
				SendPromptResult.start()
			end,
			stop = function()
				-- upvalues: InstantiateLocalToolHandlersResult (copy), SendPromptResult (ref)
				InstantiateLocalToolHandlersResult.stopPending()
				SendPromptResult.stop()
			end,
			reportUserStop = PromptLifecycleTelemetryModule.reportUserStop,
			hasPromptGoneOut = function(): boolean
				-- upvalues: SendPromptResult (ref)
				return SendPromptResult.getTurnHandle(false) ~= nil
			end,
			detach = function()
				-- upvalues: InstantiateLocalToolHandlersResult (copy), v2 (ref), PromptLifecycleTelemetryModule (copy)
				InstantiateLocalToolHandlersResult.detachPending()
				
				if v2 ~= nil then
					v2.stop()
					v2 = nil
				end
				PromptLifecycleTelemetryModule.finish()
			end,
			syncFromTurnState = function(p11)
				-- upvalues: InstantiateLocalToolHandlersResult (copy), v2 (ref)
				InstantiateLocalToolHandlersResult.syncFromTurnState(p11)
				
				if v2 ~= nil then
					v2.observeTurnState(p11)
				end
			end,
			trySubmitComposerText = InstantiateLocalToolHandlersResult.trySubmitComposerText,
			trySubmitAnswerText = InstantiateLocalToolHandlersResult.trySubmitAnswerText
		}
	end,
	createResumedAssistantTurn = function(p8, TelemetryContext, p9, p10, AfterSequenceId)
		-- upvalues: instantiateLocalToolHandlers (copy), ChatHostModule (copy), ChatOpenTelemetry (copy), SignalsModule (copy), ErrorCodes (copy), config (copy), Forbidden (copy), ChatStringKeys (copy), config1 (copy)
		local InstantiateLocalToolHandlersResult = instantiateLocalToolHandlers(p8, TelemetryContext, p10.onToolResultFailure, p10.shouldHandleRuntimeClientTools)
		local Observer = ChatHostModule.chatTelemetry.getObserver()
		local ChatOpenIdForUniverse = ChatOpenTelemetry.getChatOpenIdForUniverse(TelemetryContext.universeId)
		local Signal = SignalsModule.createSignal(nil)
		
		local function _()
			-- upvalues: p8 (copy), TelemetryContext (copy), ChatOpenIdForUniverse (copy)
			return {
				application = p8.application,
				universeId = TelemetryContext.universeId,
				placeId = TelemetryContext.placeId,
				sessionId = TelemetryContext.getCasSessionId(),
				chatOpenId = ChatOpenIdForUniverse
			}
		end
		
		local Flag = false
		local Flag1 = false
		local Flag2 = false
		local StartPollingActiveTurnResult: (() -> ())? = nil
		local Effect: (() -> ())? = nil
		
		local _ = function()
			-- upvalues: Effect (ref), StartPollingActiveTurnResult (ref)
			if Effect ~= nil then
				Effect()
				Effect = nil
			end
			if StartPollingActiveTurnResult ~= nil then
				StartPollingActiveTurnResult()
				StartPollingActiveTurnResult = nil
			end
		end
		
		local function finish()
			-- upvalues: Flag1 (ref), Effect (ref), StartPollingActiveTurnResult (ref), p9 (copy), Observer (copy), p8 (copy), TelemetryContext (copy), ChatOpenIdForUniverse (copy), p10 (copy), ErrorCodes (upval), config (upval), Forbidden (upval), ChatStringKeys (upval), config1 (upval)
			if Flag1 then return end
			Flag1 = true
			
			if Effect ~= nil then
				Effect()
				Effect = nil
			end
			if StartPollingActiveTurnResult ~= nil then
				StartPollingActiveTurnResult()
				StartPollingActiveTurnResult = nil
			end
			local StateResult = p9.state(false)
			
			if (StateResult.status == "failed" or StateResult.stopReason == "error") and StateResult.requestId == nil and Observer ~= nil and Observer.onAgentTurnFailed ~= nil then
				Observer.onAgentTurnFailed({
					application = p8.application,
					universeId = TelemetryContext.universeId,
					placeId = TelemetryContext.placeId,
					sessionId = TelemetryContext.getCasSessionId(),
					chatOpenId = ChatOpenIdForUniverse
				}, StateResult, true, nil)
			end
			local OnTerminalFunction: (any) -> () = p10.onTerminal
			local v2 = nil
			
			if StateResult == nil then
				v2 = nil
			elseif StateResult.status == "failed" then
				local config2 = { errorCode = StateResult.errorCode }
				local FundingReason = nil
				
				if StateResult.errorCode == ErrorCodes.OutOfCredits then
					FundingReason = StateResult.fundingReason
					
					if not FundingReason then
						local Error = StateResult.error
						FundingReason = if Error == nil then nil else config[Error]
					end
				else
					FundingReason = nil
				end
				config2.outOfCreditsReason = FundingReason
				config2.isContentPolicy = StateResult.errorCode == Forbidden
				config2.requestFailure = StateResult.requestFailure
				local CHATPOLICYREJECTION = nil
				repeat
					if config2.isContentPolicy then
						CHATPOLICYREJECTION = ChatStringKeys.CHAT_POLICY_REJECTION
						break
					end
					if config2.setupStage == "missing_project" then
						CHATPOLICYREJECTION = ChatStringKeys.CHAT_MISSING_PROJECT
						break
					end
					if config2.errorCode ~= nil then
						local Entry = config1[config2.errorCode]
						
						if Entry ~= nil then
							CHATPOLICYREJECTION = Entry
							break
						end
					end
					CHATPOLICYREJECTION = ChatStringKeys.CHAT_DEFAULT_FAILURE
				until true
				config2.errorCopyKey = CHATPOLICYREJECTION
				v2 = config2
			else
				v2 = nil
			end
			OnTerminalFunction(v2)
		end
		
		return {
			getOptimisticLocalTools = InstantiateLocalToolHandlersResult.getOptimisticLocalTools,
			getLocalToolActions = InstantiateLocalToolHandlersResult.getLocalToolActions,
			getSetupErrorKey = function(p11)
				-- upvalues: Signal (copy)
				return Signal(p11)
			end,
			start = function()
				-- upvalues: Flag (ref), Observer (copy), p8 (copy), TelemetryContext (copy), ChatOpenIdForUniverse (copy), AfterSequenceId (copy), StartPollingActiveTurnResult (ref), Effect (ref), SignalsModule (upval), p9 (copy), finish (copy)
				if Flag then return end
				Flag = true
				local config = {
					onDroppedChatMessage = function(MessageId, p11)
						-- upvalues: Observer (upval), p8 (upval), TelemetryContext (upval), ChatOpenIdForUniverse (upval)
						if Observer ~= nil and Observer.onDroppedChatMessage ~= nil then
							Observer.onDroppedChatMessage({
								application = p8.application,
								universeId = TelemetryContext.universeId,
								placeId = TelemetryContext.placeId,
								sessionId = TelemetryContext.getCasSessionId(),
								chatOpenId = ChatOpenIdForUniverse,
								messageId = MessageId
							}, MessageId, p11)
						end
					end
				}
				
				if AfterSequenceId ~= nil then
					config.afterSequenceId = AfterSequenceId
				end
				StartPollingActiveTurnResult = TelemetryContext.startPollingActiveTurn(config)
				Effect = SignalsModule.createEffect(function(p11)
					-- upvalues: p9 (upval), finish (upval)
					if p9.state(p11).isDone then
						finish()
					end
				end)
			end,
			stop = function()
				-- upvalues: Flag1 (ref), Effect (ref), StartPollingActiveTurnResult (ref), InstantiateLocalToolHandlersResult (copy), p9 (copy)
				Flag1 = true
				
				if Effect ~= nil then
					Effect()
					Effect = nil
				end
				if StartPollingActiveTurnResult ~= nil then
					StartPollingActiveTurnResult()
					StartPollingActiveTurnResult = nil
				end
				InstantiateLocalToolHandlersResult.stopPending()
				p9.cancel()
			end,
			reportUserStop = function()
				-- upvalues: Flag1 (ref), Flag2 (ref), Observer (copy), p8 (copy), TelemetryContext (copy), ChatOpenIdForUniverse (copy)
				if Flag1 or Flag2 then return end
				Flag2 = true
				
				if Observer ~= nil and Observer.onPromptStopped ~= nil then
					Observer.onPromptStopped({
						application = p8.application,
						universeId = TelemetryContext.universeId,
						placeId = TelemetryContext.placeId,
						sessionId = TelemetryContext.getCasSessionId(),
						chatOpenId = ChatOpenIdForUniverse
					}, true, nil)
				end
			end,
			detach = function()
				-- upvalues: Flag1 (ref), Effect (ref), StartPollingActiveTurnResult (ref), InstantiateLocalToolHandlersResult (copy)
				Flag1 = true
				
				if Effect ~= nil then
					Effect()
					Effect = nil
				end
				if StartPollingActiveTurnResult ~= nil then
					StartPollingActiveTurnResult()
					StartPollingActiveTurnResult = nil
				end
				InstantiateLocalToolHandlersResult.detachPending()
			end,
			syncFromTurnState = InstantiateLocalToolHandlersResult.syncFromTurnState,
			trySubmitComposerText = InstantiateLocalToolHandlersResult.trySubmitComposerText,
			trySubmitAnswerText = InstantiateLocalToolHandlersResult.trySubmitAnswerText
		}
	end,
	getPromptFailureErrorKey = function(p8)
		-- upvalues: ChatStringKeys (copy), config1 (copy)
		if p8.isContentPolicy then
			return ChatStringKeys.CHAT_POLICY_REJECTION
		end
		if p8.setupStage == "missing_project" then
			return ChatStringKeys.CHAT_MISSING_PROJECT
		end
		if p8.errorCode ~= nil then
			local Entry = config1[p8.errorCode]
			
			if Entry ~= nil then
				return Entry
			end
		end
		return ChatStringKeys.CHAT_DEFAULT_FAILURE
	end,
	getToolResultFailureErrorKey = function(ErrorCode)
		-- upvalues: Forbidden (copy), ChatStringKeys (copy), config1 (copy)
		local config = {
			outOfCreditsReason = nil,
			setupStage = nil,
			errorCode = ErrorCode,
			isContentPolicy = ErrorCode == Forbidden
		}
		
		if config.isContentPolicy then
			return ChatStringKeys.CHAT_POLICY_REJECTION
		end
		if config.setupStage == "missing_project" then
			return ChatStringKeys.CHAT_MISSING_PROJECT
		end
		if config.errorCode ~= nil then
			local Entry = config1[config.errorCode]
			
			if Entry ~= nil then
				return Entry
			end
		end
		return ChatStringKeys.CHAT_DEFAULT_FAILURE
	end
}