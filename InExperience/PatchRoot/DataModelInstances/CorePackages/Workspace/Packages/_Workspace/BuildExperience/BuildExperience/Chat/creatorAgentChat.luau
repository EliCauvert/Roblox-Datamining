local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperiencePromptQueueModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local FFlagSendTemplateContextWithPromptModule = require(BuildExperience.Flags.FFlagSendTemplateContextWithPrompt)
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsModule = require(Parent.Signals)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperiencePromptFailureTelemetry = SharedFlagsModule.FFlagBuildExperiencePromptFailureTelemetry
local FFlagBuildExperienceLibrary = SharedFlagsModule.FFlagBuildExperienceLibrary
local FFlagBuildExperienceManageDevProductModule = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local _ = require(script.Parent.chatTypes)
local ChatConstantsModule = require(script.Parent.chatConstants)
local _ = require(script.Parent.beginBuildModelSend)
local AskUserControllerModule = require(script.Parent.askUserController)
local ClientDataModelControllerModule = require(script.Parent.clientDataModelController)
local ClientLogsControllerModule = require(script.Parent.clientLogsController)
local LocalToolOverlayModule = require(script.Parent.localToolOverlay)
local _ = require(script.Parent.ftuxChipSelection)
local IsWaitingOnUserInputModule = require(script.Parent.isWaitingOnUserInput)
local ProposePlanControllerModule = require(script.Parent.proposePlanController)
local AskManageDevProductControllerModule = if FFlagBuildExperienceManageDevProductModule then require(script.Parent.askManageDevProductController) else nil
local FFlagBuildExperienceManageDevProductModule1 = SharedFlagsModule.FFlagBuildExperienceManageGamePass and FFlagBuildExperienceManageDevProductModule
local AskManageGamePassControllerModule = if FFlagBuildExperienceManageDevProductModule1 then require(script.Parent.askManageGamePassController) else nil
local FFlagBuildExperienceManageDevProductModule2 = SharedFlagsModule.FFlagBuildExperienceManageSubscription and FFlagBuildExperienceManageDevProductModule
local FFlagBuildExperienceManageDevProductModule1_1 = FFlagBuildExperienceManageDevProductModule1 or FFlagBuildExperienceManageDevProductModule2
local AskManageSubscriptionControllerModule = if FFlagBuildExperienceManageDevProductModule2 then require(script.Parent.askManageSubscriptionController) else nil
local UnifiedMonetizationToolModule = require(script.Parent.unifiedMonetizationTool)
local CreatePromptLifecycleTelemetryModule = require(BuildExperience.Telemetry.createPromptLifecycleTelemetry)
local _ = require(BuildExperience.Telemetry.getAttachmentEventParameters)
local FFlagBuildChatPromptAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatPromptAttachmentTelemetry)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceHistoryPollTelemetry = SharedFlagsModule.FFlagBuildExperienceHistoryPollTelemetry
local FFlagBuildExperienceChatOpenIdModule = require(BuildExperience.Flags.FFlagBuildExperienceChatOpenId)
local FFlagBuildExperiencePaywallBlockTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperiencePaywallBlockTelemetry)
local FFlagBuildExperiencePromptIsInExperienceTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptIsInExperienceTelemetry)
local StudioAskUserTool = CreatorAgentChatModule.StudioAskUserTool
local StudioClientDataModelTools = CreatorAgentChatModule.StudioClientDataModelTools
local StudioClientLogsTool = CreatorAgentChatModule.StudioClientLogsTool
local StudioProposePlanTool = CreatorAgentChatModule.StudioProposePlanTool
local StudioManageDevProductTool = CreatorAgentChatModule.StudioManageDevProductTool
local StudioManageGamePassTool = CreatorAgentChatModule.StudioManageGamePassTool
local StudioManageSubscriptionTool = CreatorAgentChatModule.StudioManageSubscriptionTool
local Debug = CreatorAgentChatModule.debug
local TurnStateReducer = CreatorAgentChatModule.TurnStateReducer
local ErrorCodes = CreatorAgentChatModule.ErrorCodes
local Forbidden = ErrorCodes.Forbidden
local config = {
	FreeTrialExhausted = "FreeTrialExhausted",
	DailyLimitReached = "DailyLimitReached",
	InsufficientRobuxBalance = "InsufficientRobuxBalance"
}
local config1 = {
	[ErrorCodes.InvalidParams] = LocalizationStringsModule.CHAT_ERROR_INVALID_PARAMS,
	[ErrorCodes.Unauthorized] = LocalizationStringsModule.CHAT_ERROR_UNAUTHORIZED,
	[ErrorCodes.Forbidden] = LocalizationStringsModule.CHAT_ERROR_FORBIDDEN,
	[ErrorCodes.NotFound] = LocalizationStringsModule.CHAT_ERROR_NOT_FOUND,
	[ErrorCodes.Conflict] = LocalizationStringsModule.CHAT_ERROR_CONFLICT,
	[ErrorCodes.Gone] = LocalizationStringsModule.CHAT_ERROR_GONE,
	[ErrorCodes.UpstreamUnavailable] = LocalizationStringsModule.CHAT_ERROR_UPSTREAM_UNAVAILABLE,
	[ErrorCodes.InternalError] = LocalizationStringsModule.CHAT_ERROR_INTERNAL,
	[ErrorCodes.OutOfCredits] = LocalizationStringsModule.CHAT_ERROR_OUT_OF_CREDITS
}

local function _(p1)
	-- upvalues: config (copy)
	return if p1 == nil then nil else config[p1]
end

