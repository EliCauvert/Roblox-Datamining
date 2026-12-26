-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local SignalsModule = require(Parent.Signals)
local UniverseConfigurationModule = require(Parent.DataHydration.UniverseConfiguration)
local ChatTypesModule = require(BuildExperience.Chat.chatTypes)
local FFlagBuildAgentAdCampaignCardModule = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildAdUpsellPinnedModule = require(BuildExperience.Flags.FFlagBuildAdUpsellPinned)
local GetAdUpsellEligibilityModule = require(BuildExperience.Components.Ads.getAdUpsellEligibility)
local ObserveAdUpsellEligibilityModule = require(BuildExperience.Components.Ads.observeAdUpsellEligibility)
local GameConfigurationLabelsModule = require(BuildExperience.utils.GameConfigurationLabels)
local BuildAppStorageKeyEngineFeature = game:GetEngineFeature("BuildAppStorageKey")
local BuildAppStorageModule = if BuildAppStorageKeyEngineFeature then require(BuildExperience.Storage.BuildAppStorage) else nil
local _ = require(BuildExperience.Storage.createAdCampaignCardStorage)

local function defaultDependencies()
	-- upvalues: BuildAppStorageKeyEngineFeature (copy), FFlagBuildAgentAdCampaignCardModule (copy), BuildAppStorageModule (copy), UniverseConfigurationModule (copy), GameConfigurationLabelsModule (copy), GetAdUpsellEligibilityModule (copy), ObserveAdUpsellEligibilityModule (copy)
	return if BuildAppStorageKeyEngineFeature then {
		getAdCampaignCardStorage = if FFlagBuildAgentAdCampaignCardModule then BuildAppStorageModule.getAdCampaignCardStorage else nil,
		recordCompletedTurn = BuildAppStorageModule.recordAdUpsellCompletedTurn,
		recordPublish = BuildAppStorageModule.recordAdUpsellPublish,
		attachPendingMilestones = BuildAppStorageModule.attachPendingAdUpsellMilestones,
		pruneAnchors = BuildAppStorageModule.pruneAdUpsellAnchors,
		markAnchorImpressed = BuildAppStorageModule.markAdUpsellAnchorImpressed,
		dismissPermanently = BuildAppStorageModule.markAdUpsellDismissedPermanently,
		isDismissedPermanently = function(UniverseId)
			-- upvalues: BuildAppStorageModule (upval)
			local AdUpsellState = BuildAppStorageModule.getAdUpsellState(UniverseId, nil)
			
			return AdUpsellState.isAvailable and AdUpsellState.dismissedPermanently
		end,
		retryStorageRead = BuildAppStorageModule.retryAdUpsellRead,
		refreshSummary = function(p1)
			-- upvalues: UniverseConfigurationModule (upval)
			return UniverseConfigurationModule.getUniverseConfigurationStore().refreshSummary(p1)
		end,
		getAudience = function(p1)
			-- upvalues: GameConfigurationLabelsModule (upval)
			return GameConfigurationLabelsModule.getAudience(p1)
		end,
		publicAudience = UniverseConfigurationModule.PrivacyType.Public,
		getEligibility = GetAdUpsellEligibilityModule,
		observeEligibility = ObserveAdUpsellEligibilityModule,
		scheduleRetry = function(Delay, p1)
			return task.delay(Delay, p1)
		end,
		cancelRetry = function(ScheduleRetryResult)
			task.cancel(ScheduleRetryResult)
		end
	} else nil
end

