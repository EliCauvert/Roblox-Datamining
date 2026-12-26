-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 25.1ms ]]

local v1 = DateTime
local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Parent = WhatsNew.Parent
local EnumsModule = require(WhatsNew.Enums)
local EntryStorageModule = require(WhatsNew.storage.EntryStorage)
local FFlagWhatsNewCompleteOnOpenActionModule = require(WhatsNew.Flags.FFlagWhatsNewCompleteOnOpenAction)
local SignalsModule = require(Parent.Signals)
local _ = require(WhatsNew.Types)
local WhatsNewTelemetryModule = require(WhatsNew.telemetry.WhatsNewTelemetry)
local LoadWhatsNewRegistryModule = require(WhatsNew.registry.LoadWhatsNewRegistry)
local _ = require(WhatsNew.registry.ScopeActions)

local function createIdleState(ScreenScopeId)
	-- upvalues: EnumsModule (copy)
	return {
		activeTourType = nil,
		globalTotalSteps = 0,
		globalStepIndex = nil,
		currentScopeTour = nil,
		currentEntry = nil,
		currentTipIndex = 0,
		screenScopeId = ScreenScopeId,
		scopeStack = {},
		surface = EnumsModule.WhatsNewSurface.Idle
	}
end

local function hasBeenSeen(Id): boolean --[[ Line: 46 | Recovered 12 calls inlined by the compiler ]]
	-- upvalues: EntryStorageModule (copy)
	local Entry = EntryStorageModule.getEntries()[Id]
	
	return Entry ~= nil and Entry.seen ~= nil
end

local function isEligibleForNewSession(p1) --[[ Line: 52 | Recovered 11 calls inlined by the compiler ]]
	-- upvalues: EntryStorageModule (copy), hasBeenSeen (copy)
	local ToShow = p1.toShow
	
	if ToShow then
		ToShow = not hasBeenSeen(p1.id)
	end
	return ToShow
end

local function countEligibleTips(p1): number
	-- upvalues: EntryStorageModule (copy), hasBeenSeen (copy), isEligibleForNewSession (copy)
	local NewStepCount = 0
	
	for _, TourTip in p1.tourTips do
		if isEligibleForNewSession(TourTip) then
			NewStepCount += TourTip.stepCount
		end
	end
	return NewStepCount
end

local function tourHasEligibleRootTips(p2): boolean
	-- upvalues: EntryStorageModule (copy), hasBeenSeen (copy), isEligibleForNewSession (copy)
	for _, TourTip in p2.tourTips do
		if isEligibleForNewSession(TourTip) then
			return true
		end
	end
	return false
end

local function findFirstEligibleTipIndex(p3)
	-- upvalues: EntryStorageModule (copy), hasBeenSeen (copy), isEligibleForNewSession (copy)
	for i, TourTip in p3.tourTips do
		if isEligibleForNewSession(TourTip) then
			return i
		end
	end
	return nil
end

local function findNextVisibleTipIndexFrom(p4, p5): number?
	for i = p5, #p4.tourTips do
		if p4.tourTips[i].toShow then
			return i
		end
	end
	return nil
end

local function findPreviousVisibleTipIndexFrom(p6, p7): number?
	for i = p7, 1, -1 do
		if p6.tourTips[i].toShow then
			return i
		end
	end
	return nil
end

local function findGatewayTipByOpenActionKey(Scope, OpenActionKey)
	-- upvalues: findGatewayTipByOpenActionKey (copy)
	local GatewayTipByOpenActionKey = nil
	for _, TourTip in Scope.tourTips do
		local Gateway = TourTip.gateway
		
		if Gateway ~= nil and Gateway.openActionKey == OpenActionKey then
			return TourTip
		elseif Gateway ~= nil then
			GatewayTipByOpenActionKey = findGatewayTipByOpenActionKey(Gateway.scope, OpenActionKey)
			
			if GatewayTipByOpenActionKey ~= nil then
				return GatewayTipByOpenActionKey
			end
		end
	end
	return nil
end

local function findCloseActionKeyForScope(ScopeTree, Id)
	-- upvalues: findCloseActionKeyForScope (copy)
	local Gateway = nil
	local CloseActionKeyForScope = nil
	for _, TourTip in ScopeTree.tourTips do
		Gateway = TourTip.gateway
		
		if Gateway ~= nil then
			if Gateway.scope.id == Id then
				return Gateway.closeActionKey
			end
			CloseActionKeyForScope = findCloseActionKeyForScope(Gateway.scope, Id)
			
			if CloseActionKeyForScope ~= nil then
				return CloseActionKeyForScope
			end
		end
	end
	return nil