local function resolvePromptFailure(StateResult, SetupError)
	-- upvalues: FFlagBuildExperiencePromptFailureTelemetry (copy), FFlagBuildExperiencePaywallBlockTelemetryModule (copy), FFlagBuildExperiencePromptQueueModule (copy), ErrorCodes (copy), FFlagBuildExperienceModelPickerModule (copy), config (copy), Forbidden (copy)
	if StateResult == nil then
		return if SetupError == nil then nil else {
			outOfCreditsReason = nil,
			isContentPolicy = false,
			errorCode = SetupError.errorCode,
			setupStage = SetupError.stage,
			requestFailure = if FFlagBuildExperiencePromptFailureTelemetry then SetupError.requestFailure else nil,
			fundingReason = if FFlagBuildExperiencePaywallBlockTelemetryModule then SetupError.fundingReason else nil,
			fundingDetails = if FFlagBuildExperiencePaywallBlockTelemetryModule then SetupError.fundingDetails else nil
		}
	end
	if StateResult.status ~= "failed" then
		return nil
	end
	local Match = nil
	if FFlagBuildExperiencePromptQueueModule then
		local ErrorCode = StateResult.errorCode
		local Error: string = StateResult.error
		Match = if ErrorCode == ErrorCodes.Conflict or ErrorCode == ErrorCodes.Forbidden then if Error == nil then nil else string.match(Error, "^queued prompt refused: ([%w_]+)$") else nil
	else
		Match = nil
	end
	local config1 = { errorCode = StateResult.errorCode }
	local FundingReason = nil
	
	if StateResult.errorCode == ErrorCodes.OutOfCredits then
		FundingReason = if FFlagBuildExperienceModelPickerModule then StateResult.fundingReason else nil
		
		if not FundingReason then
			local Error = StateResult.error
			FundingReason = if Error == nil then nil else config[Error]
		end
	else
		FundingReason = nil
	end
	config1.outOfCreditsReason = FundingReason
	config1.isContentPolicy = StateResult.errorCode == Forbidden and Match == nil
	config1.queueConflictReason = Match
	config1.requestFailure = if FFlagBuildExperiencePromptFailureTelemetry then StateResult.requestFailure else nil
	config1.fundingDetails = if FFlagBuildExperiencePaywallBlockTelemetryModule then StateResult.fundingDetails else nil
	
	return config1
end

local _ = function(p1, ModelTier, p2, p3)
	if ModelTier ~= nil then
		p1.modelTier = ModelTier
	end
	if p2 ~= nil then
		p1.requiredRobux = tostring(p2)
	end
	if p3 ~= nil then
		p1.availableRobux = tostring(p3)
	end
end

local function getPromptFailureTelemetryParameters(p1)
	-- upvalues: FFlagBuildExperiencePaywallBlockTelemetryModule (copy)
	local config = { isContentPolicy = tostring(p1.isContentPolicy) }
	
	if p1.errorCode ~= nil then
		config.errorCode = tostring(p1.errorCode)
	end
	if p1.outOfCreditsReason == nil then
		if FFlagBuildExperiencePaywallBlockTelemetryModule and p1.fundingReason ~= nil then
			config.outOfCreditsReason = p1.fundingReason
		end
	else
		config.outOfCreditsReason = p1.outOfCreditsReason
	end
	if p1.setupStage ~= nil then
		config.setupStage = p1.setupStage
	end
	if FFlagBuildExperiencePaywallBlockTelemetryModule then
		local FundingDetails = p1.fundingDetails
		
		if FundingDetails ~= nil then
			local Model = FundingDetails.model
			local RequiredRobux = FundingDetails.requiredRobux
			local AvailableRobux = FundingDetails.availableRobux
			
			if Model ~= nil then
				config.modelTier = Model
			end
			if RequiredRobux ~= nil then
				config.requiredRobux = tostring(RequiredRobux)
			end
			if AvailableRobux ~= nil then
				config.availableRobux = tostring(AvailableRobux)
			end
		end
	end
	return config
end

local _ = function(p1)
	local config = {
		pollTrigger = p1.pollTrigger,
		appliedFromThisPoll = tostring(p1.appliedFromThisPoll)
	}
	
	if p1.priorSequenceId ~= nil then
		config.priorSequenceId = tostring(p1.priorSequenceId)
	end
	return config
end

local _ = function(p1, p2)
	-- upvalues: LocalizationStringsModule (copy), config1 (copy)
	local RequestFailure = p2.requestFailure
	local CHATPOLICYREJECTION = nil
	
	if RequestFailure ~= nil then
		p1.failureKind = RequestFailure.kind
		
		if RequestFailure.httpStatusCode ~= nil then
			p1.httpStatusCode = tostring(RequestFailure.httpStatusCode)
		end
	end
	repeat
		if p2.isContentPolicy then
			CHATPOLICYREJECTION = LocalizationStringsModule.CHAT_POLICY_REJECTION
			break
		end
		if p2.setupStage == "missing_project" then
			CHATPOLICYREJECTION = LocalizationStringsModule.CHAT_MISSING_PROJECT
			break
		end
		if p2.errorCode ~= nil then
			local Entry = config1[p2.errorCode]
			
			if Entry ~= nil then
				CHATPOLICYREJECTION = Entry
				break
			end
		end
		CHATPOLICYREJECTION = LocalizationStringsModule.CHAT_DEFAULT_FAILURE
	until true
	p1.errorCopyKey = CHATPOLICYREJECTION
end

local _ = function(p1, List)
	for i, value in List do
		p1[i] = value
	end
end

local _ = function(p2)
	local config = { status = p2.status }
	
	if p2.stopReason ~= nil then
		config.stopReason = p2.stopReason
	end
	if p2.errorCode ~= nil then
		config.errorCode = tostring(p2.errorCode)
	end
	return config
end

local config2 = {
	agent_message = true,
	agent_message_chunk = true,
	tool_call_update = true,
	tool_call_content_chunk = true
}
local config3 = { tool_call_update = true, tool_call_content_chunk = true }