local function hasSuccessfulPublish(TurnState): boolean --[[ Line: 135 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: CreatorAgentChatModule (copy)
	return CreatorAgentChatModule.PublishToolUtils.getLatestSuccessfulResult(TurnState, { parseDirectText = true }) ~= nil
end

return function(p1)
	-- upvalues: defaultDependencies (copy), SignalsModule (copy), FFlagBuildAdUpsellPinnedModule (copy), ChatTypesModule (copy), CreatorAgentChatModule (copy), FFlagBuildAgentAdCampaignCardModule (copy), hasSuccessfulPublish (copy)
	local p2 = p1 or defaultDependencies()
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	local Tbl = {}
	local List = {}
	local AfterMessageKeys = {}
	local ScheduleRetryResult = nil
	local ObserveEligibilityResults = {}
	local Count = 0
	local Callback = nil
	local _ = nil
	
	local function bumpRevision()
		-- upvalues: Signal2 (copy)
		Signal2(function(A: number): number
			return A + 1
		end)
	end
	
	local function getCardStorage() --[[ Line: 161 | Recovered 7 calls inlined by the compiler ]]
		-- upvalues: p2 (copy)
		return if p2 == nil then nil else p2.getAdCampaignCardStorage()
	end
	
	local function bumpAdCampaignRevision()
		-- upvalues: Signal2_1 (copy), Signal2 (copy)
		Signal2_1(function(A: number): number
			return A + 1
		end)
		Signal2(function(A: number): number
			return A + 1
		end)
	end
	
	local function recordCardMutation(p3, p4, HasPendingWrites)
		-- upvalues: Signal2_1 (copy), Signal2 (copy)
		if p4 or p3 and HasPendingWrites then
			Signal2_1(function(A: number): number
				return A + 1
			end)
			Signal2(function(A: number): number
				return A + 1
			end)
		end
		return p3, p4
	end
	
	local function disposeEligibilitySubscription(Id) --[[ Line: 183 | Recovered 5 calls inlined by the compiler ]]
		-- upvalues: ObserveEligibilityResults (copy)
		local ObserveEligibilityResult: () -> () = ObserveEligibilityResults[Id]
		
		if ObserveEligibilityResult ~= nil then
			ObserveEligibilityResults[Id] = nil
			ObserveEligibilityResult()
		end
	end
	
	local function removePending(Value)
		-- upvalues: Tbl (copy), ObserveEligibilityResults (copy), List (copy), disposeEligibilitySubscription (copy)
		if Tbl[Value] == nil then return end
		disposeEligibilitySubscription(Value)
		Tbl[Value] = nil
		local FoundIndex: number? = table.find(List, Value)
		
		if FoundIndex ~= nil then
			table.remove(List, FoundIndex)
		end
	end
	
	local function retainPending(p3)
		-- upvalues: Tbl (copy), List (copy), ObserveEligibilityResults (copy), disposeEligibilitySubscription (copy)
		local Entry = Tbl[p3.id]
		
		if Entry ~= nil then
			return Entry
		end
		Tbl[p3.id] = p3
		table.insert(List, p3.id)
		while #List > 50 do
			local Removed = table.remove(List, 1)
			
			if Removed == nil then continue end
			disposeEligibilitySubscription(Removed)
			Tbl[Removed] = nil
		end
		return p3
	end
	
	local function canRetryAutomatically(p4): boolean --[[ Line: 224 | Recovered 4 calls inlined by the compiler ]]
		return not p4.isAwaitingEligibility and (if p4.requiresAudienceVerification and p4.isEligiblePublish == nil then not p4.isVerifyingAudience and p4.audienceVerificationAttempts < 3 else p4.storagePersistenceAttempts < 3)
	end
	
	local function hasAutomaticallyRetryableEvent(): boolean
		-- upvalues: List (copy), Tbl (copy), canRetryAutomatically (copy)
		for _, Value in List do
			local Entry = Tbl[Value]
			
			if Entry ~= nil and canRetryAutomatically(Entry) then
				return true
			end
		end
		return false
	end
	
	local function v38()
		-- upvalues: p2 (copy), ScheduleRetryResult (ref), List (copy), Tbl (copy), Count (ref), Callback (ref), v38 (ref), canRetryAutomatically (copy)
		if p2 ~= nil and ScheduleRetryResult == nil then
			local Flag = false
			
			for _, Value in List do
				local Entry = Tbl[Value]
				
				if Entry ~= nil and canRetryAutomatically(Entry) then
					Flag = true
					break
				end
			end
			if Flag then
				local Count1 = Count
				ScheduleRetryResult = p2.scheduleRetry(1, function()
					-- upvalues: ScheduleRetryResult (upval), Count (upval), Count1 (copy), List (upval), Tbl (upval), Callback (upval), v38 (upval), canRetryAutomatically (upval)
					ScheduleRetryResult = nil
					
					if Count ~= Count1 then return end
					for _, Value in table.clone(List) do
						local Entry = Tbl[Value]
						
						if Entry ~= nil and canRetryAutomatically(Entry) then
							Callback(Entry)
						end
					end
					local Flag = false
					
					for _, Value1 in List do
						local Entry = Tbl[Value1]
						
						if Entry ~= nil and canRetryAutomatically(Entry) then
							Flag = true
							break
						end
					end
					if Flag then
						v38()
					end
				end)
			end
		end
	end
	
	local function persistEvent(p4)
		-- upvalues: p2 (copy), FFlagBuildAdUpsellPinnedModule (upval), AfterMessageKeys (copy), Signal2 (copy), Tbl (copy), ObserveEligibilityResults (copy), List (copy), v38 (ref), disposeEligibilitySubscription (copy)
		if p2 == nil then return end
		local Data = {
			universeId = p4.universeId,
			sessionId = p4.sessionId,
			eventId = p4.id,
			afterMessageKey = p4.afterMessageKey,
			isEligiblePublish = p4.isEligiblePublish == true
		}
		local RecordCompletedTurnResult = nil
		local RecordCompletedTurnResult2 = nil
		
		if p4.isCompletedTurn then
			RecordCompletedTurnResult, RecordCompletedTurnResult2 = p2.recordCompletedTurn(Data)
		else
			RecordCompletedTurnResult, RecordCompletedTurnResult2 = p2.recordPublish(Data)
		end
		if RecordCompletedTurnResult2 then
			if FFlagBuildAdUpsellPinnedModule and p4.afterMessageKey ~= nil then
				AfterMessageKeys[p4.id] = p4.afterMessageKey
			end
			Signal2(function(A: number): number
				return A + 1
			end)
		end
		if RecordCompletedTurnResult or RecordCompletedTurnResult2 then
			local Id = p4.id
			
			if Tbl[Id] == nil then return end
			disposeEligibilitySubscription(Id)
			Tbl[Id] = nil
			local FoundIndex: number? = table.find(List, Id)
			
			if FoundIndex ~= nil then
				table.remove(List, FoundIndex)
			end
		else
			p4.storagePersistenceAttempts += 1
			
			if p4.storagePersistenceAttempts < 3 then
				v38()
			end
		end
	end
	
	local function handleAudienceVerificationFailure(p4) --[[ Line: 304 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: v38 (ref)
		p4.isVerifyingAudience = false
		p4.audienceVerificationAttempts += 1
		
		if p4.audienceVerificationAttempts < 3 then
			v38()
		end
	end
	
	local function awaitEligibility(p4, p5)
		-- upvalues: p2 (copy), Count (ref), Tbl (copy), ObserveEligibilityResults (copy), persistEvent (copy), disposeEligibilitySubscription (copy)
		if p2 == nil then return end
		p4.isVerifyingAudience = false
		
		if p4.isAwaitingEligibility then return end
		p4.isAwaitingEligibility = true
		local Count1 = Count
		local v1 = nil
		local Flag = false
		local ObserveEligibilityResult: () -> () = p2.observeEligibility(p4.universeId, function()
			-- upvalues: Count (upval), Count1 (copy), Tbl (upval), p4 (copy), p2 (upval), v1 (ref), ObserveEligibilityResults (upval), Flag (ref), p5 (copy), persistEvent (upval), disposeEligibilitySubscription (upval)
			if Count ~= Count1 or Tbl[p4.id] ~= p4 then return end
			local Eligibility = p2.getEligibility(p4.universeId)
			
			if not Eligibility.isResolved then return end
			p4.isAwaitingEligibility = false
			
			if v1 == nil then
				Flag = true
			else
				local Id = p4.id
				disposeEligibilitySubscription(Id)
			end
			p4.isEligiblePublish = p2.getAudience(p5) == p2.publicAudience and (Eligibility.isEligible and Eligibility.freePromotionsRemaining > 0)
			persistEvent(p4)
		end)
		v1 = ObserveEligibilityResult
		
		if Flag then
			ObserveEligibilityResult()
		else
			ObserveEligibilityResults[p4.id] = ObserveEligibilityResult
		end
	end
	
	Callback = function(p4)
		-- upvalues: p2 (copy), Tbl (copy), persistEvent (copy), v38 (ref), Count (ref), awaitEligibility (copy), handleAudienceVerificationFailure (copy)
		if p2 == nil or Tbl[p4.id] ~= p4 then return end
		if not p4.requiresAudienceVerification or p4.isEligiblePublish ~= nil then
			persistEvent(p4)
			
			return
		end
		if p4.isVerifyingAudience or p4.isAwaitingEligibility then return end
		p4.isVerifyingAudience = true
		local Success, Result = pcall(p2.refreshSummary, p4.universeId)
		
		if Success and Result ~= nil then
			local Count1 = Count
			Result:andThen(function(Result)
				-- upvalues: Count (upval), Count1 (copy), Tbl (upval), p4 (copy), p2 (upval), awaitEligibility (upval), persistEvent (upval)
				if Count ~= Count1 or Tbl[p4.id] ~= p4 then return end
				local Eligibility = p2.getEligibility(p4.universeId)
				
				if Eligibility.isResolved then
					p4.isVerifyingAudience = false
					p4.isEligiblePublish = p2.getAudience(Result) == p2.publicAudience and (Eligibility.isEligible and Eligibility.freePromotionsRemaining > 0)
					persistEvent(p4)
				else
					awaitEligibility(p4, Result)
				end
			end, function()
				-- upvalues: Count (upval), Count1 (copy), Tbl (upval), p4 (copy), v38 (upval), handleAudienceVerificationFailure (upval)
				if Count ~= Count1 or Tbl[p4.id] ~= p4 then return end
				handleAudienceVerificationFailure(p4)
			end)
			
			return
		end
		handleAudienceVerificationFailure(p4)
	end
	
	local function disposeAllEligibilitySubscriptions()
		-- upvalues: ObserveEligibilityResults (copy)
		local List = {}
		
		for ObserveEligibilityResult in ObserveEligibilityResults do
			table.insert(List, ObserveEligibilityResult)
		end
		for _, Value in List do
			local ObserveEligibilityResult1: () -> () = ObserveEligibilityResults[Value]
			
			if ObserveEligibilityResult1 ~= nil then
				ObserveEligibilityResults[Value] = nil
				ObserveEligibilityResult1()
			end
		end
	end
	
	return {
		recordAdCampaignAttempt = if FFlagBuildAgentAdCampaignCardModule then function(p4, p5): boolean
			-- upvalues: p2 (copy), Signal2_1 (copy), Signal2 (copy), getCardStorage (copy)
			local CardStorage = getCardStorage()
			
			if CardStorage == nil or not CardStorage.saveAttempt(p4, p5) then
				return false
			else
				Signal2_1(function(A: number): number
					return A + 1
				end)
				Signal2(function(A: number): number
					return A + 1
				end)
				
				return true
			end
		end else nil,
		getAdCampaignCard = if FFlagBuildAgentAdCampaignCardModule then function(p4, p5)
			-- upvalues: p2 (copy), getCardStorage (copy)
			local CardStorage = getCardStorage()
			
			if CardStorage == nil then
				return { isAvailable = false, isPersisted = false }
			else
				return CardStorage.get(p4, p5)
			end
		end else nil,
		listAdCampaignCards = if FFlagBuildAgentAdCampaignCardModule then function(p4)
			-- upvalues: p2 (copy), getCardStorage (copy)
			local CardStorage = getCardStorage()
			
			if CardStorage == nil then
				return { isAvailable = false, records = {} }
			else
				return CardStorage.list(p4)
			end
		end else nil,
		recordAdCampaignCreatedReceipt = if FFlagBuildAgentAdCampaignCardModule then function(p4)
			-- upvalues: p2 (copy), recordCardMutation (copy), getCardStorage (copy)
			local CardStorage = getCardStorage()
			
			if CardStorage == nil then
				return false, false
			else
				local HasPendingWrites = CardStorage.hasPendingWrites()
				local ConfirmResult, ConfirmResult2 = CardStorage.confirm(p4)
				
				return recordCardMutation(ConfirmResult, ConfirmResult2, HasPendingWrites)
			end
		end else nil,
		retryAdCampaignCardWrites = if FFlagBuildAgentAdCampaignCardModule then function(): boolean
			-- upvalues: p2 (copy), Signal2_1 (copy), Signal2 (copy), getCardStorage (copy)
			local CardStorage = getCardStorage()
			
			if CardStorage == nil then
				return false
			end
			local HasPendingWrites = CardStorage.hasPendingWrites()
			
			if not CardStorage.retryWrites() then
				return false
			end
			if HasPendingWrites then
				Signal2_1(function(A: number): number
					return A + 1
				end)
				Signal2(function(A: number): number
					return A + 1
				end)
			end
			return true
		end else nil,
		pruneAdCampaignCards = if FFlagBuildAgentAdCampaignCardModule then function(p4)
			-- upvalues: p2 (copy), Signal2_1 (copy), Signal2 (copy), getCardStorage (copy)
			local CardStorage = getCardStorage()
			
			if CardStorage == nil then
				return false, false
			end
			local PruneResult, PruneResult2 = CardStorage.prune(p4)
			
			if PruneResult2 then
				Signal2_1(function(A: number): number
					return A + 1
				end)
				Signal2(function(A: number): number
					return A + 1
				end)
			end
			return PruneResult, PruneResult2
		end else nil,
		getRevision = Signal,
		getAdCampaignRevision = Signal1,
		reportAssistantTurnCompleted = function(p4)
			-- upvalues: p2 (copy), ChatTypesModule (upval), CreatorAgentChatModule (upval), retainPending (copy), Callback (ref), hasSuccessfulPublish (upval)
			if p2 == nil or p4.universeId == 0 or p2.isDismissedPermanently(p4.universeId) then return end
			local AssistantTurnAnchorKey = ChatTypesModule.makeAssistantTurnAnchorKey(p4.sessionId, p4.latestSequenceId)
			
			if AssistantTurnAnchorKey ~= nil then
				local ChatName: string = `chat:{p4.universeId}:{AssistantTurnAnchorKey}`
				local HasSuccessfulPublish: boolean = hasSuccessfulPublish(p4.turnState)
				local RetainPendingResult = retainPending({
					isCompletedTurn = true,
					isVerifyingAudience = false,
					isAwaitingEligibility = false,
					audienceVerificationAttempts = 0,
					storagePersistenceAttempts = 0,
					id = ChatName,
					universeId = p4.universeId,
					sessionId = if p4.sessionId == "" then nil else p4.sessionId,
					afterMessageKey = AssistantTurnAnchorKey,
					isEligiblePublish = if HasSuccessfulPublish then nil else false,
					requiresAudienceVerification = HasSuccessfulPublish
				})
				Callback(RetainPendingResult)
			end
		end,
		reportMenuPublish = function(UniverseId, p4, p5, p6)
			-- upvalues: p2 (copy), retainPending (copy), Callback (ref)
			if p2 ~= nil and UniverseId ~= 0 and p5 ~= "" and not p2.isDismissedPermanently(UniverseId) then
				local Eligibility = p2.getEligibility(UniverseId)
				local NoIsResolved: boolean = p6 and not Eligibility.isResolved
				local RetainPendingResult = retainPending({
					afterMessageKey = nil,
					isCompletedTurn = false,
					isVerifyingAudience = false,
					isAwaitingEligibility = false,
					audienceVerificationAttempts = 0,
					storagePersistenceAttempts = 0,
					id = `menu:{UniverseId}:{p5}`,
					universeId = UniverseId,
					sessionId = if p4 == "" then nil else p4,
					isEligiblePublish = if NoIsResolved then nil else p6 and (Eligibility.isEligible and Eligibility.freePromotionsRemaining > 0),
					requiresAudienceVerification = NoIsResolved
				})
				Callback(RetainPendingResult)
			end
		end,
		retryStorageRead = function()
			-- upvalues: FFlagBuildAgentAdCampaignCardModule (upval), p2 (copy), Signal2_1 (copy), Signal2 (copy), List (copy), Tbl (copy), Callback (ref), getCardStorage (copy)
			if FFlagBuildAgentAdCampaignCardModule then
				local CardStorage = getCardStorage()
				
				if CardStorage ~= nil and CardStorage.hasPendingWrites() and CardStorage.retryWrites() then
					Signal2_1(function(A: number): number
						return A + 1
					end)
					Signal2(function(A: number): number
						return A + 1
					end)
				end
			end
			if p2 ~= nil and p2.retryStorageRead() then
				if FFlagBuildAgentAdCampaignCardModule then
					Signal2_1(function(A: number): number
						return A + 1
					end)
					Signal2(function(A: number): number
						return A + 1
					end)
				else
					Signal2(function(A: number): number
						return A + 1
					end)
				end
				for _, Value in table.clone(List) do
					local Entry = Tbl[Value]
					
					if Entry ~= nil then
						Entry.storagePersistenceAttempts = 0
						Callback(Entry)
					end
				end
			end
		end,
		attachPendingMilestones = function(p4, p5, p6)
			-- upvalues: p2 (copy), Signal2 (copy)
			if p2 ~= nil then
				p2.attachPendingMilestones(p4, p5, p6)
				Signal2(function(A: number): number
					return A + 1
				end)
			end
		end,
		pruneAnchors = function(p4, p5, p6)
			-- upvalues: FFlagBuildAdUpsellPinnedModule (upval), p2 (copy), Signal2 (copy)
			if FFlagBuildAdUpsellPinnedModule or p2 == nil then
				return false
			end
			local PruneAnchorsResult, PruneAnchorsResult2 = p2.pruneAnchors(p4, p5, p6)
			
			if PruneAnchorsResult2 then
				Signal2(function(A: number): number
					return A + 1
				end)
			end
			return PruneAnchorsResult
		end,
		getTransientCongratsMessageKey = function(p4)
			-- upvalues: FFlagBuildAdUpsellPinnedModule (upval), AfterMessageKeys (copy)
			return if FFlagBuildAdUpsellPinnedModule then AfterMessageKeys[p4] else nil
		end,
		markAnchorImpressed = function(p4, p5, p6)
			-- upvalues: p2 (copy), Signal2 (copy)
			if p2 == nil then
				return false
			end
			local MarkAnchorImpressedResult = p2.markAnchorImpressed(p4, p5, p6)
			
			if MarkAnchorImpressedResult then
				Signal2(function(A: number): number
					return A + 1
				end)
			end
			return MarkAnchorImpressedResult
		end,
		dismissPermanently = function(UniverseId)
			-- upvalues: p2 (copy), List (copy), Tbl (copy), ObserveEligibilityResults (copy), Signal2 (copy), disposeEligibilitySubscription (copy)
			if p2 ~= nil then
				for _, Value in table.clone(List) do
					local Entry = Tbl[Value]
					
					if Entry ~= nil and Entry.universeId == UniverseId and Tbl[Value] ~= nil then
						disposeEligibilitySubscription(Value)
						Tbl[Value] = nil
						local FoundIndex: number? = table.find(List, Value)
						
						if FoundIndex ~= nil then
							table.remove(List, FoundIndex)
						end
					end
				end
				p2.dismissPermanently(UniverseId)
				Signal2(function(A: number): number
					return A + 1
				end)
			end
		end,
		reset = function()
			-- upvalues: Count (ref), p2 (copy), ScheduleRetryResult (ref), disposeAllEligibilitySubscriptions (copy), Tbl (copy), List (copy), FFlagBuildAdUpsellPinnedModule (upval), AfterMessageKeys (copy), Signal2 (copy), Signal2_1 (copy)
			Count += 1
			
			if p2 ~= nil and ScheduleRetryResult ~= nil then
				p2.cancelRetry(ScheduleRetryResult)
			end
			ScheduleRetryResult = nil
			disposeAllEligibilitySubscriptions()
			table.clear(Tbl)
			table.clear(List)
			
			if FFlagBuildAdUpsellPinnedModule then
				table.clear(AfterMessageKeys)
			end
			Signal2(0)
			Signal2_1(0)
		end
	}
end