end

local function getCloseActionKeyForFrame(p8) --[[ Line: 136 | Recovered 3 calls inlined by the compiler ]]
	local TourTip = p8.parentScopeTour.tourTips[p8.parentTipIndex]
	local Gateway = TourTip.gateway
	assert(Gateway ~= nil, `parent tip '{TourTip.id}' is missing gateway for scope stack frame`)
	
	return Gateway.closeActionKey
end

local function popScopeStack(Tbl)
	local Entry = Tbl[#Tbl]
	local Copy = table.clone(Tbl)
	table.remove(Copy)
	
	return Entry, Copy
end

local function markEntrySeen(Id) --[[ Line: 151 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: EntryStorageModule (copy), v1 (copy)
	EntryStorageModule.markSeen(Id, v1.now():ToIsoDate())
end

local function markTipsSeenFromCurrent(CurrentScopeTour, Id, Tbl)
	-- upvalues: EntryStorageModule (copy), v1 (copy), WhatsNewTelemetryModule (copy), markEntrySeen (copy)
	local Flag = false
	
	local function runtimeStateForTip(CurrentEntry) --[[ Line: 162 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.currentEntry = CurrentEntry
		
		return Copy
	end
	
	for _, TourTip in CurrentScopeTour.tourTips do
		local IsIdMatch = TourTip.id == Id
		
		if IsIdMatch then
			Flag = true
		end
		if Flag then
			markEntrySeen(TourTip.id)
			
			if not IsIdMatch then
				WhatsNewTelemetryModule.logTourtipInteraction(WhatsNewTelemetryModule.InteractionType.SKIP, TourTip.id, nil, runtimeStateForTip(TourTip), WhatsNewTelemetryModule.SkipReason.TOUR_ENDED_EARLY)
			end
		end
	end
end

return function()
	-- upvalues: SignalsModule (copy), createIdleState (copy), EnumsModule (copy), WhatsNewTelemetryModule (copy), markTipsSeenFromCurrent (copy), LoadWhatsNewRegistryModule (copy), findCloseActionKeyForScope (copy), EntryStorageModule (copy), findGatewayTipByOpenActionKey (copy), FFlagWhatsNewCompleteOnOpenActionModule (copy), v1 (copy), getCloseActionKeyForFrame (copy), hasBeenSeen (copy), markEntrySeen (copy), isEligibleForNewSession (copy)
	local RootTourMap = nil
	local ScopeActions = nil
	local Flag = false
	
	local function assertInitialized() --[[ Line: 193 | Recovered 9 calls inlined by the compiler ]]
		-- upvalues: Flag (ref), RootTourMap (ref), ScopeActions (ref)
		assert(Flag and (RootTourMap ~= nil and ScopeActions ~= nil), "WhatsNew store not initialized. Call initialize first.")
	end
	
	local function getRootTourAndScopeActions()
		-- upvalues: Flag (ref), RootTourMap (ref), ScopeActions (ref), assertInitialized (copy)
		assertInitialized()
		
		return RootTourMap, ScopeActions
	end
	
	local Tbl = {}
	local Signal, Signal2 = SignalsModule.createSignal((createIdleState("")))
	
	local function resolveSurfaceForAnchor(AnchorId) --[[ Line: 205 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Tbl (copy), EnumsModule (upval)
		local Entry = Tbl[AnchorId]
		
		return if Entry == nil or not Entry.isReady then EnumsModule.WhatsNewSurface.WaitingForAnchor else EnumsModule.WhatsNewSurface.TourTip
	end
	
	local function refreshSurfaceForCurrentEntry()
		-- upvalues: Signal (copy), Signal2 (copy), Tbl (copy), EnumsModule (upval), resolveSurfaceForAnchor (copy)
		local SignalResult = Signal(false)
		local CurrentEntry = SignalResult.currentEntry
		
		if CurrentEntry ~= nil then
			Signal2({
				scopeStack = SignalResult.scopeStack,
				screenScopeId = SignalResult.screenScopeId,
				activeTourType = SignalResult.activeTourType,
				globalTotalSteps = SignalResult.globalTotalSteps,
				globalStepIndex = SignalResult.globalStepIndex,
				currentScopeTour = SignalResult.currentScopeTour,
				currentEntry = CurrentEntry,
				currentTipIndex = SignalResult.currentTipIndex,
				surface = resolveSurfaceForAnchor(CurrentEntry.anchorId)
			})
		end
	end
	
	local function showTipAt(CurrentScopeTour, CurrentTipIndex, TourTip, IdleState)
		-- upvalues: Signal (copy), Signal2 (copy), Tbl (copy), EnumsModule (upval), resolveSurfaceForAnchor (copy)
		local SignalResult = Signal(false)
		Signal2({
			screenScopeId = IdleState.screenScopeId or SignalResult.screenScopeId,
			activeTourType = if IdleState.activeTourType == nil then SignalResult.activeTourType else IdleState.activeTourType,
			globalTotalSteps = IdleState.globalTotalSteps or SignalResult.globalTotalSteps,
			globalStepIndex = if IdleState.globalStepIndex == nil then SignalResult.globalStepIndex else IdleState.globalStepIndex,
			currentScopeTour = CurrentScopeTour,
			currentEntry = TourTip,
			currentTipIndex = CurrentTipIndex,
			scopeStack = IdleState.scopeStack or SignalResult.scopeStack,
			surface = resolveSurfaceForAnchor(TourTip.anchorId)
		})
	end
	
	local function resetToIdle() --[[ Line: 258 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Signal2 (copy), createIdleState (upval), Signal (copy)
		Signal2((createIdleState(Signal(false).screenScopeId)))
	end
	
	local Flag1 = false
	
	local function invokeCloseAction(ScopeActions, p9) --[[ Line: 278 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Flag1 (ref)
		Flag1 = true
		local Success, Result = pcall(function()
			-- upvalues: ScopeActions (copy), p9 (copy)
			ScopeActions:invoke(p9)
		end)
		Flag1 = false
		
		if not Success then
			error(Result)
		end
	end
	
	local function exitNestedScope(p9, Tbl)
		-- upvalues: Flag1 (ref), invokeCloseAction (copy), getCloseActionKeyForFrame (upval)
		local Entry = Tbl[#Tbl]
		local Copy = table.clone(Tbl)
		table.remove(Copy)
		local CloseActionKeyForFrame = getCloseActionKeyForFrame(Entry)
		invokeCloseAction(p9, CloseActionKeyForFrame)
		return Entry, Copy
	end
	
	local function markActiveScopeEndedEarly(IdleState)
		-- upvalues: WhatsNewTelemetryModule (upval), markTipsSeenFromCurrent (upval)
		if IdleState.currentEntry ~= nil then
			WhatsNewTelemetryModule.logTourtipInteraction(WhatsNewTelemetryModule.InteractionType.DISMISS, IdleState.currentEntry.id, WhatsNewTelemetryModule.Button.CLOSE, IdleState)
		end
		local CurrentScopeTour = IdleState.currentScopeTour
		local CurrentEntry = IdleState.currentEntry
		
		if CurrentScopeTour ~= nil and CurrentEntry ~= nil then
			markTipsSeenFromCurrent(CurrentScopeTour, CurrentEntry.id, IdleState)
		end
		WhatsNewTelemetryModule.logTourLifecycle(WhatsNewTelemetryModule.LifecycleType.TOUR_STOPPED, IdleState, WhatsNewTelemetryModule.StopReason.DISMISS)
	end
	
	local function completeTour(p9)
		-- upvalues: Signal (copy), EnumsModule (upval), markActiveScopeEndedEarly (copy), Flag (ref), RootTourMap (ref), ScopeActions (ref), WhatsNewTelemetryModule (upval), Flag1 (ref), showTipAt (copy), Signal2 (copy), createIdleState (upval), LoadWhatsNewRegistryModule (upval), findCloseActionKeyForScope (upval), invokeCloseAction (copy), assertInitialized (copy), resetToIdle (copy), getCloseActionKeyForFrame (upval)
		local SignalResult = Signal(false)
		
		if SignalResult.surface == EnumsModule.WhatsNewSurface.Idle then return end
		local IsEarlyDismiss: boolean = p9 ~= nil and p9.earlyDismiss == true
		
		if IsEarlyDismiss then
			markActiveScopeEndedEarly(SignalResult)
		end
		local ScopeStack = SignalResult.scopeStack
		assertInitialized()
		local ScopeActions1 = ScopeActions
		
		if #ScopeStack > 0 then
			local ScopeStackEntry = nil
			local CurrentTipIndex = nil
			if not IsEarlyDismiss then
				WhatsNewTelemetryModule.logTourLifecycle(WhatsNewTelemetryModule.LifecycleType.TOUR_COMPLETED, SignalResult)
			end
			while #ScopeStack > 0 do
				ScopeStackEntry = ScopeStack[#ScopeStack]
				local Copy = table.clone(ScopeStack)
				table.remove(Copy)
				local CloseActionKeyForFrame = getCloseActionKeyForFrame(ScopeStackEntry)
				invokeCloseAction(ScopeActions1, CloseActionKeyForFrame)
				ScopeStack = Copy
				local ParentScopeTour = ScopeStackEntry.parentScopeTour
				CurrentTipIndex = nil
				
				for i = ScopeStackEntry.parentTipIndex + 1, #ParentScopeTour.tourTips do
					if not ParentScopeTour.tourTips[i].toShow then
						continue
					end
					CurrentTipIndex = i
					break
				end
				if CurrentTipIndex ~= nil then
					showTipAt(ScopeStackEntry.parentScopeTour, CurrentTipIndex, ScopeStackEntry.parentScopeTour.tourTips[CurrentTipIndex], {
						scopeStack = ScopeStack,
						globalStepIndex = ScopeStackEntry.parentGlobalStepIndex + 1,
						globalTotalSteps = ScopeStackEntry.parentGlobalTotalSteps
					})
					
					return
				end
				WhatsNewTelemetryModule.logTourLifecycle(WhatsNewTelemetryModule.LifecycleType.TOUR_COMPLETED, {
					screenScopeId = SignalResult.screenScopeId,
					activeTourType = SignalResult.activeTourType,
					globalTotalSteps = ScopeStackEntry.parentGlobalTotalSteps,
					globalStepIndex = ScopeStackEntry.parentGlobalStepIndex,
					currentScopeTour = ScopeStackEntry.parentScopeTour,
					currentEntry = ScopeStackEntry.parentScopeTour.tourTips[ScopeStackEntry.parentTipIndex],
					currentTipIndex = ScopeStackEntry.parentTipIndex,
					scopeStack = ScopeStack,
					surface = SignalResult.surface
				})
			end
			resetToIdle()
		else
			if not IsEarlyDismiss then
				WhatsNewTelemetryModule.logTourLifecycle(WhatsNewTelemetryModule.LifecycleType.TOUR_COMPLETED, SignalResult)
			end
			local CurrentScopeTour = SignalResult.currentScopeTour
			
			if CurrentScopeTour ~= nil and SignalResult.activeTourType ~= nil and SignalResult.screenScopeId ~= "" then
				assertInitialized()
				local RootTour = RootTourMap[LoadWhatsNewRegistryModule.makeRootTourKey(SignalResult.screenScopeId, SignalResult.activeTourType)]
				
				if RootTour ~= nil then
					local CloseActionKeyForScope = findCloseActionKeyForScope(RootTour.scopeTree, CurrentScopeTour.id)
					
					if CloseActionKeyForScope ~= nil then
						invokeCloseAction(ScopeActions1, CloseActionKeyForScope)
					end
				end
			end
			resetToIdle()
		end
	end
	
	local function startTour(ScreenScopeId, ActiveTourType)
		-- upvalues: Flag (ref), RootTourMap (ref), ScopeActions (ref), LoadWhatsNewRegistryModule (upval), EntryStorageModule (upval), showTipAt (copy), WhatsNewTelemetryModule (upval), Signal (copy), assertInitialized (copy), hasBeenSeen (upval), isEligibleForNewSession (upval)
		assertInitialized()
		local RootTour = RootTourMap[LoadWhatsNewRegistryModule.makeRootTourKey(ScreenScopeId, ActiveTourType)]
		
		if RootTour == nil then return end
		local v2 = nil
		
		for i, TourTip in RootTour.scopeTree.tourTips do
			if isEligibleForNewSession(TourTip) then
				v2 = i
				break
			end
		end
		if v2 == nil then return end
		local ScopeTree = RootTour.scopeTree
		local CurrentTipIndex = v2
		local TourTip = RootTour.scopeTree.tourTips[v2]
		local Data = {
			globalStepIndex = 0,
			screenScopeId = ScreenScopeId,
			activeTourType = ActiveTourType
		}
		local NewStepCount = 0
		
		for _, TourTip1 in RootTour.scopeTree.tourTips do
			if isEligibleForNewSession(TourTip1) then
				NewStepCount += TourTip1.stepCount
			end
		end
		Data.globalTotalSteps = NewStepCount
		Data.scopeStack = {}
		showTipAt(ScopeTree, CurrentTipIndex, TourTip, Data)
		WhatsNewTelemetryModule.logTourLifecycle(WhatsNewTelemetryModule.LifecycleType.TOUR_STARTED, Signal(false), nil, WhatsNewTelemetryModule.StartContext.ROOT)
	end
	
	local function tryStartTour(ScreenScopeId, ActiveTourType): boolean --[[ Line: 425 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag (ref), RootTourMap (ref), ScopeActions (ref), LoadWhatsNewRegistryModule (upval), EntryStorageModule (upval), startTour (copy), assertInitialized (copy), hasBeenSeen (upval), isEligibleForNewSession (upval)
		assertInitialized()
		local RootTour = RootTourMap[LoadWhatsNewRegistryModule.makeRootTourKey(ScreenScopeId, ActiveTourType)]
		
		if RootTour ~= nil then
			local Flag1 = false
			
			for _, TourTip in RootTour.scopeTree.tourTips do
				if isEligibleForNewSession(TourTip) then
					Flag1 = true
					break
				end
			end
			if Flag1 then
				startTour(ScreenScopeId, ActiveTourType)
				
				return true
			end
		end
		return false
	end
	
	local Flag2 = false
	
	local function tryEnterNestedScope(p10): boolean
		-- upvalues: Flag2 (ref), Signal (copy), EnumsModule (upval), EntryStorageModule (upval), showTipAt (copy), WhatsNewTelemetryModule (upval), hasBeenSeen (upval), isEligibleForNewSession (upval)
		if Flag2 then
			return false
		end
		local SignalResult = Signal(false)
		
		if SignalResult.surface == EnumsModule.WhatsNewSurface.Idle or SignalResult.currentEntry == nil or SignalResult.currentScopeTour == nil or SignalResult.globalStepIndex == nil then
			return false
		end
		local CurrentScopeTour = SignalResult.currentScopeTour
		local Gateway = SignalResult.currentEntry.gateway
		
		if Gateway == nil or p10.openActionKey ~= nil and Gateway.openActionKey ~= p10.openActionKey then
			return false
		end
		local Scope = Gateway.scope
		local CurrentTipIndex = nil
		
		for i, TourTip in Scope.tourTips do
			if isEligibleForNewSession(TourTip) then
				CurrentTipIndex = i
				break
			end
		end
		if CurrentTipIndex == nil then
			return false
		end
		Flag2 = true
		local Success, Result = pcall(function()
			-- upvalues: SignalResult (copy), CurrentScopeTour (copy), Scope (copy), CurrentTipIndex (copy), showTipAt (upval), EntryStorageModule (upval), WhatsNewTelemetryModule (upval), Signal (upval), hasBeenSeen (upval), isEligibleForNewSession (upval)
			local Copy = table.clone(SignalResult.scopeStack)
			table.insert(Copy, {
				parentTipIndex = SignalResult.currentTipIndex,
				parentScopeTour = CurrentScopeTour,
				parentGlobalStepIndex = SignalResult.globalStepIndex,
				parentGlobalTotalSteps = SignalResult.globalTotalSteps
			})
			local TourTip = Scope.tourTips[CurrentTipIndex]
			local Data = { globalStepIndex = 0, scopeStack = Copy }
			local NewStepCount = 0
			
			for _, TourTip1 in Scope.tourTips do
				if isEligibleForNewSession(TourTip1) then
					NewStepCount += TourTip1.stepCount
				end
			end
			Data.globalTotalSteps = NewStepCount
			showTipAt(Scope, CurrentTipIndex, TourTip, Data)
			WhatsNewTelemetryModule.logTourLifecycle(WhatsNewTelemetryModule.LifecycleType.TOUR_STARTED, Signal(false), nil, WhatsNewTelemetryModule.StartContext.GATEWAY)
		end)
		Flag2 = false
		
		if not Success then
			error(Result)
		end
		return true
	end
	
	local function tryStartNestedFromIdle(OpenActionKey): boolean
		-- upvalues: Signal (copy), Flag (ref), RootTourMap (ref), ScopeActions (ref), EnumsModule (upval), LoadWhatsNewRegistryModule (upval), findGatewayTipByOpenActionKey (upval), EntryStorageModule (upval), showTipAt (copy), WhatsNewTelemetryModule (upval), assertInitialized (copy), hasBeenSeen (upval), isEligibleForNewSession (upval)
		local ScreenScopeId = Signal(false).screenScopeId
		
		if ScreenScopeId == "" then
			return false
		end
		assertInitialized()
		local RootTourMap1 = RootTourMap
		local v3 = nil
		local Scope = nil
		
		for _, ActiveTourType in EnumsModule.TourTypeList do
			local RootTour = RootTourMap1[LoadWhatsNewRegistryModule.makeRootTourKey(ScreenScopeId, ActiveTourType)]
			
			if RootTour ~= nil then
				local GatewayTipByOpenActionKey = findGatewayTipByOpenActionKey(RootTour.scopeTree, OpenActionKey)
				local Gateway = if GatewayTipByOpenActionKey == nil then nil else GatewayTipByOpenActionKey.gateway
				
				if Gateway ~= nil then
					Scope = Gateway.scope
					v3 = nil
					
					for i, TourTip in Scope.tourTips do
						if isEligibleForNewSession(TourTip) then
							v3 = i
							break
						end
					end
					if v3 ~= nil then
						local CurrentTipIndex = v3
						local TourTip = Scope.tourTips[v3]
						local Data = {
							globalStepIndex = 0,
							screenScopeId = ScreenScopeId,
							activeTourType = ActiveTourType,
							scopeStack = {}
						}
						local NewStepCount = 0
						
						for _, TourTip1 in Scope.tourTips do
							if isEligibleForNewSession(TourTip1) then
								NewStepCount += TourTip1.stepCount
							end
						end
						Data.globalTotalSteps = NewStepCount
						showTipAt(Scope, CurrentTipIndex, TourTip, Data)
						WhatsNewTelemetryModule.logTourLifecycle(WhatsNewTelemetryModule.LifecycleType.TOUR_STARTED, Signal(false), nil, WhatsNewTelemetryModule.StartContext.IDLE)
						
						return true
					end
				end
			end
		end
		return false
	end
	
	local function notifyScopeOpened(OpenActionKey)
		-- upvalues: Signal (copy), EnumsModule (upval), tryStartNestedFromIdle (copy), FFlagWhatsNewCompleteOnOpenActionModule (upval), EntryStorageModule (upval), v1 (upval), showTipAt (copy), completeTour (copy), tryEnterNestedScope (copy), markEntrySeen (upval), hasBeenSeen (upval), isEligibleForNewSession (upval)
		local SignalResult = Signal(false)
		
		if SignalResult.surface == EnumsModule.WhatsNewSurface.Idle then
			tryStartNestedFromIdle(OpenActionKey)
			
			return
		end
		if SignalResult.currentEntry == nil then return end
		local CurrentEntry = SignalResult.currentEntry
		
		if FFlagWhatsNewCompleteOnOpenActionModule and CurrentEntry.completeOnOpenActionKey == OpenActionKey then
			markEntrySeen(CurrentEntry.id)
			local CurrentScopeTour = SignalResult.currentScopeTour
			local NewGlobalStepIndex = if SignalResult.globalStepIndex == nil then nil else SignalResult.globalStepIndex + 1
			
			if CurrentScopeTour ~= nil and NewGlobalStepIndex ~= nil and NewGlobalStepIndex < SignalResult.globalTotalSteps then
				local CurrentTipIndex: number? = nil
				
				for i = SignalResult.currentTipIndex + 1, #CurrentScopeTour.tourTips do
					if not CurrentScopeTour.tourTips[i].toShow then
						continue
					end
					CurrentTipIndex = i
					break
				end
				if CurrentTipIndex ~= nil then
					showTipAt(CurrentScopeTour, CurrentTipIndex, CurrentScopeTour.tourTips[CurrentTipIndex], { globalStepIndex = NewGlobalStepIndex })
					
					return
				end
			end
			completeTour()
		else
			local Gateway = CurrentEntry.gateway
			
			if Gateway == nil or Gateway.openActionKey ~= OpenActionKey then return end
			if SignalResult.currentScopeTour ~= nil and SignalResult.currentScopeTour.id == Gateway.scope.id then return end
			local v4 = nil
			
			for i, TourTip in Gateway.scope.tourTips do
				if isEligibleForNewSession(TourTip) then
					v4 = i
					break
				end
			end
			if v4 ~= nil then
				markEntrySeen(CurrentEntry.id)
				tryEnterNestedScope({ openActionKey = OpenActionKey })
			end
		end
	end
	
	local function notifyScopeClosed(p11)
		-- upvalues: Signal (copy), Flag1 (ref), Flag2 (ref), EnumsModule (upval), completeTour (copy), Flag (ref), RootTourMap (ref), ScopeActions (ref), LoadWhatsNewRegistryModule (upval), findCloseActionKeyForScope (upval), assertInitialized (copy), getCloseActionKeyForFrame (upval)
		local SignalResult = Signal(false)
		
		if Flag1 or Flag2 or SignalResult.surface == EnumsModule.WhatsNewSurface.Idle then return end
		local ScopeStack = SignalResult.scopeStack
		local ScopeStackEntry = ScopeStack[#ScopeStack]
		
		if ScopeStackEntry == nil then
			local CurrentScopeTour = SignalResult.currentScopeTour
			
			if CurrentScopeTour == nil or SignalResult.activeTourType == nil or SignalResult.screenScopeId == "" then return end
			assertInitialized()
			local RootTour = RootTourMap[LoadWhatsNewRegistryModule.makeRootTourKey(SignalResult.screenScopeId, SignalResult.activeTourType)]
			
			if RootTour == nil then return end
			if findCloseActionKeyForScope(RootTour.scopeTree, CurrentScopeTour.id) == p11 then
				completeTour({ earlyDismiss = true })
				
				return
			end
		else
			if getCloseActionKeyForFrame(ScopeStackEntry) == p11 then
				completeTour({ earlyDismiss = true })
			end
		end
	end
	
	return {
		initialize = function(p11)
			-- upvalues: Flag (ref), RootTourMap (ref), ScopeActions (ref), notifyScopeOpened (copy), notifyScopeClosed (copy), Signal (copy)
			if not Flag then
				RootTourMap = p11.rootTourMap
				ScopeActions = p11.scopeActions
				assert(ScopeActions ~= nil, "scopeActions is required")
				Flag = true
				ScopeActions:startOpenStateWiring({
					notifyScopeOpened = notifyScopeOpened,
					notifyScopeClosed = notifyScopeClosed,
					getRuntimeStateSignal = Signal
				})
			end
		end,
		resetForTests = function()
			-- upvalues: ScopeActions (ref), Flag (ref), RootTourMap (ref), Tbl (copy), Signal2 (copy), createIdleState (upval)
			if ScopeActions ~= nil then
				ScopeActions:stopOpenStateWiring()
			end
			Flag = false
			RootTourMap = nil
			ScopeActions = nil
			table.clear(Tbl)
			Signal2((createIdleState("")))
		end,
		getRuntimeState = function()
			-- upvalues: Signal (copy)
			return Signal(false)
		end,
		getRuntimeStateSignal = Signal,
		getCurrentScope = function()
			-- upvalues: Signal (copy)
			return Signal(false).currentScopeTour
		end,
		getCurrentEntry = function()
			-- upvalues: Signal (copy)
			return Signal(false).currentEntry
		end,
		getGlobalStepIndex = function()
			-- upvalues: Signal (copy)
			return Signal(false).globalStepIndex
		end,
		getGlobalTotalSteps = function()
			-- upvalues: Signal (copy)
			local SignalResult = Signal(false)
			
			return if SignalResult.activeTourType == nil then 0 else SignalResult.globalTotalSteps
		end,
		registerAnchor = function(AnchorId, Ref)
			-- upvalues: Tbl (copy), Signal (copy), refreshSurfaceForCurrentEntry (copy)
			local Entry = Tbl[AnchorId]
			
			if Entry ~= nil and Entry.ref == Ref then return end
			if Entry ~= nil and Entry.ref.Parent ~= nil then
				warn(`WhatsNew anchor '{AnchorId}' is already registered; replacing with new registration`)
			end
			Tbl[AnchorId] = { isReady = false, ref = Ref }
			local SignalResult = Signal(false)
			
			if SignalResult.currentEntry ~= nil and SignalResult.currentEntry.anchorId == AnchorId then
				refreshSurfaceForCurrentEntry()
			end
		end,
		getAnchorRef = function(p11)
			-- upvalues: Tbl (copy)
			local Entry = Tbl[p11]
			
			return if Entry == nil then nil else Entry.ref
		end,
		setAnchorReady = function(AnchorId, IsReady, Ref)
			-- upvalues: Tbl (copy), Signal (copy), refreshSurfaceForCurrentEntry (copy)
			local Entry = Tbl[AnchorId]
			
			if Entry == nil then return end
			if Ref ~= nil and Entry.ref ~= Ref then return end
			Entry.isReady = IsReady
			local SignalResult = Signal(false)
			
			if SignalResult.currentEntry ~= nil and SignalResult.currentEntry.anchorId == AnchorId then
				refreshSurfaceForCurrentEntry()
			end
		end,
		unregisterAnchor = function(AnchorId, Ref)
			-- upvalues: Tbl (copy), Signal (copy), refreshSurfaceForCurrentEntry (copy)
			local Entry = Tbl[AnchorId]
			
			if Entry == nil then return end
			if Ref ~= nil and Entry.ref ~= Ref then return end
			Tbl[AnchorId] = nil
			local SignalResult = Signal(false)
			
			if SignalResult.currentEntry ~= nil and SignalResult.currentEntry.anchorId == AnchorId then
				refreshSurfaceForCurrentEntry()
			end
		end,
		startEligibleTour = function(ScreenScopeId)
			-- upvalues: Flag (ref), RootTourMap (ref), ScopeActions (ref), Signal (copy), EnumsModule (upval), Signal2 (copy), createIdleState (upval), LoadWhatsNewRegistryModule (upval), EntryStorageModule (upval), startTour (copy), assertInitialized (copy), tryStartTour (copy)
			assertInitialized()
			
			if Signal(false).surface == EnumsModule.WhatsNewSurface.Idle then
				Signal2((createIdleState(ScreenScopeId)))
			end
			for _, Value in EnumsModule.TourTypeList do
				local TryStartTourResult: boolean = tryStartTour(ScreenScopeId, Value)
				if TryStartTourResult then break end
			end
		end,
		startTour = startTour,
		stopTour = function()
			-- upvalues: Signal (copy), EnumsModule (upval), WhatsNewTelemetryModule (upval), Signal2 (copy), createIdleState (upval), resetToIdle (copy)
			local SignalResult = Signal(false)
			
			if SignalResult.surface ~= EnumsModule.WhatsNewSurface.Idle then
				WhatsNewTelemetryModule.logTourLifecycle(WhatsNewTelemetryModule.LifecycleType.TOUR_STOPPED, SignalResult, WhatsNewTelemetryModule.StopReason.ABORT)
			end
			resetToIdle()
		end,
		next = function()
			-- upvalues: Signal (copy), EnumsModule (upval), EntryStorageModule (upval), v1 (upval), WhatsNewTelemetryModule (upval), completeTour (copy), showTipAt (copy), markEntrySeen (upval)
			local SignalResult = Signal(false)
			
			if SignalResult.surface == EnumsModule.WhatsNewSurface.Idle then return end
			assert(SignalResult.currentEntry ~= nil and (SignalResult.currentScopeTour ~= nil and SignalResult.globalStepIndex ~= nil), "next() called with inconsistent active tour state")
			local CurrentEntry = SignalResult.currentEntry
			markEntrySeen(CurrentEntry.id)
			WhatsNewTelemetryModule.logTourtipInteraction(WhatsNewTelemetryModule.InteractionType.CLICK, CurrentEntry.id, WhatsNewTelemetryModule.Button.NEXT, SignalResult)
			local CurrentScopeTour = SignalResult.currentScopeTour
			local NewGlobalStepIndex = SignalResult.globalStepIndex + 1
			
			if SignalResult.globalTotalSteps <= NewGlobalStepIndex then
				completeTour()
				
				return
			end
			local CurrentTipIndex: number? = nil
			
			for i = SignalResult.currentTipIndex + 1, #CurrentScopeTour.tourTips do
				if not CurrentScopeTour.tourTips[i].toShow then
					continue
				end
				CurrentTipIndex = i
				break
			end
			if CurrentTipIndex == nil then
				completeTour()
			else
				showTipAt(CurrentScopeTour, CurrentTipIndex, CurrentScopeTour.tourTips[CurrentTipIndex], { globalStepIndex = NewGlobalStepIndex })
			end
		end,
		back = function()
			-- upvalues: Signal (copy), EnumsModule (upval), WhatsNewTelemetryModule (upval), showTipAt (copy)
			local SignalResult = Signal(false)
			
			if SignalResult.surface == EnumsModule.WhatsNewSurface.Idle then return end
			assert(SignalResult.currentEntry ~= nil and (SignalResult.currentScopeTour ~= nil and SignalResult.globalStepIndex ~= nil), "back() called with inconsistent active tour state")
			
			if SignalResult.globalStepIndex == 0 then return end
			WhatsNewTelemetryModule.logTourtipInteraction(WhatsNewTelemetryModule.InteractionType.CLICK, SignalResult.currentEntry.id, WhatsNewTelemetryModule.Button.BACK, SignalResult)
			local CurrentScopeTour = SignalResult.currentScopeTour
			local GlobalStepIndexDelta = SignalResult.globalStepIndex - 1
			local CurrentTipIndex: number? = nil
			
			for i = SignalResult.currentTipIndex - 1, 1, -1 do
				if not CurrentScopeTour.tourTips[i].toShow then
					continue
				end
				CurrentTipIndex = i
				break
			end
			if CurrentTipIndex == nil then
				assert(false, "back() cannot resolve previous tip at globalStepIndex > 0 within current scope")
			else
				showTipAt(CurrentScopeTour, CurrentTipIndex, CurrentScopeTour.tourTips[CurrentTipIndex], { globalStepIndex = GlobalStepIndexDelta })
			end
		end,
		notifyScopeOpened = notifyScopeOpened,
		notifyScopeClosed = notifyScopeClosed,
		completeTour = completeTour
	}
end