local function trackPromptActivity(SendPromptResult, p2, Callback)
	-- upvalues: TurnStateReducer (copy), config2 (copy), config3 (copy), IsWaitingOnUserInputModule (copy), SignalsModule (copy)
	local EmptyTurnState = TurnStateReducer.createEmptyTurnState("", nil)
	local HasResponse = false
	local IsWaitingOnUser = false
	local TurnHandle = nil
	local OnUpdateResult = nil
	
	local function _()
		-- upvalues: p2 (copy), HasResponse (ref), IsWaitingOnUser (ref)
		p2.markActivity({
			hasResponse = HasResponse,
			isWaitingOnUser = IsWaitingOnUser
		})
	end
	
	local function onUpdate(p3, SequenceNumber)
		-- upvalues: config2 (upval), HasResponse (ref), config3 (upval), EmptyTurnState (ref), TurnStateReducer (upval), IsWaitingOnUser (ref), IsWaitingOnUserInputModule (upval), Callback (copy), p2 (copy)
		if config2[p3.sessionUpdate] == true then
			HasResponse = true
		end
		if config3[p3.sessionUpdate] == true then
			EmptyTurnState = TurnStateReducer.applySessionUpdate(EmptyTurnState, p3, { sequenceNumber = SequenceNumber })
			IsWaitingOnUser = IsWaitingOnUserInputModule(EmptyTurnState, Callback(false).submittedToolCallIds)
		end
		p2.markActivity({
			hasResponse = HasResponse,
			isWaitingOnUser = IsWaitingOnUser
		})
	end
	
	local Effect = SignalsModule.createEffect(function(p3)
		-- upvalues: SendPromptResult (copy), Callback (copy), TurnHandle (ref), OnUpdateResult (ref), onUpdate (copy), IsWaitingOnUserInputModule (upval), EmptyTurnState (ref), IsWaitingOnUser (ref), p2 (copy), HasResponse (ref)
		local TurnHandle1 = SendPromptResult.getTurnHandle(p3)
		local SubmittedToolCallIds = Callback(p3).submittedToolCallIds
		
		if TurnHandle1 ~= nil and TurnHandle1 ~= TurnHandle and TurnHandle1.onUpdate ~= nil then
			TurnHandle = TurnHandle1
			OnUpdateResult = TurnHandle1.onUpdate(onUpdate)
		end
		local IsWaitingOnUserInputModule1 = IsWaitingOnUserInputModule(EmptyTurnState, SubmittedToolCallIds)
		
		if IsWaitingOnUserInputModule1 ~= IsWaitingOnUser then
			IsWaitingOnUser = IsWaitingOnUserInputModule1
			p2.markActivity({
				hasResponse = HasResponse,
				isWaitingOnUser = IsWaitingOnUser
			})
		end
	end)
	
	return function()
		-- upvalues: Effect (copy), OnUpdateResult (ref)
		Effect()
		
		if OnUpdateResult ~= nil then
			OnUpdateResult()
			OnUpdateResult = nil
		end
	end
end

local _ = function(p2): boolean
	return p2.status == "failed" or p2.stopReason == "error"
end

local _ = function(p2)
	-- upvalues: LocalizationStringsModule (copy), config1 (copy)
	local config = {
		isContentPolicy = false,
		errorCode = p2.errorCode,
		setupStage = p2.stage
	}
	
	if config.isContentPolicy then
		return LocalizationStringsModule.CHAT_POLICY_REJECTION
	end
	if config.setupStage == "missing_project" then
		return LocalizationStringsModule.CHAT_MISSING_PROJECT
	end
	if config.errorCode ~= nil then
		local Entry = config1[config.errorCode]
		
		if Entry ~= nil then
			return Entry
		end
	end
	return LocalizationStringsModule.CHAT_DEFAULT_FAILURE
end

