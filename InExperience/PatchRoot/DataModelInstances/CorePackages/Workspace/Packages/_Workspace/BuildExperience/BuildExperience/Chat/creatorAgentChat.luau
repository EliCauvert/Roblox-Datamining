-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 24.1ms ]]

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
local FFlagBuildExperienceManageGamePass = SharedFlagsModule.FFlagBuildExperienceManageGamePass
local FFlagBuildExperienceManageSubscription = SharedFlagsModule.FFlagBuildExperienceManageSubscription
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
local FFlagBuildExperienceManageDevProductModule1 = FFlagBuildExperienceManageGamePass and FFlagBuildExperienceManageDevProductModule
local AskManageGamePassControllerModule = if FFlagBuildExperienceManageDevProductModule1 then require(script.Parent.askManageGamePassController) else nil
local FFlagBuildExperienceManageDevProductModule2 = FFlagBuildExperienceManageSubscription and FFlagBuildExperienceManageDevProductModule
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
local Config = {
	FreeTrialExhausted = "FreeTrialExhausted",
	DailyLimitReached = "DailyLimitReached",
	InsufficientRobuxBalance = "InsufficientRobuxBalance"
}
local Map = {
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

local function getOutOfCreditsReason(Error) --[[ Line: 172 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config (copy)
	return if Error == nil then nil else Config[Error]
end

local function resolvePromptFailure(StateResult, SetupError)
	-- upvalues: FFlagBuildExperiencePromptFailureTelemetry (copy), FFlagBuildExperiencePaywallBlockTelemetryModule (copy), FFlagBuildExperiencePromptQueueModule (copy), ErrorCodes (copy), FFlagBuildExperienceModelPickerModule (copy), Config (copy), Forbidden (copy), getOutOfCreditsReason (copy)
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
	local Data = { errorCode = StateResult.errorCode }
	local FundingReason = nil
	
	if StateResult.errorCode == ErrorCodes.OutOfCredits then
		FundingReason = if FFlagBuildExperienceModelPickerModule then StateResult.fundingReason else nil
		
		if not FundingReason then
			local Error = StateResult.error
			FundingReason = getOutOfCreditsReason(Error)
		end
	else
		FundingReason = nil
	end
	Data.outOfCreditsReason = FundingReason
	Data.isContentPolicy = StateResult.errorCode == Forbidden and Match == nil
	Data.queueConflictReason = Match
	Data.requestFailure = if FFlagBuildExperiencePromptFailureTelemetry then StateResult.requestFailure else nil
	Data.fundingDetails = if FFlagBuildExperiencePaywallBlockTelemetryModule then StateResult.fundingDetails else nil
	
	return Data
end

local function addFundingTelemetryParameters(p1, ModelTier, RequiredRobux, AvailableRobux) --[[ Line: 231 | Recovered 3 calls inlined by the compiler ]]
	if ModelTier ~= nil then
		p1.modelTier = ModelTier
	end
	if RequiredRobux ~= nil then
		p1.requiredRobux = tostring(RequiredRobux)
	end
	if AvailableRobux ~= nil then
		p1.availableRobux = tostring(AvailableRobux)
	end
end

local function getPromptFailureTelemetryParameters(p1)
	-- upvalues: FFlagBuildExperiencePaywallBlockTelemetryModule (copy), addFundingTelemetryParameters (copy)
	local Data = { isContentPolicy = tostring(p1.isContentPolicy) }
	
	if p1.errorCode ~= nil then
		Data.errorCode = tostring(p1.errorCode)
	end
	if p1.outOfCreditsReason == nil then
		if FFlagBuildExperiencePaywallBlockTelemetryModule and p1.fundingReason ~= nil then
			Data.outOfCreditsReason = p1.fundingReason
		end
	else
		Data.outOfCreditsReason = p1.outOfCreditsReason
	end
	if p1.setupStage ~= nil then
		Data.setupStage = p1.setupStage
	end
	if FFlagBuildExperiencePaywallBlockTelemetryModule then
		local FundingDetails = p1.fundingDetails
		
		if FundingDetails ~= nil then
			local Model = FundingDetails.model
			local RequiredRobux = FundingDetails.requiredRobux
			local AvailableRobux = FundingDetails.availableRobux
			addFundingTelemetryParameters(Data, Model, RequiredRobux, AvailableRobux)
		end
	end
	return Data
end

local function getHistoryPollDropTelemetryParameters(p1)
	local Data = {
		pollTrigger = p1.pollTrigger,
		appliedFromThisPoll = tostring(p1.appliedFromThisPoll)
	}
	
	if p1.priorSequenceId ~= nil then
		Data.priorSequenceId = tostring(p1.priorSequenceId)
	end
	return Data
end

local function addPromptFailureTelemetryParameters(p1, p2) --[[ Line: 343 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: LocalizationStringsModule (copy), Map (copy)
	local RequestFailure = p2.requestFailure
	
	if RequestFailure ~= nil then
		p1.failureKind = RequestFailure.kind
		
		if RequestFailure.httpStatusCode ~= nil then
			p1.httpStatusCode = tostring(RequestFailure.httpStatusCode)
		end
	end
	local ChatPolicyRejection = nil
	if p2.isContentPolicy then
		ChatPolicyRejection = LocalizationStringsModule.CHAT_POLICY_REJECTION
	elseif p2.setupStage == "missing_project" then
		ChatPolicyRejection = LocalizationStringsModule.CHAT_MISSING_PROJECT
	else
		local Flag = false
		
		if p2.errorCode == nil then
			Flag = true
		else
			local Entry = Map[p2.errorCode]
			
			if Entry == nil then
				Flag = true
			else
				ChatPolicyRejection = Entry
			end
		end
		if Flag then
			ChatPolicyRejection = LocalizationStringsModule.CHAT_DEFAULT_FAILURE
		end
	end
	p1.errorCopyKey = ChatPolicyRejection
end

local function addLifecycleTelemetryParameters(p1, LifecycleParameters) --[[ Line: 355 | Recovered 2 calls inlined by the compiler ]]
	for i, LifecycleParameter in LifecycleParameters do
		p1[i] = LifecycleParameter
	end
end

local function getAgentTurnFailureTelemetryParameters(p2)
	local Data = { status = p2.status }
	
	if p2.stopReason ~= nil then
		Data.stopReason = p2.stopReason
	end
	if p2.errorCode ~= nil then
		Data.errorCode = tostring(p2.errorCode)
	end
	return Data
end

local Set = {
	agent_message = true,
	agent_message_chunk = true,
	tool_call_update = true,
	tool_call_content_chunk = true
}
local Set1 = { tool_call_update = true, tool_call_content_chunk = true }

local function trackPromptActivity(SendPromptResult, p2, Callback)
	-- upvalues: TurnStateReducer (copy), Set (copy), Set1 (copy), IsWaitingOnUserInputModule (copy), SignalsModule (copy)
	local EmptyTurnState = TurnStateReducer.createEmptyTurnState("", nil)
	local HasResponse = false
	local IsWaitingOnUser = false
	local TurnHandle = nil
	local OnUpdateResult = nil
	
	local function reportActivity() --[[ Line: 403 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p2 (copy), HasResponse (ref), IsWaitingOnUser (ref)
		p2.markActivity({
			hasResponse = HasResponse,
			isWaitingOnUser = IsWaitingOnUser
		})
	end
	
	local function onUpdate(p3, SequenceNumber)
		-- upvalues: Set (upval), HasResponse (ref), Set1 (upval), EmptyTurnState (ref), TurnStateReducer (upval), IsWaitingOnUser (ref), IsWaitingOnUserInputModule (upval), Callback (copy), p2 (copy), reportActivity (copy)
		if Set[p3.sessionUpdate] == true then
			HasResponse = true
		end
		if Set1[p3.sessionUpdate] == true then
			EmptyTurnState = TurnStateReducer.applySessionUpdate(EmptyTurnState, p3, { sequenceNumber = SequenceNumber })
			IsWaitingOnUser = IsWaitingOnUserInputModule(EmptyTurnState, Callback(false).submittedToolCallIds)
		end
		reportActivity()
	end
	
	local Effect = SignalsModule.createEffect(function(p3)
		-- upvalues: SendPromptResult (copy), Callback (copy), TurnHandle (ref), OnUpdateResult (ref), onUpdate (copy), IsWaitingOnUserInputModule (upval), EmptyTurnState (ref), IsWaitingOnUser (ref), p2 (copy), HasResponse (ref), reportActivity (copy)
		local TurnHandle1 = SendPromptResult.getTurnHandle(p3)
		local SubmittedToolCallIds = Callback(p3).submittedToolCallIds
		
		if TurnHandle1 ~= nil and TurnHandle1 ~= TurnHandle and TurnHandle1.onUpdate ~= nil then
			TurnHandle = TurnHandle1
			OnUpdateResult = TurnHandle1.onUpdate(onUpdate)
		end
		local IsWaitingOnUserInputModule1 = IsWaitingOnUserInputModule(EmptyTurnState, SubmittedToolCallIds)
		
		if IsWaitingOnUserInputModule1 ~= IsWaitingOnUser then
			IsWaitingOnUser = IsWaitingOnUserInputModule1
			reportActivity()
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

local function isAgentTurnFailure(StateResult): boolean --[[ Line: 446 | Recovered 2 calls inlined by the compiler ]]
	return StateResult.status == "failed" or StateResult.stopReason == "error"
end

local function formatSetupErrorMessage(p2)
	-- upvalues: LocalizationStringsModule (copy), Map (copy)
	local Data = {
		isContentPolicy = false,
		errorCode = p2.errorCode,
		setupStage = p2.stage
	}
	
	if Data.isContentPolicy then
		return LocalizationStringsModule.CHAT_POLICY_REJECTION
	end
	if Data.setupStage == "missing_project" then
		return LocalizationStringsModule.CHAT_MISSING_PROJECT
	end
	if Data.errorCode ~= nil then
		local Entry = Map[Data.errorCode]
		
		if Entry ~= nil then
			return Entry
		end
	end
	return LocalizationStringsModule.CHAT_DEFAULT_FAILURE
end

local function createLocalToolControllers(p2, p3, p4)
	-- upvalues: LocalToolOverlayModule (copy), AskUserControllerModule (copy), ProposePlanControllerModule (copy), ClientLogsControllerModule (copy), ClientDataModelControllerModule (copy), AskManageDevProductControllerModule (copy), UnifiedMonetizationToolModule (copy), FFlagBuildExperienceManageDevProductModule1 (copy), AskManageGamePassControllerModule (copy), FFlagBuildExperienceManageDevProductModule2 (copy), AskManageSubscriptionControllerModule (copy), FFlagBuildExperienceManageDevProductModule1_1 (copy)
	local T = {}
	local LocalToolOverlayModuleResult = LocalToolOverlayModule()
	local AskUserControllerModuleResult = AskUserControllerModule(p2, T, LocalToolOverlayModuleResult, p3)
	local ProposePlanControllerModuleResult = ProposePlanControllerModule(p2, T, LocalToolOverlayModuleResult, p3)
	local ClientLogsControllerModuleResult = ClientLogsControllerModule(p2, T, p4)
	local ClientDataModelControllerModuleResult = ClientDataModelControllerModule(p2, T, p4)
	local AskManageDevProductControllerModuleResult = if AskManageDevProductControllerModule == nil then nil else AskManageDevProductControllerModule(p2, T, LocalToolOverlayModuleResult, p3, UnifiedMonetizationToolModule.toolsByKind.developerProduct)
	local List = {}
	
	if FFlagBuildExperienceManageDevProductModule1 then
		table.insert(List, AskManageGamePassControllerModule(p2, T, LocalToolOverlayModuleResult, p3))
	end
	if FFlagBuildExperienceManageDevProductModule2 then
		table.insert(List, AskManageSubscriptionControllerModule(p2, T, LocalToolOverlayModuleResult, p3))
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
				for _, Value in List do
					Value.syncRequests(p5)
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
			for _, Value in List do
				if Value.trySubmitComposerText(p6) then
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
				for _, Value in List do
					Value.stopPending()
				end
			end
		end
	}
end

return {
	createLiveAssistantTurn = function(p7, Prompt, Callback, p8, p9, Callback1, Callback2, SendConfiguration, ExpectedSessionId, IsCancelled, p10, p11, p12)
		-- upvalues: createLocalToolControllers (copy), FFlagBuildExperienceChatOpenIdModule (copy), CreatorAgentChatModule (copy), StudioAskUserTool (copy), StudioProposePlanTool (copy), StudioClientLogsTool (copy), StudioClientDataModelTools (copy), UnifiedMonetizationToolModule (copy), FFlagBuildExperienceManageDevProductModule (copy), StudioManageDevProductTool (copy), FFlagBuildExperienceManageDevProductModule1 (copy), StudioManageGamePassTool (copy), FFlagBuildExperienceManageDevProductModule2 (copy), StudioManageSubscriptionTool (copy), FFlagSendTemplateContextWithPromptModule (copy), FFlagBuildExperiencePromptQueueModule (copy), FFlagBuildExperiencePromptFailureTelemetry (copy), CreatePromptLifecycleTelemetryModule (copy), FFlagBuildChatPromptAttachmentTelemetryModule (copy), SendBuildExperienceEventModule (copy), FFlagBuildExperienceHistoryPollTelemetry (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (copy), FFlagBuildExperienceLibrary (copy), resolvePromptFailure (copy), Debug (copy), getPromptFailureTelemetryParameters (copy), LocalizationStringsModule (copy), Map (copy), FFlagBuildExperienceModelPickerModule (copy), trackPromptActivity (copy), addPromptFailureTelemetryParameters (copy), addLifecycleTelemetryParameters (copy), isAgentTurnFailure (copy)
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
		local Callback3: (() -> ())? = nil
		
		local function finishPromptTelemetry(p13) --[[ Line: 699 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: Callback3 (ref)
			if Callback3 ~= nil then
				Callback3()
				Callback3 = nil
			end
			p13.finish()
		end
		
		local Data = {
			prompt = Prompt,
			promptMeta = PromptMeta,
			onDroppedChatMessage = function(MessageId, p13)
				-- upvalues: UniverseId (copy), p7 (copy), ChatOpenIdForUniverse (copy), SendBuildExperienceEventModule (upval), FFlagBuildExperienceHistoryPollTelemetry (upval)
				local Str = "DROPPED_CHAT_MESSAGE"
				local Data = {
					universeId = UniverseId,
					placeId = p7.placeId,
					conversationId = p7.getCasSessionId(),
					chatOpenId = ChatOpenIdForUniverse,
					messageId = MessageId
				}
				local v1 = nil
				
				if FFlagBuildExperienceHistoryPollTelemetry and p13 ~= nil then
					v1 = {
						pollTrigger = p13.pollTrigger,
						appliedFromThisPoll = tostring(p13.appliedFromThisPoll)
					}
					
					if p13.priorSequenceId ~= nil then
						v1.priorSequenceId = tostring(p13.priorSequenceId)
					end
				else
					v1 = nil
				end
				SendBuildExperienceEventModule(Str, Data, v1)
			end,
			onReceived = function(TurnId)
				-- upvalues: Flag (ref), SendBuildExperienceEventModule (upval), UniverseId (copy), p7 (copy), ChatOpenIdForUniverse (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), Callback1 (copy)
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
				if Callback1 ~= nil then
					Callback1(TurnId)
				end
			end,
			onAccepted = if FFlagBuildExperienceLibrary and Callback2 ~= nil then function()
				-- upvalues: Flag (ref), SendBuildExperienceEventModule (upval), UniverseId (copy), p7 (copy), ChatOpenIdForUniverse (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), Callback2 (copy)
				Flag = true
				SendBuildExperienceEventModule("SEND_PROMPT_RECIEVED", {
					universeId = UniverseId,
					placeId = p7.placeId,
					conversationId = p7.getCasSessionId(),
					chatOpenId = ChatOpenIdForUniverse
				}, if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then {
					isInExperience = if game.GameId == 0 then "false" else "true"
				} else nil)
				Callback2()
			end else nil,
			onCompleted = function(p13)
				-- upvalues: resolvePromptFailure (upval), SendPromptResult1 (ref), Debug (upval), UniverseId (copy), p7 (copy), getPromptFailureTelemetryParameters (upval), FFlagBuildExperiencePromptFailureTelemetry (upval), PromptLifecycleTelemetryModule (copy), LocalizationStringsModule (upval), Map (upval), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), ChatOpenIdForUniverse (copy), Callback3 (ref), FFlagBuildExperiencePromptQueueModule (upval), p11 (copy), Callback (copy), finishPromptTelemetry (copy), addPromptFailureTelemetryParameters (upval), addLifecycleTelemetryParameters (upval), isAgentTurnFailure (upval)
				local ResolvePromptFailureResult = resolvePromptFailure(p13, SendPromptResult1.getSetupError(false))
				
				if ResolvePromptFailureResult == nil then
					if FFlagBuildExperiencePromptFailureTelemetry and PromptLifecycleTelemetryModule ~= nil and p13 ~= nil and isAgentTurnFailure(p13) then
						local Data = { status = p13.status }
						
						if p13.stopReason ~= nil then
							Data.stopReason = p13.stopReason
						end
						if p13.errorCode ~= nil then
							Data.errorCode = tostring(p13.errorCode)
						end
						addLifecycleTelemetryParameters(Data, PromptLifecycleTelemetryModule.getLifecycleParameters())
						if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
							Data.isInExperience = if game.GameId == 0 then "false" else "true"
						end
						SendBuildExperienceEventModule("AGENT_TURN_FAILED", {
							universeId = UniverseId,
							placeId = p7.placeId,
							conversationId = p7.getCasSessionId(),
							chatOpenId = ChatOpenIdForUniverse
						}, Data)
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
						addPromptFailureTelemetryParameters(PromptFailureTelemetryParameters, ResolvePromptFailureResult)
						addLifecycleTelemetryParameters(PromptFailureTelemetryParameters, PromptLifecycleTelemetryModule.getLifecycleParameters())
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
					finishPromptTelemetry(PromptLifecycleTelemetryModule)
				end
				if FFlagBuildExperiencePromptQueueModule and p11 ~= nil and p11.onCompleted ~= nil then
					p11.onCompleted(p13, ResolvePromptFailureResult)
				end
				Callback(ResolvePromptFailureResult)
			end
		}
		
		if FFlagBuildExperienceModelPickerModule then
			Data.sendConfiguration = SendConfiguration
			Data.expectedSessionId = ExpectedSessionId
			Data.isCancelled = IsCancelled
		end
		SendPromptResult1 = p7.sendPrompt(Data)
		
		return {
			getOptimisticLocalTools = LocalToolControllers.getOptimisticLocalTools,
			getLocalToolActions = LocalToolControllers.getLocalToolActions,
			getSetupErrorText = function(p13)
				-- upvalues: SendPromptResult1 (ref), LocalizationStringsModule (upval), Map (upval)
				local SetupError = SendPromptResult1.getSetupError(p13)
				
				if SetupError == nil then
					return nil
				end
				local Data = {
					isContentPolicy = false,
					errorCode = SetupError.errorCode,
					setupStage = SetupError.stage
				}
				
				if Data.isContentPolicy then
					return LocalizationStringsModule.CHAT_POLICY_REJECTION
				end
				if Data.setupStage == "missing_project" then
					return LocalizationStringsModule.CHAT_MISSING_PROJECT
				end
				if Data.errorCode ~= nil then
					local Entry = Map[Data.errorCode]
					
					if Entry ~= nil then
						return Entry
					end
				end
				return LocalizationStringsModule.CHAT_DEFAULT_FAILURE
			end,
			start = function()
				-- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), PromptLifecycleTelemetryModule (copy), Callback3 (ref), trackPromptActivity (upval), SendPromptResult1 (ref), LocalToolControllers (copy)
				if FFlagBuildExperiencePromptFailureTelemetry and PromptLifecycleTelemetryModule ~= nil then
					PromptLifecycleTelemetryModule.start()
					
					if Callback3 == nil then
						Callback3 = trackPromptActivity(SendPromptResult1, PromptLifecycleTelemetryModule, LocalToolControllers.getOptimisticLocalTools)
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
				-- upvalues: LocalToolControllers (copy), PromptLifecycleTelemetryModule (copy), Callback3 (ref), finishPromptTelemetry (copy)
				LocalToolControllers.stopPending()
				finishPromptTelemetry(PromptLifecycleTelemetryModule)
			end else LocalToolControllers.stopPending,
			syncFromTurnState = LocalToolControllers.syncFromTurnState,
			trySubmitComposerText = LocalToolControllers.trySubmitComposerText,
			trySubmitAnswerText = LocalToolControllers.trySubmitAnswerText
		}
	end,
	createResumedAssistantTurn = function(p7, p8, Callback, AfterSequenceId, p9, p10)
		-- upvalues: createLocalToolControllers (copy), FFlagBuildExperienceChatOpenIdModule (copy), CreatorAgentChatModule (copy), SignalsModule (copy), FFlagBuildExperiencePromptFailureTelemetry (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (copy), SendBuildExperienceEventModule (copy), FFlagBuildExperienceModelPickerModule (copy), resolvePromptFailure (copy), FFlagBuildExperienceHistoryPollTelemetry (copy), isAgentTurnFailure (copy)
		local LocalToolControllers = createLocalToolControllers(p7, p9, p10)
		local ChatOpenIdForUniverse = if FFlagBuildExperienceChatOpenIdModule then CreatorAgentChatModule.chatOpenTelemetry.getChatOpenIdForUniverse(p7.universeId) else nil
		local Signal = SignalsModule.createSignal(nil)
		local Flag = false
		local Flag1 = false
		local StartPollingActiveTurnResult: (() -> ())? = nil
		local Effect: (() -> ())? = nil
		
		local function cleanupObservers() --[[ Line: 865 | Recovered 3 calls inlined by the compiler ]]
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
			-- upvalues: Flag1 (ref), Effect (ref), StartPollingActiveTurnResult (ref), FFlagBuildExperiencePromptFailureTelemetry (upval), p8 (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval), SendBuildExperienceEventModule (upval), p7 (copy), ChatOpenIdForUniverse (copy), Callback (copy), FFlagBuildExperienceModelPickerModule (upval), resolvePromptFailure (upval), cleanupObservers (copy), isAgentTurnFailure (upval)
			if Flag1 then return end
			Flag1 = true
			cleanupObservers()
			if FFlagBuildExperiencePromptFailureTelemetry then
				local StateResult = p8.state(false)
				
				if isAgentTurnFailure(StateResult) and StateResult.requestId == nil then
					local Data = { status = StateResult.status }
					
					if StateResult.stopReason ~= nil then
						Data.stopReason = StateResult.stopReason
					end
					if StateResult.errorCode ~= nil then
						Data.errorCode = tostring(StateResult.errorCode)
					end
					Data.isResumedTurn = "true"
					
					if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then
						Data.isInExperience = if game.GameId == 0 then "false" else "true"
					end
					SendBuildExperienceEventModule("AGENT_TURN_FAILED", {
						universeId = p7.universeId,
						placeId = p7.placeId,
						conversationId = p7.getCasSessionId(),
						chatOpenId = ChatOpenIdForUniverse
					}, Data)
				end
			end
			Callback(if FFlagBuildExperienceModelPickerModule then resolvePromptFailure(p8.state(false), nil) else nil)
		end
		
		local Flag2 = false
		
		return {
			getOptimisticLocalTools = LocalToolControllers.getOptimisticLocalTools,
			getLocalToolActions = LocalToolControllers.getLocalToolActions,
			getSetupErrorText = function(p11)
				-- upvalues: Signal (copy)
				return Signal(p11)
			end,
			start = function()
				-- upvalues: Flag (ref), p7 (copy), ChatOpenIdForUniverse (copy), SendBuildExperienceEventModule (upval), FFlagBuildExperienceHistoryPollTelemetry (upval), AfterSequenceId (copy), StartPollingActiveTurnResult (ref), Effect (ref), SignalsModule (upval), p8 (copy), finish (copy)
				if Flag then return end
				Flag = true
				local Methods = {
					onDroppedChatMessage = function(MessageId, p11)
						-- upvalues: p7 (upval), ChatOpenIdForUniverse (upval), SendBuildExperienceEventModule (upval), FFlagBuildExperienceHistoryPollTelemetry (upval)
						local Str = "DROPPED_CHAT_MESSAGE"
						local Data = {
							universeId = p7.universeId,
							placeId = p7.placeId,
							conversationId = p7.getCasSessionId(),
							chatOpenId = ChatOpenIdForUniverse,
							messageId = MessageId
						}
						local v1 = nil
						
						if FFlagBuildExperienceHistoryPollTelemetry and p11 ~= nil then
							v1 = {
								pollTrigger = p11.pollTrigger,
								appliedFromThisPoll = tostring(p11.appliedFromThisPoll)
							}
							
							if p11.priorSequenceId ~= nil then
								v1.priorSequenceId = tostring(p11.priorSequenceId)
							end
						else
							v1 = nil
						end
						SendBuildExperienceEventModule(Str, Data, v1)
					end
				}
				
				if AfterSequenceId ~= nil then
					Methods.afterSequenceId = AfterSequenceId
				end
				StartPollingActiveTurnResult = p7.startPollingActiveTurn(Methods)
				Effect = SignalsModule.createEffect(function(p11)
					-- upvalues: p8 (upval), finish (upval)
					if p8.state(p11).isDone then
						finish()
					end
				end)
			end,
			stop = function()
				-- upvalues: FFlagBuildExperienceModelPickerModule (upval), LocalToolControllers (copy), p8 (copy), Flag1 (ref), Effect (ref), StartPollingActiveTurnResult (ref), cleanupObservers (copy)
				if FFlagBuildExperienceModelPickerModule then
					LocalToolControllers.stopPending()
					p8.cancel()
					
					return
				end
				Flag1 = true
				cleanupObservers()
				LocalToolControllers.stopPending()
				p8.cancel()
			end,
			reportUserStop = if FFlagBuildExperiencePromptFailureTelemetry then function()
				-- upvalues: Flag1 (ref), Flag2 (ref), SendBuildExperienceEventModule (upval), p7 (copy), ChatOpenIdForUniverse (copy), FFlagBuildExperiencePromptIsInExperienceTelemetryModule (upval)
				if not Flag1 and not Flag2 then
					Flag2 = true
					SendBuildExperienceEventModule("SEND_PROMPT_STOPPED", {
						universeId = p7.universeId,
						placeId = p7.placeId,
						conversationId = p7.getCasSessionId(),
						chatOpenId = ChatOpenIdForUniverse
					}, {
						isResumedTurn = "true",
						isInExperience = if FFlagBuildExperiencePromptIsInExperienceTelemetryModule then if game.GameId == 0 then "false" else "true" else nil
					})
				end
			end else nil,
			detach = function()
				-- upvalues: Flag1 (ref), Effect (ref), StartPollingActiveTurnResult (ref), LocalToolControllers (copy), cleanupObservers (copy)
				Flag1 = true
				cleanupObservers()
				LocalToolControllers.stopPending()
			end,
			syncFromTurnState = LocalToolControllers.syncFromTurnState,
			trySubmitComposerText = LocalToolControllers.trySubmitComposerText,
			trySubmitAnswerText = LocalToolControllers.trySubmitAnswerText
		}
	end,
	getPromptFailureComposerError = function(p7)
		-- upvalues: LocalizationStringsModule (copy), Map (copy)
		if p7.isContentPolicy then
			return LocalizationStringsModule.CHAT_POLICY_REJECTION
		end
		if p7.setupStage == "missing_project" then
			return LocalizationStringsModule.CHAT_MISSING_PROJECT
		end
		if p7.errorCode ~= nil then
			local Entry = Map[p7.errorCode]
			
			if Entry ~= nil then
				return Entry
			end
		end
		return LocalizationStringsModule.CHAT_DEFAULT_FAILURE
	end,
	parseQueueConflictReason = function(Conflict, Text: string): string?
		-- upvalues: ErrorCodes (copy)
		if (Conflict == ErrorCodes.Conflict or Conflict == ErrorCodes.Forbidden) and Text ~= nil then
			return string.match(Text, "^queued prompt refused: ([%w_]+)$")
		else
			return nil
		end
	end,
	getToolResultFailureComposerError = function(ErrorCode)
		-- upvalues: Forbidden (copy), LocalizationStringsModule (copy), Map (copy)
		local Data = {
			outOfCreditsReason = nil,
			setupStage = nil,
			errorCode = ErrorCode,
			isContentPolicy = ErrorCode == Forbidden
		}
		
		if Data.isContentPolicy then
			return LocalizationStringsModule.CHAT_POLICY_REJECTION
		end
		if Data.setupStage == "missing_project" then
			return LocalizationStringsModule.CHAT_MISSING_PROJECT
		end
		if Data.errorCode ~= nil then
			local Entry = Map[Data.errorCode]
			
			if Entry ~= nil then
				return Entry
			end
		end
		return LocalizationStringsModule.CHAT_DEFAULT_FAILURE
	end,
	getAdmissionFailureTelemetryParameters = function(p7, ErrorCopyKey, p8)
		-- upvalues: ChatConstantsModule (copy), CreatorAgentChatModule (copy), addFundingTelemetryParameters (copy)
		local Data = {
			isContentPolicy = "false",
			receivedResponse = "false",
			admissionFailure = if p7 == nil then "error" else p7.kind,
			errorCopyKey = ErrorCopyKey,
			elapsedMs = tostring(p8),
			stalled = tostring(ChatConstantsModule.PROMPT_STALL_SECONDS * 1000 <= p8)
		}
		
		if p7 == nil then
			Data.failureKind = CreatorAgentChatModule.RequestFailureKind.Unknown
			
			return Data
		end
		if p7.errorCode ~= nil then
			Data.errorCode = tostring(p7.errorCode)
		end
		if p7.reason ~= nil then
			Data.outOfCreditsReason = p7.reason
		end
		local BlockDetails = p7.blockDetails
		local SetupError = p7.setupError
		
		if BlockDetails == nil then
			if SetupError ~= nil and SetupError.fundingDetails ~= nil then
				local FundingDetails = SetupError.fundingDetails
				local Model = FundingDetails.model
				local RequiredRobux = FundingDetails.requiredRobux
				local AvailableRobux = FundingDetails.availableRobux
				addFundingTelemetryParameters(Data, Model, RequiredRobux, AvailableRobux)
			end
		else
			local ModelTier = BlockDetails.modelTier
			local RequiredRobux = BlockDetails.requiredRobux
			local AvailableRobux = BlockDetails.availableRobux
			addFundingTelemetryParameters(Data, ModelTier, RequiredRobux, AvailableRobux)
		end
		if SetupError ~= nil and SetupError.stage ~= nil then
			Data.setupStage = SetupError.stage
		end
		local RequestFailure = if SetupError == nil then nil else SetupError.requestFailure
		
		if RequestFailure == nil then
			if p7.kind == "setup" or p7.kind == "quota" then
				Data.failureKind = CreatorAgentChatModule.RequestFailureKind.Unknown
			end
		else
			Data.failureKind = RequestFailure.kind
			
			if RequestFailure.httpStatusCode ~= nil then
				Data.httpStatusCode = tostring(RequestFailure.httpStatusCode)
				
				return Data
			end
		end
		return Data
	end
}