local function createLocalToolControllers(p2, p3, p4)
	-- upvalues: LocalToolOverlayModule (copy), AskUserControllerModule (copy), ProposePlanControllerModule (copy), ClientLogsControllerModule (copy), ClientDataModelControllerModule (copy), AskManageDevProductControllerModule (copy), UnifiedMonetizationToolModule (copy), FFlagBuildExperienceManageDevProductModule1 (copy), AskManageGamePassControllerModule (copy), FFlagBuildExperienceManageDevProductModule2 (copy), AskManageSubscriptionControllerModule (copy), FFlagBuildExperienceManageDevProductModule1_1 (copy)
	local t = {}
	local LocalToolOverlayModuleResult = LocalToolOverlayModule()
	local AskUserControllerModuleResult = AskUserControllerModule(p2, t, LocalToolOverlayModuleResult, p3)
	local ProposePlanControllerModuleResult = ProposePlanControllerModule(p2, t, LocalToolOverlayModuleResult, p3)
	local ClientLogsControllerModuleResult = ClientLogsControllerModule(p2, t, p4)
	local ClientDataModelControllerModuleResult = ClientDataModelControllerModule(p2, t, p4)
	local AskManageDevProductControllerModuleResult = if AskManageDevProductControllerModule == nil then nil else AskManageDevProductControllerModule(p2, t, LocalToolOverlayModuleResult, p3, UnifiedMonetizationToolModule.toolsByKind.developerProduct)
	local List = {}
	
	if FFlagBuildExperienceManageDevProductModule1 then
		table.insert(List, AskManageGamePassControllerModule(p2, t, LocalToolOverlayModuleResult, p3))
	end
	if FFlagBuildExperienceManageDevProductModule2 then
		table.insert(List, AskManageSubscriptionControllerModule(p2, t, LocalToolOverlayModuleResult, p3))
	end
	return {
		getOptimisticLocalTools = LocalToolOverlayModuleResult.getOptimisticLocalTools,
		getLocalToolActions = LocalToolOverlayModuleResult.getLocalToolActions,
		hasDisplayedAnswerStack = AskUserControllerModuleResult.hasDisplayedAnswerStack,
		syncFromTurnState = function(p5)
			-- upvalues: AskUserControllerModuleResult (copy), ProposePlanControllerModuleResult (copy), ClientLogsControllerModuleResult (copy), ClientDataModelControllerModuleResult (copy), AskManageDevProductControllerModuleResult (copy), FFlagBuildExperienceManageDevProductModule1_1 (upval), List (copy)
			AskUserControllerModuleResult.syncAnswerStack(p5)
			ProposePlanControllerModuleResult.syncPlanProposal(p5)
			ClientLogsControllerModuleResult.syncClientLogsRequest(p5)
			ClientDataModelControllerModuleResult.syncClientDataModelRequests(p5)
			
			if AskManageDevProductControllerModuleResult ~= nil then
				AskManageDevProductControllerModuleResult.syncManageDevProductRequests(p5)
			end
			if FFlagBuildExperienceManageDevProductModule1_1 then
				for _, value in List do
					value.syncRequests(p5)
				end
			end
		end,
		trySubmitComposerText = function(p6)
			-- upvalues: FFlagBuildExperienceManageDevProductModule1_1 (upval), AskUserControllerModuleResult (copy), ProposePlanControllerModuleResult (copy), AskManageDevProductControllerModuleResult (copy), List (copy)
			if not FFlagBuildExperienceManageDevProductModule1_1 then
				return AskUserControllerModuleResult.trySubmitComposerText(p6) or (ProposePlanControllerModuleResult.trySubmitComposerText(p6) or AskManageDevProductControllerModuleResult ~= nil and AskManageDevProductControllerModuleResult.trySubmitComposerText(p6))
			end
			if AskUserControllerModuleResult.trySubmitComposerText(p6) or ProposePlanControllerModuleResult.trySubmitComposerText(p6) or AskManageDevProductControllerModuleResult ~= nil and AskManageDevProductControllerModuleResult.trySubmitComposerText(p6) then
				return true
			end
			for _, value in List do
				if value.trySubmitComposerText(p6) then
					return true
				end
			end
			return false
		end,
		trySubmitAnswerText = AskUserControllerModuleResult.trySubmitAnswerText,
		stopPending = function()
			-- upvalues: AskUserControllerModuleResult (copy), ProposePlanControllerModuleResult (copy), ClientDataModelControllerModuleResult (copy), AskManageDevProductControllerModuleResult (copy), FFlagBuildExperienceManageDevProductModule1_1 (upval), List (copy)
			AskUserControllerModuleResult.stopPendingAnswer()
			ProposePlanControllerModuleResult.stopPendingPlan()
			ClientDataModelControllerModuleResult.revokePending()
			
			if AskManageDevProductControllerModuleResult ~= nil then
				AskManageDevProductControllerModuleResult.stopPending()
			end
			if FFlagBuildExperienceManageDevProductModule1_1 then
				for _, value in List do
					value.stopPending()
				end
			end
		end
	}
end

return {
	createLiveAssistantTurn = function(p7, Prompt, Callback, p8, p9, Callback2, Callback3, SendConfiguration, ExpectedSessionId, IsCancelled, p10, p11, p12)
		-- upvalues: createLocalToolControllers (copy), FFlagBuildExperienceChatOpenIdModule (copy), CreatorAgentChatModule (copy), StudioAskUserTool (copy), StudioProposePlanTool (copy), StudioClientLogsTool (copy), StudioClientDataModelTools (copy), UnifiedMonetizationToolModule (copy), FFlagBuildExperienceManageDevProductModule (copy), StudioManageDevProductTool (copy), FFlagBuildExperienceManageDevProductModule1 (copy), StudioManageGamePassTool (copy), FFlagBuildExperienceManageDevProductModule2 (copy), StudioManageSubscriptionTool (copy), FFlagSendTemplateContextWithPromptModule (copy), FFlagBuildExperiencePromptQueueModule (copy), FFlagBuildExperiencePromptFailureTelemetry (copy), CreatePromptLifecycleTelemetryModule (copy), FFlagBuildChatPromptAttachmentTelemetryModule (copy), SendBuildExperienceEventModule (copy), FFlagBuildExperienceHistoryPollTelemetry (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (copy), FFlagBuildExperienceLibrary (copy), resolvePromptFailure (copy), Debug (copy), getPromptFailureTelemetryParameters (copy), LocalizationStringsModule (copy), config1 (copy), FFlagBuildExperienceModelPickerModule (copy), trackPromptActivity (copy)
		local LocalToolControllers = createLocalToolControllers(p7, p8, p9)
		local UniverseId = p7.universeId
		local ChatOpenIdForUniverse = if FFlagBuildExperienceChatOpenIdModule then CreatorAgentChatModule.chatOpenTelemetry.getChatOpenIdForUniverse(UniverseId) else nil
		local List = {
			StudioAskUserTool.LOCAL_TOOL_DEFINITION,
			StudioProposePlanTool.LOCAL_TOOL_DEFINITION,
			StudioClientLogsTool.LOCAL_TOOL_DEFINITION
		}
		table.insert(List, StudioClientDataModelTools.SEARCH_LOCAL_TOOL_DEFINITION)
		table.insert(List, StudioClientDataModelTools.INSPECT_LOCAL_TOOL_DEFINITION)
		
		if UnifiedMonetizationToolModule.localToolDefinition == nil then
			if FFlagBuildExperienceManageDevProductModule then
				table.insert(List, StudioManageDevProductTool.LOCAL_TOOL_DEFINITION)
			end
			if FFlagBuildExperienceManageDevProductModule1 then
				table.insert(List, StudioManageGamePassTool.LOCAL_TOOL_DEFINITION)
			end
			if FFlagBuildExperienceManageDevProductModule2 then
				table.insert(List, StudioManageSubscriptionTool.LOCAL_TOOL_DEFINITION)
			end
		else
			table.insert(List, UnifiedMonetizationToolModule.localToolDefinition)
		end
		local PromptMeta = {
			_roblox = {
				application = "build-on-mobile",
				localTools = List,
				providerConfig = { universeId = UniverseId },
				ftux = if FFlagSendTemplateContextWithPromptModule then p10 else nil
			}
		}
		
		if FFlagBuildExperiencePromptQueueModule and p11 ~= nil and p11.queueMarker == true and p7.getQueueCapability ~= nil and CreatorAgentChatModule.ServerQueue.serverQueueMode.isActive(p7.getQueueCapability(false), false) then
			PromptMeta._roblox.queue = CreatorAgentChatModule.ServerQueue.QUEUE_CLIENT_MARKER
			
			if p11 ~= nil and p11.queueClaimId ~= nil then
				PromptMeta._roblox.queueClaim = { claimId = p11.queueClaimId }
			end
		end
		local PromptLifecycleTelemetryModule = if FFlagBuildExperiencePromptFailureTelemetry then CreatePromptLifecycleTelemetryModule(function()
			-- upvalues: UniverseId (copy), p7 (copy), ChatOpenIdForUniverse (copy)
			return {
				universeId = UniverseId,
				placeId = p7.placeId,
				conversationId = p7.getCasSessionId(),
				chatOpenId = ChatOpenIdForUniverse
			}
		end, if FFlagBuildChatPromptAttachmentTelemetryModule then p12 else nil) else nil
		local Flag = false
		local SendPromptResult1 = nil
		local Callback1: (() -> ())? = nil
		
		local function _(p13)
			-- upvalues: Callback1 (ref)
			if Callback1 ~= nil then
				Callback1()
				Callback1 = nil
			end
			p13.finish()
		end
		
		local config = {
			prompt = Prompt,
			promptMeta = PromptMeta,
			onDroppedChatMessage = function(MessageId, p13)
				-- upvalues: UniverseId (copy), p7 (copy), ChatOpenIdForUniverse (copy), SendBuildExperienceEventModule (upval), FFlagBuildExperienceHistoryPollTelemetry (upval)
				local v1 = "DROPPED_CHAT_MESSAGE"
				local config = {
					universeId = UniverseId,
					placeId = p7.placeId,
					conversationId = p7.getCasSessionId(),
					chatOpenId = ChatOpenIdForUniverse,
					messageId = MessageId
				}
				local v2 = nil
				
				if FFlagBuildExperienceHistoryPollTelemetry and p13 ~= nil then
					v2 = {
						pollTrigger = p13.pollTrigger,
						appliedFromThisPoll = tostring(p13.appliedFromThisPoll)
					}
					
					if p13.priorSequenceId ~= nil then
						v2.priorSequenceId = tostring(p13.priorSequenceId)
					end
				else
					v2 = nil
				end
				SendBuildExperienceEventModule(v1, config, v2)
			end,
			onReceived = function(TurnId)
				-- upvalues: Flag (ref), SendBuildExperienceEventModule (upval), UniverseId (copy), p7 (copy), ChatOpenIdForUniverse (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), Callback2 (copy)
				if not Flag then
					SendBuildExperienceEventModule("SEND_PROMPT_RECIEVED", {
						universeId = UniverseId,
						placeId = p7.placeId,
						conversationId = p7.getCasSessionId(),
						chatOpenId = ChatOpenIdForUniverse,
						turnId = TurnId
					}, if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then {
						isInExperience = if game.GameId == 0 then "false" else "true"
					} else nil)
				end
				if Callback2 ~= nil then
					Callback2(TurnId)
				end
			end,
			onAccepted = if FFlagBuildExperienceLibrary and Callback3 ~= nil then function()
				-- upvalues: Flag (ref), SendBuildExperienceEventModule (upval), UniverseId (copy), p7 (copy), ChatOpenIdForUniverse (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), Callback3 (copy)
				Flag = true
				SendBuildExperienceEventModule("SEND_PROMPT_RECIEVED", {
					universeId = UniverseId,
					placeId = p7.placeId,
					conversationId = p7.getCasSessionId(),
					chatOpenId = ChatOpenIdForUniverse
				}, if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then {
					isInExperience = if game.GameId == 0 then "false" else "true"
				} else nil)
				Callback3()
			end else nil,
			onCompleted = function(p13)
				-- upvalues: resolvePromptFailure (upval), SendPromptResult1 (ref), Debug (upval), UniverseId (copy), p7 (copy), getPromptFailureTelemetryParameters (upval), FFlagBuildExperiencePromptFailureTelemetry (upval), PromptLifecycleTelemetryModule (copy), LocalizationStringsModule (upval), config1 (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), ChatOpenIdForUniverse (copy), Callback1 (ref), FFlagBuildExperiencePromptQueueModule (upval), p11 (copy), Callback (copy)
				local ResolvePromptFailureResult = resolvePromptFailure(p13, SendPromptResult1.getSetupError(false))
				
				if ResolvePromptFailureResult == nil then
					if FFlagBuildExperiencePromptFailureTelemetry and PromptLifecycleTelemetryModule ~= nil and p13 ~= nil and (p13.status == "failed" or p13.stopReason == "error") then
						local config = { status = p13.status }
						
						if p13.stopReason ~= nil then
							config.stopReason = p13.stopReason
						end
						if p13.errorCode ~= nil then
							config.errorCode = tostring(p13.errorCode)
						end
						for i1, value1 in PromptLifecycleTelemetryModule.getLifecycleParameters() do
							config[i1] = value1
						end
						if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
							config.isInExperience = if game.GameId == 0 then "false" else "true"
						end
						SendBuildExperienceEventModule("AGENT_TURN_FAILED", {
							universeId = UniverseId,
							placeId = p7.placeId,
							conversationId = p7.getCasSessionId(),
							chatOpenId = ChatOpenIdForUniverse
						}, config)
					end
				else
					Debug.log("info", "prompt send failed", {
						errorCode = ResolvePromptFailureResult.errorCode,
						isContentPolicy = ResolvePromptFailureResult.isContentPolicy,
						setupStage = ResolvePromptFailureResult.setupStage,
						universeId = UniverseId,
						placeId = p7.placeId
					})
					local PromptFailureTelemetryParameters = getPromptFailureTelemetryParameters(ResolvePromptFailureResult)
					
					if FFlagBuildExperiencePromptFailureTelemetry and PromptLifecycleTelemetryModule ~= nil then
						local RequestFailure = ResolvePromptFailureResult.requestFailure
						local CHATPOLICYREJECTION = nil
						
						if RequestFailure ~= nil then
							PromptFailureTelemetryParameters.failureKind = RequestFailure.kind
							
							if RequestFailure.httpStatusCode ~= nil then
								PromptFailureTelemetryParameters.httpStatusCode = tostring(RequestFailure.httpStatusCode)
							end
						end
						repeat
							if ResolvePromptFailureResult.isContentPolicy then
								CHATPOLICYREJECTION = LocalizationStringsModule.CHAT_POLICY_REJECTION
								break
							end
							if ResolvePromptFailureResult.setupStage == "missing_project" then
								CHATPOLICYREJECTION = LocalizationStringsModule.CHAT_MISSING_PROJECT
								break
							end
							if ResolvePromptFailureResult.errorCode ~= nil then
								local Entry = config1[ResolvePromptFailureResult.errorCode]
								
								if Entry ~= nil then
									CHATPOLICYREJECTION = Entry
									break
								end
							end
							CHATPOLICYREJECTION = LocalizationStringsModule.CHAT_DEFAULT_FAILURE
						until true
						PromptFailureTelemetryParameters.errorCopyKey = CHATPOLICYREJECTION
						
						for i, value in PromptLifecycleTelemetryModule.getLifecycleParameters() do
							PromptFailureTelemetryParameters[i] = value
						end
					end
					if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
						PromptFailureTelemetryParameters.isInExperience = if game.GameId == 0 then "false" else "true"
					end
					SendBuildExperienceEventModule("SEND_PROMPT_FAILED", {
						universeId = UniverseId,
						placeId = p7.placeId,
						conversationId = p7.getCasSessionId(),
						chatOpenId = ChatOpenIdForUniverse
					}, PromptFailureTelemetryParameters)
				end
				if FFlagBuildExperiencePromptFailureTelemetry and PromptLifecycleTelemetryModule ~= nil then
					if Callback1 ~= nil then
						Callback1()
						Callback1 = nil
					end
					PromptLifecycleTelemetryModule.finish()
				end
				if FFlagBuildExperiencePromptQueueModule and p11 ~= nil and p11.onCompleted ~= nil then
					p11.onCompleted(p13, ResolvePromptFailureResult)
				end
				Callback(ResolvePromptFailureResult)
			end
		}
		
		if FFlagBuildExperienceModelPickerModule then
			config.sendConfiguration = SendConfiguration
			config.expectedSessionId = ExpectedSessionId
			config.isCancelled = IsCancelled
		end
		SendPromptResult1 = p7.sendPrompt(config)
		
		return {
			getOptimisticLocalTools = LocalToolControllers.getOptimisticLocalTools,
			getLocalToolActions = LocalToolControllers.getLocalToolActions,
			getSetupErrorText = function(p14)
				-- upvalues: SendPromptResult1 (ref), LocalizationStringsModule (upval), config1 (upval)
				local SetupError = SendPromptResult1.getSetupError(p14)
				
				if SetupError == nil then
					return nil
				end
				local config = {
					isContentPolicy = false,
					errorCode = SetupError.errorCode,
					setupStage = SetupError.stage
				}
				
				if config.isContentPolicy then
					return LocalizationStringsModule.CHAT_POLICY_REJECTION
				end
				if config.setupStage == "missing_project" then
					return LocalizationStringsModule.CHAT_MISSING_PROJECT
				end
				if config.errorCode ~= nil then
					local Entry = config1[config.errorCode]
					
					if Entry ~= nil then
						return Entry
					end
				end
				return LocalizationStringsModule.CHAT_DEFAULT_FAILURE
			end,
			start = function()
				-- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), PromptLifecycleTelemetryModule (copy), Callback1 (ref), trackPromptActivity (upval), SendPromptResult1 (ref), LocalToolControllers (copy)
				if FFlagBuildExperiencePromptFailureTelemetry and PromptLifecycleTelemetryModule ~= nil then
					PromptLifecycleTelemetryModule.start()
					
					if Callback1 == nil then
						Callback1 = trackPromptActivity(SendPromptResult1, PromptLifecycleTelemetryModule, LocalToolControllers.getOptimisticLocalTools)
					end
				end
				SendPromptResult1.start()
			end,
			stop = function()
				-- upvalues: LocalToolControllers (copy), SendPromptResult1 (ref)
				LocalToolControllers.stopPending()
				SendPromptResult1.stop()
			end,
			reportUserStop = if FFlagBuildExperiencePromptFailureTelemetry and PromptLifecycleTelemetryModule ~= nil then PromptLifecycleTelemetryModule.reportUserStop else nil,
			hasPromptGoneOut = if FFlagBuildExperiencePromptQueueModule then function(): boolean
				-- upvalues: SendPromptResult1 (ref)
				return SendPromptResult1.getTurnHandle(false) ~= nil
			end else nil,
			detach = if FFlagBuildExperiencePromptFailureTelemetry and PromptLifecycleTelemetryModule ~= nil then function()
				-- upvalues: LocalToolControllers (copy), PromptLifecycleTelemetryModule (copy), Callback1 (ref)
				LocalToolControllers.stopPending()
				
				if Callback1 ~= nil then
					Callback1()
					Callback1 = nil
				end
				PromptLifecycleTelemetryModule.finish()
			end else LocalToolControllers.stopPending,
			syncFromTurnState = LocalToolControllers.syncFromTurnState,
			trySubmitComposerText = LocalToolControllers.trySubmitComposerText,
			trySubmitAnswerText = LocalToolControllers.trySubmitAnswerText
		}
	end,
	createResumedAssistantTurn = function(p14, p15, Callback, AfterSequenceId, p16, p17)
		-- upvalues: createLocalToolControllers (copy), FFlagBuildExperienceChatOpenIdModule (copy), CreatorAgentChatModule (copy), SignalsModule (copy), FFlagBuildExperiencePromptFailureTelemetry (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (copy), SendBuildExperienceEventModule (copy), FFlagBuildExperienceModelPickerModule (copy), resolvePromptFailure (copy), FFlagBuildExperienceHistoryPollTelemetry (copy)
		local LocalToolControllers = createLocalToolControllers(p14, p16, p17)
		local ChatOpenIdForUniverse = if FFlagBuildExperienceChatOpenIdModule then CreatorAgentChatModule.chatOpenTelemetry.getChatOpenIdForUniverse(p14.universeId) else nil
		local Signal = SignalsModule.createSignal(nil)
		local Flag = false
		local Flag1 = false
		local StartPollingActiveTurnResult: (() -> ())? = nil
		local Effect: (() -> ())? = nil
		
		local function _()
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
			-- upvalues: Flag1 (ref), Effect (ref), StartPollingActiveTurnResult (ref), FFlagBuildExperiencePromptFailureTelemetry (upval), p15 (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), p14 (copy), ChatOpenIdForUniverse (copy), Callback (copy), FFlagBuildExperienceModelPickerModule (upval), resolvePromptFailure (upval)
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
			if FFlagBuildExperiencePromptFailureTelemetry then
				local StateResult = p15.state(false)
				
				if (StateResult.status == "failed" or StateResult.stopReason == "error") and StateResult.requestId == nil then
					local config = { status = StateResult.status }
					
					if StateResult.stopReason ~= nil then
						config.stopReason = StateResult.stopReason
					end
					if StateResult.errorCode ~= nil then
						config.errorCode = tostring(StateResult.errorCode)
					end
					config.isResumedTurn = "true"
					
					if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
						config.isInExperience = if game.GameId == 0 then "false" else "true"
					end
					SendBuildExperienceEventModule("AGENT_TURN_FAILED", {
						universeId = p14.universeId,
						placeId = p14.placeId,
						conversationId = p14.getCasSessionId(),
						chatOpenId = ChatOpenIdForUniverse
					}, config)
				end
			end
			Callback(if FFlagBuildExperienceModelPickerModule then resolvePromptFailure(p15.state(false), nil) else nil)
		end
		
		local Flag2 = false
		
		return {
			getOptimisticLocalTools = LocalToolControllers.getOptimisticLocalTools,
			getLocalToolActions = LocalToolControllers.getLocalToolActions,
			getSetupErrorText = function(p18)
				-- upvalues: Signal (copy)
				return Signal(p18)
			end,
			start = function()
				-- upvalues: Flag (ref), p14 (copy), ChatOpenIdForUniverse (copy), SendBuildExperienceEventModule (upval), FFlagBuildExperienceHistoryPollTelemetry (upval), AfterSequenceId (copy), StartPollingActiveTurnResult (ref), Effect (ref), SignalsModule (upval), p15 (copy), finish (copy)
				if Flag then return end
				Flag = true
				local config = {
					onDroppedChatMessage = function(MessageId, p18)
						-- upvalues: p14 (upval), ChatOpenIdForUniverse (upval), SendBuildExperienceEventModule (upval), FFlagBuildExperienceHistoryPollTelemetry (upval)
						local v1 = "DROPPED_CHAT_MESSAGE"
						local config = {
							universeId = p14.universeId,
							placeId = p14.placeId,
							conversationId = p14.getCasSessionId(),
							chatOpenId = ChatOpenIdForUniverse,
							messageId = MessageId
						}
						local v2 = nil
						
						if FFlagBuildExperienceHistoryPollTelemetry and p18 ~= nil then
							v2 = {
								pollTrigger = p18.pollTrigger,
								appliedFromThisPoll = tostring(p18.appliedFromThisPoll)
							}
							
							if p18.priorSequenceId ~= nil then
								v2.priorSequenceId = tostring(p18.priorSequenceId)
							end
						else
							v2 = nil
						end
						SendBuildExperienceEventModule(v1, config, v2)
					end
				}
				
				if AfterSequenceId ~= nil then
					config.afterSequenceId = AfterSequenceId
				end
				StartPollingActiveTurnResult = p14.startPollingActiveTurn(config)
				Effect = SignalsModule.createEffect(function(p18)
					-- upvalues: p15 (upval), finish (upval)
					if p15.state(p18).isDone then
						finish()
					end
				end)
			end,
			stop = function()
				-- upvalues: FFlagBuildExperienceModelPickerModule (upval), LocalToolControllers (copy), p15 (copy), Flag1 (ref), Effect (ref), StartPollingActiveTurnResult (ref)
				if FFlagBuildExperienceModelPickerModule then
					LocalToolControllers.stopPending()
					p15.cancel()
					
					return
				end
				Flag1 = true
				
				if Effect ~= nil then
					Effect()
					Effect = nil
				end
				if StartPollingActiveTurnResult ~= nil then
					StartPollingActiveTurnResult()
					StartPollingActiveTurnResult = nil
				end
				LocalToolControllers.stopPending()
				p15.cancel()
			end,
			reportUserStop = if FFlagBuildExperiencePromptFailureTelemetry then function()
				-- upvalues: Flag1 (ref), Flag2 (ref), SendBuildExperienceEventModule (upval), p14 (copy), ChatOpenIdForUniverse (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval)
				if not Flag1 and not Flag2 then
					Flag2 = true
					SendBuildExperienceEventModule("SEND_PROMPT_STOPPED", {
						universeId = p14.universeId,
						placeId = p14.placeId,
						conversationId = p14.getCasSessionId(),
						chatOpenId = ChatOpenIdForUniverse
					}, {
						isResumedTurn = "true",
						isInExperience = if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then if game.GameId == 0 then "false" else "true" else nil
					})
					
					return
				end
			end else nil,
			detach = function()
				-- upvalues: Flag1 (ref), Effect (ref), StartPollingActiveTurnResult (ref), LocalToolControllers (copy)
				Flag1 = true
				
				if Effect ~= nil then
					Effect()
					Effect = nil
				end
				if StartPollingActiveTurnResult ~= nil then
					StartPollingActiveTurnResult()
					StartPollingActiveTurnResult = nil
				end
				LocalToolControllers.stopPending()
			end,
			syncFromTurnState = LocalToolControllers.syncFromTurnState,
			trySubmitComposerText = LocalToolControllers.trySubmitComposerText,
			trySubmitAnswerText = LocalToolControllers.trySubmitAnswerText
		}
	end,
	getPromptFailureComposerError = function(p14)
		-- upvalues: LocalizationStringsModule (copy), config1 (copy)
		if p14.isContentPolicy then
			return LocalizationStringsModule.CHAT_POLICY_REJECTION
		end
		if p14.setupStage == "missing_project" then
			return LocalizationStringsModule.CHAT_MISSING_PROJECT
		end
		if p14.errorCode ~= nil then
			local Entry = config1[p14.errorCode]
			
			if Entry ~= nil then
				return Entry
			end
		end
		return LocalizationStringsModule.CHAT_DEFAULT_FAILURE
	end,
	parseQueueConflictReason = function(Conflict, Text: string)
		-- upvalues: ErrorCodes (copy)
		return if (Conflict == ErrorCodes.Conflict or Conflict == ErrorCodes.Forbidden) and Text ~= nil then string.match(Text, "^queued prompt refused: ([%w_]+)$") else nil
	end,
	getToolResultFailureComposerError = function(ErrorCode)
		-- upvalues: Forbidden (copy), LocalizationStringsModule (copy), config1 (copy)
		local config = {
			outOfCreditsReason = nil,
			setupStage = nil,
			errorCode = ErrorCode,
			isContentPolicy = ErrorCode == Forbidden
		}
		
		if config.isContentPolicy then
			return LocalizationStringsModule.CHAT_POLICY_REJECTION
		end
		if config.setupStage == "missing_project" then
			return LocalizationStringsModule.CHAT_MISSING_PROJECT
		end
		if config.errorCode ~= nil then
			local Entry = config1[config.errorCode]
			
			if Entry ~= nil then
				return Entry
			end
		end
		return LocalizationStringsModule.CHAT_DEFAULT_FAILURE
	end,
	getAdmissionFailureTelemetryParameters = function(p14, ErrorCopyKey, p15)
		-- upvalues: ChatConstantsModule (copy), CreatorAgentChatModule (copy)
		local config = {
			isContentPolicy = "false",
			receivedResponse = "false",
			admissionFailure = if p14 == nil then "error" else p14.kind,
			errorCopyKey = ErrorCopyKey,
			elapsedMs = tostring(p15),
			stalled = tostring(ChatConstantsModule.PROMPT_STALL_SECONDS * 1000 <= p15)
		}
		
		if p14 == nil then
			config.failureKind = CreatorAgentChatModule.RequestFailureKind.Unknown
			
			return config
		end
		if p14.errorCode ~= nil then
			config.errorCode = tostring(p14.errorCode)
		end
		if p14.reason ~= nil then
			config.outOfCreditsReason = p14.reason
		end
		local BlockDetails = p14.blockDetails
		local SetupError = p14.setupError
		
		if BlockDetails == nil then
			if SetupError ~= nil and SetupError.fundingDetails ~= nil then
				local FundingDetails = SetupError.fundingDetails
				local Model = FundingDetails.model
				local RequiredRobux = FundingDetails.requiredRobux
				local AvailableRobux = FundingDetails.availableRobux
				
				if Model ~= nil then
					config.modelTier = Model
				end
				if RequiredRobux ~= nil then
					config.requiredRobux = tostring(RequiredRobux)
				end
				if AvailableRobux ~= nil then
					config.availableRobux = tostring(AvailableRobux)
				end
			end
		else
			local ModelTier = BlockDetails.modelTier
			local RequiredRobux = BlockDetails.requiredRobux
			local AvailableRobux = BlockDetails.availableRobux
			
			if ModelTier ~= nil then
				config.modelTier = ModelTier
			end
			if RequiredRobux ~= nil then
				config.requiredRobux = tostring(RequiredRobux)
			end
			if AvailableRobux ~= nil then
				config.availableRobux = tostring(AvailableRobux)
			end
		end
		if SetupError ~= nil and SetupError.stage ~= nil then
			config.setupStage = SetupError.stage
		end
		local RequestFailure = if SetupError == nil then nil else SetupError.requestFailure
		
		if RequestFailure == nil then
			if p14.kind == "setup" or p14.kind == "quota" then
				config.failureKind = CreatorAgentChatModule.RequestFailureKind.Unknown
			end
		else
			config.failureKind = RequestFailure.kind
			
			if RequestFailure.httpStatusCode ~= nil then
				config.httpStatusCode = tostring(RequestFailure.httpStatusCode)
				
				return config
			end
		end
		return config
	end
}