-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 65.5ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local Console = require(Parent.Shared).console
local Set = require(Parent.LuauPolyfill).Set
local Dev = ReactGlobalsModule.__DEV__
local Yolo = ReactGlobalsModule.__YOLO__
local Module = {}
local _ = require(Parent.Shared)
local _ = require(script.Parent.ReactInternalTypes)
local ReactFiberLaneModule = require(script.Parent.ReactFiberLane)
local SchedulerModule = require(Parent.Scheduler)
local _ = require(script.Parent["ReactFiberSuspenseComponent.new"])
local ReactFiberStackNewModule = require(script.Parent["ReactFiberStack.new"])
local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
local EnableDebugTracing = ReactFeatureFlags.enableDebugTracing
local EnableSchedulingProfiler = ReactFeatureFlags.enableSchedulingProfiler
local SkipUnmountedBoundaries = ReactFeatureFlags.skipUnmountedBoundaries
local EnableDoubleInvokingEffects = ReactFeatureFlags.enableDoubleInvokingEffects
local DeletedTreeCleanUpLevel = ReactFeatureFlags.deletedTreeCleanUpLevel
local EnableNewTreeCleanupPath = ReactFeatureFlags.enableNewTreeCleanupPath
local SharedModule = require(Parent.Shared)
local DescribeError = require(Parent.Shared).describeError
local ReactSharedInternals = SharedModule.ReactSharedInternals
local InvariantFunction = SharedModule.invariant
local SchedulerWithReactIntegrationNewModule = require(script.Parent["SchedulerWithReactIntegration.new"])
local ScheduleCallbackFunction = SchedulerWithReactIntegrationNewModule.scheduleCallback
local CancelCallbackFunction = SchedulerWithReactIntegrationNewModule.cancelCallback
local GetCurrentPriorityLevelFunction = SchedulerWithReactIntegrationNewModule.getCurrentPriorityLevel
local RunWithPriorityFunction = SchedulerWithReactIntegrationNewModule.runWithPriority
local ShouldYield = SchedulerWithReactIntegrationNewModule.shouldYield
local RequestPaintFunction = SchedulerWithReactIntegrationNewModule.requestPaint
local NowFunction = SchedulerWithReactIntegrationNewModule.now
local NoPriority = SchedulerWithReactIntegrationNewModule.NoPriority
local ImmediatePriority = SchedulerWithReactIntegrationNewModule.ImmediatePriority
local UserBlockingPriority = SchedulerWithReactIntegrationNewModule.UserBlockingPriority
local NormalPriority = SchedulerWithReactIntegrationNewModule.NormalPriority
local FlushSyncCallbackQueueFunction = SchedulerWithReactIntegrationNewModule.flushSyncCallbackQueue
local ScheduleSyncCallbackFunction = SchedulerWithReactIntegrationNewModule.scheduleSyncCallback
local DebugTracingModule = require(script.Parent.DebugTracing)
local SchedulingProfilerModule = require(script.Parent.SchedulingProfiler)
local Tracing = require(Parent.Scheduler).tracing
local InteractionsRef = Tracing.__interactionsRef
local SubscriberRef = Tracing.__subscriberRef
local ReactFiberHostConfigModule = require(script.Parent.ReactFiberHostConfig)
local ReactFiberNewModule = require(script.Parent["ReactFiber.new"])
local ReactTypeOfModeModule = require(script.Parent.ReactTypeOfMode)
local ReactWorkTagsModule = require(script.Parent.ReactWorkTags)
local LegacyRoot = require(script.Parent.ReactRootTags).LegacyRoot
local ReactFiberFlagsModule = require(script.Parent.ReactFiberFlags)
local SyncLane = ReactFiberLaneModule.SyncLane
local SyncBatchedLane = ReactFiberLaneModule.SyncBatchedLane
local NoTimestamp = ReactFiberLaneModule.NoTimestamp
local FindUpdateLaneFunction = ReactFiberLaneModule.findUpdateLane
local FindTransitionLaneFunction = ReactFiberLaneModule.findTransitionLane
local FindRetryLaneFunction = ReactFiberLaneModule.findRetryLane
local IncludesSomeLaneFunction = ReactFiberLaneModule.includesSomeLane
local IsSubsetOfLanesFunction = ReactFiberLaneModule.isSubsetOfLanes
local MergeLanesFunction = ReactFiberLaneModule.mergeLanes
local RemoveLanesFunction = ReactFiberLaneModule.removeLanes
local PickArbitraryLaneFunction = ReactFiberLaneModule.pickArbitraryLane
local HasDiscreteLanesFunction = ReactFiberLaneModule.hasDiscreteLanes
local IncludesNonIdleWorkFunction = ReactFiberLaneModule.includesNonIdleWork
local IncludesOnlyRetriesFunction = ReactFiberLaneModule.includesOnlyRetries
local IncludesOnlyTransitionsFunction = ReactFiberLaneModule.includesOnlyTransitions
local GetNextLanesFunction = ReactFiberLaneModule.getNextLanes
local ReturnNextLanesPriorityFunction = ReactFiberLaneModule.returnNextLanesPriority
local SetCurrentUpdateLanePriorityFunction = ReactFiberLaneModule.setCurrentUpdateLanePriority
local GetCurrentUpdateLanePriorityFunction = ReactFiberLaneModule.getCurrentUpdateLanePriority
local MarkStarvedLanesAsExpiredFunction = ReactFiberLaneModule.markStarvedLanesAsExpired
local GetLanesToRetrySynchronouslyOnErrorFunction = ReactFiberLaneModule.getLanesToRetrySynchronouslyOnError
local MarkRootUpdatedFunction = ReactFiberLaneModule.markRootUpdated
local MarkRootPingedFunction = ReactFiberLaneModule.markRootPinged
local MarkRootExpiredFunction = ReactFiberLaneModule.markRootExpired
local MarkDiscreteUpdatesExpiredFunction = ReactFiberLaneModule.markDiscreteUpdatesExpired
local MarkRootFinishedFunction = ReactFiberLaneModule.markRootFinished
local SchedulerPriorityToLanePriorityFunction = ReactFiberLaneModule.schedulerPriorityToLanePriority
local LanePriorityToSchedulerPriorityFunction = ReactFiberLaneModule.lanePriorityToSchedulerPriority
local ReactFiberTransitionModule = require(script.Parent.ReactFiberTransition)
local ReactFiberUnwindWorkNewModule = require(script.Parent["ReactFiberUnwindWork.new"])
local UnwindWorkFunction = ReactFiberUnwindWorkNewModule.unwindWork
local UnwindInterruptedWorkFunction = ReactFiberUnwindWorkNewModule.unwindInterruptedWork
local ReactFiberThrowNewModule = require(script.Parent["ReactFiberThrow.new"])
local ThrowExceptionFunction = ReactFiberThrowNewModule.throwException
local CreateRootErrorUpdateFunction = ReactFiberThrowNewModule.createRootErrorUpdate
local CreateClassErrorUpdateFunction = ReactFiberThrowNewModule.createClassErrorUpdate
local ReactFiberCommitWorkNewModule = require(script.Parent["ReactFiberCommitWork.new"])
local CommitBeforeMutationLifeCyclesFunction = ReactFiberCommitWorkNewModule.commitBeforeMutationLifeCycles
local CommitPlacementFunction = ReactFiberCommitWorkNewModule.commitPlacement
local CommitWorkFunction = ReactFiberCommitWorkNewModule.commitWork
local CommitDeletion = ReactFiberCommitWorkNewModule.commitDeletion
local CommitPassiveUnmountFunction = ReactFiberCommitWorkNewModule.commitPassiveUnmount
local CommitPassiveUnmountInsideDeletedTreeFunction = ReactFiberCommitWorkNewModule.commitPassiveUnmountInsideDeletedTree
local CommitPassiveMountFunction = ReactFiberCommitWorkNewModule.commitPassiveMount
local CommitDetachRefFunction = ReactFiberCommitWorkNewModule.commitDetachRef
local InvokeLayoutEffectMountInDEV = ReactFiberCommitWorkNewModule.invokeLayoutEffectMountInDEV
local InvokePassiveEffectMountInDEV = ReactFiberCommitWorkNewModule.invokePassiveEffectMountInDEV
local InvokeLayoutEffectUnmountInDEV = ReactFiberCommitWorkNewModule.invokeLayoutEffectUnmountInDEV
local InvokePassiveEffectUnmountInDEV = ReactFiberCommitWorkNewModule.invokePassiveEffectUnmountInDEV
local RecursivelyCommitLayoutEffectsFunction = ReactFiberCommitWorkNewModule.recursivelyCommitLayoutEffects
local PromiseModule = require(Parent.Promise)
local EnqueueUpdateFunction = require(script.Parent["ReactUpdateQueue.new"]).enqueueUpdate
local ResetContextDependenciesFunction = require(script.Parent["ReactFiberNewContext.new"]).resetContextDependencies
local RobloxReactProfilingModule = require(script.Parent.RobloxReactProfiling)
local Callback = nil
local Config = {
	resetHooksAfterThrowRef = nil,
	ContextOnlyDispatcherRef = nil,
	getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = nil,
	originalBeginWorkRef = nil,
	completeWorkRef = nil
}

local function BeginWork(p1, p2, p3)
	-- upvalues: Config (copy)
	if not Config.originalBeginWorkRef then
		Config.originalBeginWorkRef = require(script.Parent["ReactFiberBeginWork.new"]).beginWork
	end
	return Config.originalBeginWorkRef(p1, p2, p3)
end

local function _(p1, p2, p3)
	-- upvalues: Config (copy)
	if not Config.completeWorkRef then
		Config.completeWorkRef = require(script.Parent["ReactFiberCompleteWork.new"]).completeWork
	end
	return Config.completeWorkRef(p1, p2, p3)
end

local ReactFiberHooksNewModule = nil

local function initReactFiberHooks()
	-- upvalues: ReactFiberHooksNewModule (ref), Config (copy)
	ReactFiberHooksNewModule = require(script.Parent["ReactFiberHooks.new"])
	Config.resetHooksAfterThrowRef = ReactFiberHooksNewModule.resetHooksAfterThrow
	Config.ContextOnlyDispatcherRef = ReactFiberHooksNewModule.ContextOnlyDispatcher
	Config.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = ReactFiberHooksNewModule.getIsUpdatingOpaqueValueInRenderPhaseInDEV
end

local _ = function()
	-- upvalues: Config (copy), ReactFiberHooksNewModule (ref)
	if not Config.resetHooksAfterThrowRef then
		ReactFiberHooksNewModule = require(script.Parent["ReactFiberHooks.new"])
		Config.resetHooksAfterThrowRef = ReactFiberHooksNewModule.resetHooksAfterThrow
		Config.ContextOnlyDispatcherRef = ReactFiberHooksNewModule.ContextOnlyDispatcher
		Config.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = ReactFiberHooksNewModule.getIsUpdatingOpaqueValueInRenderPhaseInDEV
	end
	return Config.resetHooksAfterThrowRef()
end

local function getContextOnlyDispatcherRef() --[[ Line: 289 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Config (copy), ReactFiberHooksNewModule (ref)
	if not Config.ContextOnlyDispatcherRef then
		ReactFiberHooksNewModule = require(script.Parent["ReactFiberHooks.new"])
		Config.resetHooksAfterThrowRef = ReactFiberHooksNewModule.resetHooksAfterThrow
		Config.ContextOnlyDispatcherRef = ReactFiberHooksNewModule.ContextOnlyDispatcher
		Config.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = ReactFiberHooksNewModule.getIsUpdatingOpaqueValueInRenderPhaseInDEV
	end
	return Config.ContextOnlyDispatcherRef
end

local _ = function()
	-- upvalues: Config (copy), ReactFiberHooksNewModule (ref)
	if not Config.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef then
		ReactFiberHooksNewModule = require(script.Parent["ReactFiberHooks.new"])
		Config.resetHooksAfterThrowRef = ReactFiberHooksNewModule.resetHooksAfterThrow
		Config.ContextOnlyDispatcherRef = ReactFiberHooksNewModule.ContextOnlyDispatcher
		Config.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = ReactFiberHooksNewModule.getIsUpdatingOpaqueValueInRenderPhaseInDEV
	end
	return Config.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef()
end

local CreateCapturedValueFunction = require(script.Parent.ReactCapturedValue).createCapturedValue
local PushFunction = ReactFiberStackNewModule.push
local PopFunction = ReactFiberStackNewModule.pop
local CreateCursorFunction = ReactFiberStackNewModule.createCursor
local ReactProfilerTimerNewModule = require(script.Parent["ReactProfilerTimer.new"])
local GetComponentNameFunction = require(Parent.Shared).getComponentName
local ReactStrictModeWarningsNewModule = require(script.Parent["ReactStrictModeWarnings.new"])
local ReactCurrentFiberModule = require(script.Parent.ReactCurrentFiber)
local Current = ReactCurrentFiberModule.current
local ResetCurrentFiberFunction = ReactCurrentFiberModule.resetCurrentFiber
local SetCurrentFiberFunction = ReactCurrentFiberModule.setCurrentFiber
local ReactErrorUtils = require(Parent.Shared).ReactErrorUtils
local InvokeGuardedCallbackFunction = ReactErrorUtils.invokeGuardedCallback
local HasCaughtErrorFunction = ReactErrorUtils.hasCaughtError
local ClearCaughtErrorFunction = ReactErrorUtils.clearCaughtError
local OnCommitRootFunction = require(script.Parent["ReactFiberDevToolsHook.new"]).onCommitRoot
local OnCommitRootFunction1 = require(script.Parent.ReactTestSelectors).onCommitRoot
local EnqueueTask = require(Parent.Shared).enqueueTask
local DoesFiberContainFunction = require(script.Parent.ReactFiberTreeReflection).doesFiberContain
local ReactCurrentDispatcher = ReactSharedInternals.ReactCurrentDispatcher
local ReactCurrentOwner = ReactSharedInternals.ReactCurrentOwner
local IsSomeRendererActing = ReactSharedInternals.IsSomeRendererActing
local Callback1 = nil
local _ = nil
local Data = {
	MutationWorkFlags = bit32.bor(ReactFiberFlagsModule.Placement, ReactFiberFlagsModule.Update, ReactFiberFlagsModule.Ref, ReactFiberFlagsModule.HostUpdate)
}
Module.NoContext = 0
Module.RetryAfterError = 64
local Bits = 0
local v1 = nil
local WorkInProgress = nil
local NoLanes = ReactFiberLaneModule.NoLanes
Module.subtreeRenderLanes = ReactFiberLaneModule.NoLanes
local Cursor = CreateCursorFunction(ReactFiberLaneModule.NoLanes)
local A = 0
local v2 = nil
local NoLanes1 = ReactFiberLaneModule.NoLanes
local ReactFiberWorkInProgressModule = require(script.Parent.ReactFiberWorkInProgress)
local WorkInProgressRootSkippedLanesFunction = ReactFiberWorkInProgressModule.workInProgressRootSkippedLanes
local NoLanes2 = ReactFiberLaneModule.NoLanes
local NoLanes3 = ReactFiberLaneModule.NoLanes
local v3 = nil
local v4 = 0
local B = math.huge
local v5 = nil

local function resetRenderTimer()
	-- upvalues: B (ref), NowFunction (copy)
	B = NowFunction() + 500
end

function Module.getRenderTargetTime()
	-- upvalues: B (ref)
	return B
end

local Flag = false
local v6 = nil
local NewResult = nil
local Flag1 = false
local v7 = nil
local NoPriority1 = NoPriority
local NoLanes4 = ReactFiberLaneModule.NoLanes
local NewResult1 = nil
local Count = 0
local v8 = nil
local Count1 = 0
local List = nil
local NoTimestamp1 = NoTimestamp
local NoLanes5 = ReactFiberLaneModule.NoLanes
local NoLanes6 = ReactFiberLaneModule.NoLanes
local PrepareForCommitResult = nil
local Flag2 = false

function Module.getWorkInProgressRoot()
	-- upvalues: v1 (ref)
	return v1
end

function Module.requestEventTime()
	-- upvalues: Bits (ref), NowFunction (copy), NoTimestamp1 (ref), NoTimestamp (copy)
	if bit32.band(Bits, 48) ~= 0 then
		return NowFunction()
	elseif NoTimestamp1 == NoTimestamp then
		NoTimestamp1 = NowFunction()
		
		return NoTimestamp1
	else
		return NoTimestamp1
	end
end

function Module.requestUpdateLane(p1)
	-- upvalues: ReactTypeOfModeModule (copy), SyncLane (copy), GetCurrentPriorityLevelFunction (copy), ImmediatePriority (copy), SyncBatchedLane (copy), ReactFeatureFlags (copy), Bits (ref), NoLanes (ref), ReactFiberLaneModule (copy), PickArbitraryLaneFunction (copy), NoLanes5 (ref), NoLanes1 (ref), ReactFiberTransitionModule (copy), NoLanes6 (ref), v3 (ref), FindTransitionLaneFunction (copy), UserBlockingPriority (copy), FindUpdateLaneFunction (copy), SchedulerPriorityToLanePriorityFunction (copy), GetCurrentUpdateLanePriorityFunction (copy), Dev (copy), Console (copy)
	local Mode: number = p1.mode
	
	if bit32.band(Mode, ReactTypeOfModeModule.BlockingMode) == ReactTypeOfModeModule.NoMode then
		return SyncLane
	end
	if bit32.band(Mode, ReactTypeOfModeModule.ConcurrentMode) == ReactTypeOfModeModule.NoMode then
		return if GetCurrentPriorityLevelFunction() == ImmediatePriority then SyncLane else SyncBatchedLane
	end
	if not ReactFeatureFlags.deferRenderPhaseUpdateToNextBatch and bit32.band(Bits, 16) ~= 0 and NoLanes ~= ReactFiberLaneModule.NoLanes then
		return PickArbitraryLaneFunction(NoLanes)
	end
	if NoLanes5 == ReactFiberLaneModule.NoLanes then
		NoLanes5 = NoLanes1
	end
	if ReactFiberTransitionModule.requestCurrentTransition() ~= ReactFiberTransitionModule.NoTransition then
		if NoLanes6 ~= ReactFiberLaneModule.NoLanes then
			NoLanes6 = if v3 == nil then ReactFiberLaneModule.NoLanes else v3.pendingLanes
		end
		return FindTransitionLaneFunction(NoLanes5, NoLanes6)
	else
		local CurrentPriorityLevel = GetCurrentPriorityLevelFunction()
		
		if bit32.band(Bits, 4) ~= 0 and CurrentPriorityLevel == UserBlockingPriority then
			return (FindUpdateLaneFunction(ReactFiberLaneModule.InputDiscreteLanePriority, NoLanes5))
		end
		local SchedulerPriorityToLanePriorityResult = SchedulerPriorityToLanePriorityFunction(CurrentPriorityLevel)
		
		if ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
			local CurrentUpdateLanePriority = GetCurrentUpdateLanePriorityFunction()
			
			if SchedulerPriorityToLanePriorityResult ~= CurrentUpdateLanePriority and CurrentUpdateLanePriority ~= ReactFiberLaneModule.NoLanePriority and Dev then
				Console.error("Expected current scheduler lane priority %s to match current update lane priority %s", tostring(SchedulerPriorityToLanePriorityResult), (tostring(CurrentUpdateLanePriority)))
			end
		end
		return (FindUpdateLaneFunction(SchedulerPriorityToLanePriorityResult, NoLanes5))
	end
end

function requestRetryLane(p1)
	-- upvalues: ReactTypeOfModeModule (copy), SyncLane (copy), GetCurrentPriorityLevelFunction (copy), ImmediatePriority (copy), SyncBatchedLane (copy), NoLanes5 (ref), ReactFiberLaneModule (copy), NoLanes1 (ref), FindRetryLaneFunction (copy)
	local Mode: number = p1.mode
	
	if bit32.band(Mode, ReactTypeOfModeModule.BlockingMode) == ReactTypeOfModeModule.NoMode then
		return SyncLane
	end
	if bit32.band(Mode, ReactTypeOfModeModule.ConcurrentMode) == ReactTypeOfModeModule.NoMode then
		return if GetCurrentPriorityLevelFunction() == ImmediatePriority then SyncLane else SyncBatchedLane
	end
	if NoLanes5 == ReactFiberLaneModule.NoLanes then
		NoLanes5 = NoLanes1
	end
	return FindRetryLaneFunction(NoLanes5)
end

function Module.scheduleUpdateOnFiber(p1, SyncLane1, p2)
	-- upvalues: Data (copy), MarkRootUpdatedFunction (copy), v1 (ref), ReactFeatureFlags (copy), Bits (ref), NoLanes2 (ref), MergeLanesFunction (copy), A (ref), NoLanes (ref), GetCurrentPriorityLevelFunction (copy), SyncLane (copy), Callback (ref), B (ref), NowFunction (copy), FlushSyncCallbackQueueFunction (copy), UserBlockingPriority (copy), ImmediatePriority (copy), NewResult1 (ref), Set (copy), v3 (ref)
	Data.checkForNestedUpdates()
	local MarkUpdateLaneFromFiberToRootResult = Data.markUpdateLaneFromFiberToRoot(p1, SyncLane1)
	
	if MarkUpdateLaneFromFiberToRootResult == nil then
		return nil
	end
	MarkRootUpdatedFunction(MarkUpdateLaneFromFiberToRootResult, SyncLane1, p2)
	
	if MarkUpdateLaneFromFiberToRootResult == v1 then
		Data.warnAboutRenderPhaseUpdatesInDEV(p1)
		
		if ReactFeatureFlags.deferRenderPhaseUpdateToNextBatch or bit32.band(Bits, 16) == 0 then
			NoLanes2 = MergeLanesFunction(NoLanes2, SyncLane1)
		end
		if A == 4 then
			Data.markRootSuspended(MarkUpdateLaneFromFiberToRootResult, NoLanes)
		end
	end
	local CurrentPriorityLevel = GetCurrentPriorityLevelFunction()
	
	if SyncLane1 == SyncLane then
		if bit32.band(Bits, 8) == 0 or bit32.band(Bits, 48) ~= 0 then
			Callback(MarkUpdateLaneFromFiberToRootResult, p2)
			Data.schedulePendingInteractions(MarkUpdateLaneFromFiberToRootResult, SyncLane1)
			
			if Bits == 0 then
				B = NowFunction() + 500
				FlushSyncCallbackQueueFunction()
			end
		else
			Data.schedulePendingInteractions(MarkUpdateLaneFromFiberToRootResult, SyncLane1)
			Data.performSyncWorkOnRoot(MarkUpdateLaneFromFiberToRootResult)
		end
	else
		if bit32.band(Bits, 4) ~= 0 and (CurrentPriorityLevel == UserBlockingPriority or CurrentPriorityLevel == ImmediatePriority) then
			if NewResult1 == nil then
				NewResult1 = Set.new({ MarkUpdateLaneFromFiberToRootResult })
			else
				NewResult1:add(MarkUpdateLaneFromFiberToRootResult)
			end
		end
		Callback(MarkUpdateLaneFromFiberToRootResult, p2)
		Data.schedulePendingInteractions(MarkUpdateLaneFromFiberToRootResult, SyncLane1)
	end
	v3 = MarkUpdateLaneFromFiberToRootResult
	
	return MarkUpdateLaneFromFiberToRootResult
end

function Data.markUpdateLaneFromFiberToRoot(Return, SyncLane)
	-- upvalues: MergeLanesFunction (copy), Dev (copy), ReactFiberFlagsModule (copy), Data (copy), ReactWorkTagsModule (copy)
	Return.lanes = MergeLanesFunction(Return.lanes, SyncLane)
	local Alternate = Return.alternate
	
	if Alternate ~= nil then
		Alternate.lanes = MergeLanesFunction(Alternate.lanes, SyncLane)
	end
	if Dev and Alternate == nil and bit32.band(Return.flags, (bit32.bor(ReactFiberFlagsModule.Placement, ReactFiberFlagsModule.Hydrating))) ~= ReactFiberFlagsModule.NoFlags then
		Data.warnAboutUpdateOnNotYetMountedFiberInDEV(Return)
	end
	local Return1 = Return
	local Return2 = Return.return_
	while Return2 ~= nil do
		Return2.childLanes = MergeLanesFunction(Return2.childLanes, SyncLane)
		local Alternate1 = Return2.alternate
		
		if Alternate1 == nil then
			if Dev and bit32.band(Return2.flags, (bit32.bor(ReactFiberFlagsModule.Placement, ReactFiberFlagsModule.Hydrating))) ~= ReactFiberFlagsModule.NoFlags then
				Data.warnAboutUpdateOnNotYetMountedFiberInDEV(Return)
			end
		else
			Alternate1.childLanes = MergeLanesFunction(Alternate1.childLanes, SyncLane)
		end
		Return1 = Return2
		Return2 = Return2.return_
	end
	return if Return1.tag == ReactWorkTagsModule.HostRoot then Return1.stateNode else nil
end

Callback = function(MarkUpdateLaneFromFiberToRootResult, RequestEventTimeResult)
	-- upvalues: MarkStarvedLanesAsExpiredFunction (copy), v1 (ref), NoLanes (ref), ReactFiberLaneModule (copy), GetNextLanesFunction (copy), ReturnNextLanesPriorityFunction (copy), CancelCallbackFunction (copy), ScheduleSyncCallbackFunction (copy), RobloxReactProfilingModule (copy), Data (copy), ScheduleCallbackFunction (copy), ImmediatePriority (copy), LanePriorityToSchedulerPriorityFunction (copy)
	local CallbackNode = MarkUpdateLaneFromFiberToRootResult.callbackNode
	MarkStarvedLanesAsExpiredFunction(MarkUpdateLaneFromFiberToRootResult, RequestEventTimeResult)
	local NextLanes = GetNextLanesFunction(MarkUpdateLaneFromFiberToRootResult, if MarkUpdateLaneFromFiberToRootResult == v1 then NoLanes else ReactFiberLaneModule.NoLanes)
	local NextLanesPriority = ReturnNextLanesPriorityFunction()
	
	if NextLanes ~= ReactFiberLaneModule.NoLanes then
		if CallbackNode ~= nil then
			if MarkUpdateLaneFromFiberToRootResult.callbackPriority == NextLanesPriority then return end
			CancelCallbackFunction(CallbackNode)
		end
		local ScheduleSyncCallbackResult = if NextLanesPriority == ReactFiberLaneModule.SyncLanePriority then ScheduleSyncCallbackFunction(function()
			-- upvalues: RobloxReactProfilingModule (upval), MarkUpdateLaneFromFiberToRootResult (copy), Data (upval)
			local ProfileRootBeforeUnitOfWorkResult = RobloxReactProfilingModule.profileRootBeforeUnitOfWork(MarkUpdateLaneFromFiberToRootResult)
			local PerformSyncWorkOnRootResult = Data.performSyncWorkOnRoot(MarkUpdateLaneFromFiberToRootResult)
			RobloxReactProfilingModule.profileRootAfterYielding(ProfileRootBeforeUnitOfWorkResult)
			
			return PerformSyncWorkOnRootResult
		end) elseif NextLanesPriority == ReactFiberLaneModule.SyncBatchedLanePriority then ScheduleCallbackFunction(ImmediatePriority, function()
			-- upvalues: RobloxReactProfilingModule (upval), MarkUpdateLaneFromFiberToRootResult (copy), Data (upval)
			local ProfileRootBeforeUnitOfWorkResult = RobloxReactProfilingModule.profileRootBeforeUnitOfWork(MarkUpdateLaneFromFiberToRootResult)
			local PerformSyncWorkOnRootResult = Data.performSyncWorkOnRoot(MarkUpdateLaneFromFiberToRootResult)
			RobloxReactProfilingModule.profileRootAfterYielding(ProfileRootBeforeUnitOfWorkResult)
			
			return PerformSyncWorkOnRootResult
		end) else ScheduleCallbackFunction(LanePriorityToSchedulerPriorityFunction(NextLanesPriority), function()
			-- upvalues: RobloxReactProfilingModule (upval), MarkUpdateLaneFromFiberToRootResult (copy), Data (upval)
			local ProfileRootBeforeUnitOfWorkResult = RobloxReactProfilingModule.profileRootBeforeUnitOfWork(MarkUpdateLaneFromFiberToRootResult)
			local PerformConcurrentWorkOnRootResult = Data.performConcurrentWorkOnRoot(MarkUpdateLaneFromFiberToRootResult)
			RobloxReactProfilingModule.profileRootAfterYielding(ProfileRootBeforeUnitOfWorkResult)
			
			return PerformConcurrentWorkOnRootResult
		end)
		MarkUpdateLaneFromFiberToRootResult.callbackPriority = NextLanesPriority
		MarkUpdateLaneFromFiberToRootResult.callbackNode = ScheduleSyncCallbackResult
	elseif CallbackNode ~= nil then
		CancelCallbackFunction(CallbackNode)
		MarkUpdateLaneFromFiberToRootResult.callbackNode = nil
		MarkUpdateLaneFromFiberToRootResult.callbackPriority = ReactFiberLaneModule.NoLanePriority
	end
end

function Data.performConcurrentWorkOnRoot(p1)
	-- upvalues: NoTimestamp1 (ref), NoTimestamp (copy), NoLanes5 (ref), ReactFiberLaneModule (copy), NoLanes6 (ref), InvariantFunction (copy), Bits (ref), Module (copy), GetNextLanesFunction (copy), v1 (ref), NoLanes (ref), Data (copy), IncludesSomeLaneFunction (copy), NoLanes1 (ref), NoLanes2 (ref), ReactFiberHostConfigModule (copy), GetLanesToRetrySynchronouslyOnErrorFunction (copy), v2 (ref), Callback (ref), NowFunction (copy), RobloxReactProfilingModule (copy)
	NoTimestamp1 = NoTimestamp
	NoLanes5 = ReactFiberLaneModule.NoLanes
	NoLanes6 = ReactFiberLaneModule.NoLanes
	InvariantFunction(bit32.band(Bits, 48) == 0, "Should not already be working.")
	local CallbackNode = p1.callbackNode
	
	if Module.flushPassiveEffects() and p1.callbackNode ~= CallbackNode then
		return nil
	end
	local NextLanes = GetNextLanesFunction(p1, if p1 == v1 then NoLanes else ReactFiberLaneModule.NoLanes)
	
	if NextLanes == ReactFiberLaneModule.NoLanes then
		return nil
	end
	local RenderRootConcurrentResult = Data.renderRootConcurrent(p1, NextLanes)
	
	if IncludesSomeLaneFunction(NoLanes1, NoLanes2) then
		Data.prepareFreshStack(p1, ReactFiberLaneModule.NoLanes)
	elseif RenderRootConcurrentResult ~= 0 then
		if RenderRootConcurrentResult == 2 then
			Bits = bit32.bor(Bits, 64)
			
			if p1.hydrate then
				p1.hydrate = false
				ReactFiberHostConfigModule.clearContainer(p1.containerInfo)
			end
			NextLanes = GetLanesToRetrySynchronouslyOnErrorFunction(p1)
			
			if NextLanes ~= ReactFiberLaneModule.NoLanes then
				RenderRootConcurrentResult = Data.renderRootSync(p1, NextLanes)
			end
		end
		if RenderRootConcurrentResult == 1 then
			local v9 = v2
			Data.prepareFreshStack(p1, ReactFiberLaneModule.NoLanes)
			Data.markRootSuspended(p1, NextLanes)
			Callback(p1, NowFunction())
			error(v9)
		end
		p1.finishedWork = p1.current.alternate
		p1.finishedLanes = NextLanes
		Data.finishConcurrentRender(p1, RenderRootConcurrentResult, NextLanes)
	end
	Callback(p1, NowFunction())
	
	return if p1.callbackNode == CallbackNode then function()
		-- upvalues: RobloxReactProfilingModule (upval), p1 (copy), Data (upval)
		local ProfileRootBeforeUnitOfWorkResult = RobloxReactProfilingModule.profileRootBeforeUnitOfWork(p1)
		local PerformConcurrentWorkOnRootResult = Data.performConcurrentWorkOnRoot(p1)
		RobloxReactProfilingModule.profileRootAfterYielding(ProfileRootBeforeUnitOfWorkResult)
		
		return PerformConcurrentWorkOnRootResult
	end else nil
end

local Count2 = 0
local Enabled1 = false

function shouldForceFlushFallbacksInDEV(): boolean
	-- upvalues: Dev (copy), Count2 (ref)
	return Dev and Count2 > 0
end

function Data.finishConcurrentRender(p1, RenderRootConcurrentResult, FinishedLanes)
	-- upvalues: InvariantFunction (copy), Data (copy), IncludesOnlyRetriesFunction (copy), v4 (ref), NowFunction (copy), GetNextLanesFunction (copy), ReactFiberLaneModule (copy), IsSubsetOfLanesFunction (copy), Module (copy), MarkRootPingedFunction (copy), ReactFiberHostConfigModule (copy), IncludesOnlyTransitionsFunction (copy)
	if RenderRootConcurrentResult == 0 or RenderRootConcurrentResult == 1 then
		InvariantFunction(false, "Root did not complete. This is a bug in React.")
		
		return
	end
	if RenderRootConcurrentResult == 2 then
		Data.commitRoot(p1)
		
		return
	end
	if RenderRootConcurrentResult == 3 then
		Data.markRootSuspended(p1, FinishedLanes)
		
		if IncludesOnlyRetriesFunction(FinishedLanes) and not shouldForceFlushFallbacksInDEV() then
			local A = v4 + 500 - NowFunction()
			
			if A > 10 then
				if GetNextLanesFunction(p1, ReactFiberLaneModule.NoLanes) ~= ReactFiberLaneModule.NoLanes then return end
				local SuspendedLanes = p1.suspendedLanes
				
				if IsSubsetOfLanesFunction(SuspendedLanes, FinishedLanes) then
					p1.timeoutHandle = ReactFiberHostConfigModule.scheduleTimeout(function()
						-- upvalues: Data (upval), p1 (copy)
						return Data.commitRoot(p1)
					end, A)
					
					return
				else
					MarkRootPingedFunction(p1, SuspendedLanes, (Module.requestEventTime()))
					
					return
				end
			end
		end
		Data.commitRoot(p1)
	elseif RenderRootConcurrentResult == 4 then
		Data.markRootSuspended(p1, FinishedLanes)
		
		if IncludesOnlyTransitionsFunction(FinishedLanes) then return end
		if not shouldForceFlushFallbacksInDEV() then
			local MostRecentEventTime = ReactFiberLaneModule.getMostRecentEventTime(p1, FinishedLanes)
			local NowResultDelta = NowFunction() - MostRecentEventTime
			local JndResultDelta = jnd(NowResultDelta) - NowResultDelta
			
			if JndResultDelta > 10 then
				p1.timeoutHandle = ReactFiberHostConfigModule.scheduleTimeout(function()
					-- upvalues: Data (upval), p1 (copy)
					return Data.commitRoot(p1)
				end, JndResultDelta)
				
				return
			end
		end
		Data.commitRoot(p1)
	elseif RenderRootConcurrentResult == 5 then
		Data.commitRoot(p1)
	else
		InvariantFunction(false, "Unknown root exit status.")
	end
end

function Data.markRootSuspended(MarkUpdateLaneFromFiberToRootResult, FinishedLanes)
	-- upvalues: RemoveLanesFunction (copy), NoLanes3 (ref), NoLanes2 (ref), ReactFiberLaneModule (copy)
	ReactFiberLaneModule.markRootSuspended(MarkUpdateLaneFromFiberToRootResult, (RemoveLanesFunction(RemoveLanesFunction(FinishedLanes, NoLanes3), NoLanes2)))
end

function Data.performSyncWorkOnRoot(MarkUpdateLaneFromFiberToRootResult)
	-- upvalues: InvariantFunction (copy), Bits (ref), Module (copy), v1 (ref), IncludesSomeLaneFunction (copy), NoLanes (ref), Data (copy), NoLanes1 (ref), NoLanes2 (ref), GetNextLanesFunction (copy), ReactFiberLaneModule (copy), LegacyRoot (copy), ReactFiberHostConfigModule (copy), GetLanesToRetrySynchronouslyOnErrorFunction (copy), v2 (ref), Callback (ref), NowFunction (copy)
	InvariantFunction(bit32.band(Bits, 48) == 0, "Should not already be working.")
	Module.flushPassiveEffects()
	local NextLanes = nil
	local RenderRootSyncResult = nil
	
	if MarkUpdateLaneFromFiberToRootResult == v1 and IncludesSomeLaneFunction(MarkUpdateLaneFromFiberToRootResult.expiredLanes, NoLanes) then
		NextLanes = NoLanes
		RenderRootSyncResult = Data.renderRootSync(MarkUpdateLaneFromFiberToRootResult, NextLanes)
		
		if IncludesSomeLaneFunction(NoLanes1, NoLanes2) then
			NextLanes = GetNextLanesFunction(MarkUpdateLaneFromFiberToRootResult, NextLanes)
			RenderRootSyncResult = Data.renderRootSync(MarkUpdateLaneFromFiberToRootResult, NextLanes)
		end
	else
		NextLanes = GetNextLanesFunction(MarkUpdateLaneFromFiberToRootResult, ReactFiberLaneModule.NoLanes)
		RenderRootSyncResult = Data.renderRootSync(MarkUpdateLaneFromFiberToRootResult, NextLanes)
	end
	if MarkUpdateLaneFromFiberToRootResult.tag ~= LegacyRoot and RenderRootSyncResult == 2 then
		Bits = bit32.bor(Bits, 64)
		
		if MarkUpdateLaneFromFiberToRootResult.hydrate then
			MarkUpdateLaneFromFiberToRootResult.hydrate = false
			ReactFiberHostConfigModule.clearContainer(MarkUpdateLaneFromFiberToRootResult.containerInfo)
		end
		NextLanes = GetLanesToRetrySynchronouslyOnErrorFunction(MarkUpdateLaneFromFiberToRootResult)
		
		if NextLanes ~= ReactFiberLaneModule.NoLanes then
			RenderRootSyncResult = Data.renderRootSync(MarkUpdateLaneFromFiberToRootResult, NextLanes)
		end
	end
	if RenderRootSyncResult == 1 then
		local v9 = v2
		Data.prepareFreshStack(MarkUpdateLaneFromFiberToRootResult, ReactFiberLaneModule.NoLanes)
		Data.markRootSuspended(MarkUpdateLaneFromFiberToRootResult, NextLanes)
		Callback(MarkUpdateLaneFromFiberToRootResult, NowFunction())
		error(v9)
	end
	MarkUpdateLaneFromFiberToRootResult.finishedWork = MarkUpdateLaneFromFiberToRootResult.current.alternate
	MarkUpdateLaneFromFiberToRootResult.finishedLanes = NextLanes
	Data.commitRoot(MarkUpdateLaneFromFiberToRootResult)
	Callback(MarkUpdateLaneFromFiberToRootResult, NowFunction())
	
	return nil
end

function Module.flushRoot(p1, p2)
	-- upvalues: MarkRootExpiredFunction (copy), Callback (ref), NowFunction (copy), Bits (ref), B (ref), FlushSyncCallbackQueueFunction (copy)
	MarkRootExpiredFunction(p1, p2)
	Callback(p1, NowFunction())
	
	if bit32.band(Bits, 48) == 0 then
		B = NowFunction() + 500
		FlushSyncCallbackQueueFunction()
	end
end

function Module.getExecutionContext()
	-- upvalues: Bits (ref)
	return Bits
end

function Module.flushDiscreteUpdates()
	-- upvalues: Bits (ref), Dev (copy), Console (copy), Data (copy), Module (copy)
	if bit32.band(Bits, 49) == 0 then
		Data.flushPendingDiscreteUpdates()
		Module.flushPassiveEffects()
		
		return
	end
	if Dev and bit32.band(Bits, 16) ~= 0 then
		Console.error("unstable_flushDiscreteUpdates: Cannot flush updates when React is already rendering.")
	end
end

function Module.deferredUpdates(p1)
	-- upvalues: ReactFeatureFlags (copy), GetCurrentUpdateLanePriorityFunction (copy), Yolo (copy), SetCurrentUpdateLanePriorityFunction (copy), ReactFiberLaneModule (copy), RunWithPriorityFunction (copy), DescribeError (copy), NormalPriority (copy)
	if not ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
		return RunWithPriorityFunction(NormalPriority, p1)
	end
	local CurrentUpdateLanePriority = GetCurrentUpdateLanePriorityFunction()
	local Success = nil
	local Result = nil
	
	if Yolo then
		Success = true
		SetCurrentUpdateLanePriorityFunction(ReactFiberLaneModule.DefaultLanePriority)
		Result = RunWithPriorityFunction(NormalPriority, p1)
	else
		SetCurrentUpdateLanePriorityFunction(ReactFiberLaneModule.DefaultLanePriority)
		Success, Result = xpcall(RunWithPriorityFunction, DescribeError, NormalPriority, p1)
	end
	SetCurrentUpdateLanePriorityFunction(CurrentUpdateLanePriority)
	
	if Success then
		return Result
	else
		error(Result)
	end
end

function Data.flushPendingDiscreteUpdates()
	-- upvalues: NewResult1 (ref), MarkDiscreteUpdatesExpiredFunction (copy), Callback (ref), NowFunction (copy), FlushSyncCallbackQueueFunction (copy)
	if NewResult1 ~= nil then
		local NewResult = NewResult1
		NewResult1 = nil
		NewResult:forEach(function(p1)
			-- upvalues: MarkDiscreteUpdatesExpiredFunction (upval), Callback (upval), NowFunction (upval)
			MarkDiscreteUpdatesExpiredFunction(p1)
			Callback(p1, NowFunction())
		end)
	end
	FlushSyncCallbackQueueFunction()
end

function Module.batchedUpdates(Callback, p1)
	-- upvalues: Bits (ref), Yolo (copy), DescribeError (copy), B (ref), NowFunction (copy), FlushSyncCallbackQueueFunction (copy)
	local Bits1: number = Bits
	Bits = bit32.bor(Bits, 1)
	local Success = nil
	local Result = nil
	
	if Yolo then
		Success = true
		Result = Callback(p1)
	else
		Success, Result = xpcall(Callback, DescribeError, p1)
	end
	Bits = Bits1
	
	if Bits == 0 then
		B = NowFunction() + 500
		FlushSyncCallbackQueueFunction()
	end
	if Success then
		return Result
	else
		error(Result)
	end
end

function Module.batchedEventUpdates(Callback, p1)
	-- upvalues: Bits (ref), Yolo (copy), DescribeError (copy), B (ref), NowFunction (copy), FlushSyncCallbackQueueFunction (copy)
	local Bits1: number = Bits
	Bits = bit32.bor(Bits, 2)
	local Success = nil
	local Result = nil
	
	if Yolo then
		Success = true
		Result = Callback(p1)
	else
		Success, Result = xpcall(Callback, DescribeError, p1)
	end
	Bits = Bits1
	
	if Bits == 0 then
		B = NowFunction() + 500
		FlushSyncCallbackQueueFunction()
	end
	if Success then
		return Result
	else
		error(Result)
	end
end

function Module.discreteUpdates(Callback, p1, p2, p3, p4)
	-- upvalues: Bits (ref), ReactFeatureFlags (copy), GetCurrentUpdateLanePriorityFunction (copy), SetCurrentUpdateLanePriorityFunction (copy), ReactFiberLaneModule (copy), RunWithPriorityFunction (copy), DescribeError (copy), UserBlockingPriority (copy), B (ref), NowFunction (copy), FlushSyncCallbackQueueFunction (copy)
	local Bits1: number = Bits
	Bits = bit32.bor(Bits, 4)
	
	if ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
		local CurrentUpdateLanePriority = GetCurrentUpdateLanePriorityFunction()
		SetCurrentUpdateLanePriorityFunction(ReactFiberLaneModule.InputDiscreteLanePriority)
		local Success, Result = xpcall(RunWithPriorityFunction, DescribeError, UserBlockingPriority, function()
			-- upvalues: Callback (copy), p1 (copy), p2 (copy), p3 (copy), p4 (copy)
			return Callback(p1, p2, p3, p4)
		end)
		SetCurrentUpdateLanePriorityFunction(CurrentUpdateLanePriority)
		Bits = Bits1
		
		if Bits == 0 then
			B = NowFunction() + 500
			FlushSyncCallbackQueueFunction()
		end
		if Success then
			return Result
		else
			error(Result)
		end
	else
		local Success1, Result1 = xpcall(RunWithPriorityFunction, DescribeError, UserBlockingPriority, function()
			-- upvalues: Callback (copy), p1 (copy), p2 (copy), p3 (copy), p4 (copy)
			return Callback(p1, p2, p3, p4)
		end)
		Bits = Bits1
		
		if Bits == 0 then
			B = NowFunction() + 500
			FlushSyncCallbackQueueFunction()
		end
		if Success1 then
			return Result1
		else
			error(Result1)
		end
	end
end

function Module.unbatchedUpdates(Callback, p1)
	-- upvalues: Bits (ref), Yolo (copy), DescribeError (copy), B (ref), NowFunction (copy), FlushSyncCallbackQueueFunction (copy)
	local Bits1: number = Bits
	Bits = bit32.band(Bits, 4294967294)
	Bits = bit32.bor(Bits, 8)
	local Success = nil
	local Result = nil
	
	if Yolo then
		Success = true
		Result = Callback(p1)
	else
		Success, Result = xpcall(Callback, DescribeError, p1)
	end
	Bits = Bits1
	
	if Bits == 0 then
		B = NowFunction() + 500
		FlushSyncCallbackQueueFunction()
	end
	if Success then
		return Result
	else
		error(Result)
	end
end

function Module.flushSync(Callback, p1)
	-- upvalues: Bits (ref), Dev (copy), Console (copy), ReactFeatureFlags (copy), GetCurrentUpdateLanePriorityFunction (copy), SetCurrentUpdateLanePriorityFunction (copy), ReactFiberLaneModule (copy), Yolo (copy), RunWithPriorityFunction (copy), DescribeError (copy), ImmediatePriority (copy), FlushSyncCallbackQueueFunction (copy)
	local Value: number = Bits
	
	if bit32.band(Value, 48) == 0 then
		Bits = bit32.bor(Bits, 1)
		
		if ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
			local CurrentUpdateLanePriority = GetCurrentUpdateLanePriorityFunction()
			SetCurrentUpdateLanePriorityFunction(ReactFiberLaneModule.SyncLanePriority)
			local RunWithPriorityResult = nil
			local Flag = nil
			
			if Yolo then
				Flag = true
				SetCurrentUpdateLanePriorityFunction(ReactFiberLaneModule.SyncLanePriority)
				RunWithPriorityResult = if Callback then RunWithPriorityFunction(ImmediatePriority, function()
					-- upvalues: Callback (copy), p1 (copy)
					return Callback(p1)
				end) else nil
			elseif Callback then
				Flag, RunWithPriorityResult = xpcall(RunWithPriorityFunction, DescribeError, ImmediatePriority, function()
					-- upvalues: Callback (copy), p1 (copy)
					return Callback(p1)
				end)
			else
				Flag = true
				RunWithPriorityResult = nil
			end
			SetCurrentUpdateLanePriorityFunction(CurrentUpdateLanePriority)
			Bits = Value
			FlushSyncCallbackQueueFunction()
			
			if not Flag then
				error(RunWithPriorityResult)
			end
			return RunWithPriorityResult
		else
			local RunWithPriorityResult = nil
			local Flag = nil
			if Yolo then
				Flag = true
				RunWithPriorityResult = if Callback then RunWithPriorityFunction(ImmediatePriority, function()
					-- upvalues: Callback (copy), p1 (copy)
					return Callback(p1)
				end) else nil
			elseif Callback then
				Flag, RunWithPriorityResult = xpcall(RunWithPriorityFunction, DescribeError, ImmediatePriority, function()
					-- upvalues: Callback (copy), p1 (copy)
					return Callback(p1)
				end)
			else
				Flag = true
				RunWithPriorityResult = nil
			end
			Bits = Value
			FlushSyncCallbackQueueFunction()
			
			if not Flag then
				error(RunWithPriorityResult)
			end
			return RunWithPriorityResult
		end
	else
		if Dev then
			Console.error("flushSync was called from inside a lifecycle method. React cannot flush when React is already rendering. Consider moving this call to a scheduler task or micro task.")
		end
		return Callback(p1)
	end
end

function Module.flushControlled(p1)
	-- upvalues: Bits (ref), ReactFeatureFlags (copy), GetCurrentUpdateLanePriorityFunction (copy), SetCurrentUpdateLanePriorityFunction (copy), ReactFiberLaneModule (copy), RunWithPriorityFunction (copy), DescribeError (copy), ImmediatePriority (copy), B (ref), NowFunction (copy), FlushSyncCallbackQueueFunction (copy)
	local Bits1: number = Bits
	Bits = bit32.bor(Bits, 1)
	
	if ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
		local CurrentUpdateLanePriority = GetCurrentUpdateLanePriorityFunction()
		SetCurrentUpdateLanePriorityFunction(ReactFiberLaneModule.SyncLanePriority)
		local Success, Result = xpcall(RunWithPriorityFunction, DescribeError, ImmediatePriority, p1)
		SetCurrentUpdateLanePriorityFunction(CurrentUpdateLanePriority)
		Bits = Bits1
		
		if Bits == 0 then
			B = NowFunction() + 500
			FlushSyncCallbackQueueFunction()
		end
		if not Success then
			error(Result)
		end
	else
		local Success1, Result1 = xpcall(RunWithPriorityFunction, DescribeError, ImmediatePriority, p1)
		Bits = Bits1
		
		if Bits == 0 then
			B = NowFunction() + 500
			FlushSyncCallbackQueueFunction()
		end
		if not Success1 then
			error(Result1)
		end
	end
end

function Module.pushRenderLanes(p1, p2)
	-- upvalues: PushFunction (copy), Cursor (copy), Module (copy), MergeLanesFunction (copy), NoLanes1 (ref)
	PushFunction(Cursor, Module.subtreeRenderLanes, p1)
	Module.subtreeRenderLanes = MergeLanesFunction(Module.subtreeRenderLanes, p2)
	NoLanes1 = MergeLanesFunction(NoLanes1, p2)
end

function Module.popRenderLanes(p1)
	-- upvalues: Module (copy), Cursor (copy), PopFunction (copy)
	Module.subtreeRenderLanes = Cursor.current
	PopFunction(Cursor, p1)
end

function Data.prepareFreshStack(p1, NoLanes4)
	-- upvalues: ReactFiberLaneModule (copy), ReactFiberHostConfigModule (copy), WorkInProgress (ref), UnwindInterruptedWorkFunction (copy), v1 (ref), ReactFiberNewModule (copy), NoLanes (ref), Module (copy), NoLanes1 (ref), A (ref), v2 (ref), WorkInProgressRootSkippedLanesFunction (copy), NoLanes2 (ref), NoLanes3 (ref), ReactFeatureFlags (copy), List (ref), Dev (copy), ReactStrictModeWarningsNewModule (copy)
	p1.finishedWork = nil
	p1.finishedLanes = ReactFiberLaneModule.NoLanes
	local TimeoutHandle = p1.timeoutHandle
	
	if TimeoutHandle ~= ReactFiberHostConfigModule.noTimeout then
		p1.timeoutHandle = ReactFiberHostConfigModule.noTimeout
		ReactFiberHostConfigModule.cancelTimeout(TimeoutHandle)
	end
	if WorkInProgress ~= nil then
		local Return = WorkInProgress.return_
		while Return ~= nil do
			UnwindInterruptedWorkFunction(Return)
			Return = Return.return_
		end
	end
	v1 = p1
	WorkInProgress = ReactFiberNewModule.createWorkInProgress(p1.current, nil)
	NoLanes = NoLanes4
	Module.subtreeRenderLanes = NoLanes4
	NoLanes1 = NoLanes4
	A = 0
	v2 = nil
	WorkInProgressRootSkippedLanesFunction(ReactFiberLaneModule.NoLanes)
	NoLanes2 = ReactFiberLaneModule.NoLanes
	NoLanes3 = ReactFiberLaneModule.NoLanes
	
	if ReactFeatureFlags.enableSchedulerTracing then
		List = nil
	end
	if Dev then
		ReactStrictModeWarningsNewModule.discardPendingWarnings()
	end
end

function Data.handleError(p2, p3)
	-- upvalues: WorkInProgress (ref), ResetContextDependenciesFunction (copy), Config (copy), ReactFiberHooksNewModule (ref), ResetCurrentFiberFunction (copy), ReactCurrentOwner (copy), A (ref), v2 (ref), ReactFeatureFlags (copy), ReactTypeOfModeModule (copy), ReactProfilerTimerNewModule (copy), ThrowExceptionFunction (copy), NoLanes (ref), Module (copy), Data (copy)
	while true do
		local Return = WorkInProgress
		local Success, Result = pcall(function()
			-- upvalues: ResetContextDependenciesFunction (upval), Config (upval), ReactFiberHooksNewModule (upval), ResetCurrentFiberFunction (upval), ReactCurrentOwner (upval), Return (ref), A (upval), v2 (upval), p3 (ref), WorkInProgress (upval), ReactFeatureFlags (upval), ReactTypeOfModeModule (upval), ReactProfilerTimerNewModule (upval), ThrowExceptionFunction (upval), p2 (copy), NoLanes (upval), Module (upval), Data (upval)
			ResetContextDependenciesFunction()
			
			if not Config.resetHooksAfterThrowRef then
				ReactFiberHooksNewModule = require(script.Parent["ReactFiberHooks.new"])
				Config.resetHooksAfterThrowRef = ReactFiberHooksNewModule.resetHooksAfterThrow
				Config.ContextOnlyDispatcherRef = ReactFiberHooksNewModule.ContextOnlyDispatcher
				Config.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = ReactFiberHooksNewModule.getIsUpdatingOpaqueValueInRenderPhaseInDEV
			end
			local _ = Config.resetHooksAfterThrowRef()
			ResetCurrentFiberFunction()
			ReactCurrentOwner.current = nil
			
			if Return == nil or Return.return_ == nil then
				A = 1
				v2 = p3
				WorkInProgress = nil
				
				return
			end
			if ReactFeatureFlags.enableProfilerTimer and bit32.band(Return.mode, ReactTypeOfModeModule.ProfileMode) ~= 0 then
				ReactProfilerTimerNewModule.stopProfilerTimerIfRunningAndRecordDelta(Return, true)
			end
			ThrowExceptionFunction(p2, Return.return_, Return, p3, NoLanes, Module.onUncaughtError, Module.renderDidError)
			Data.completeUnitOfWork(Return)
		end)
		if Success then return end
		p3 = Result
		
		if WorkInProgress == Return and Return ~= nil then
			Return = Return.return_
			WorkInProgress = Return
		else
			Return = WorkInProgress
		end
	end
end

function Data.pushDispatcher()
	-- upvalues: ReactCurrentDispatcher (copy), Config (copy), ReactFiberHooksNewModule (ref), getContextOnlyDispatcherRef (copy)
	local Current = ReactCurrentDispatcher.current
	ReactCurrentDispatcher.current = getContextOnlyDispatcherRef()
	
	if Current ~= nil then
		return Current
	end
	return getContextOnlyDispatcherRef()
end

function Data.popDispatcher(PushDispatcherResult)
	-- upvalues: ReactCurrentDispatcher (copy)
	ReactCurrentDispatcher.current = PushDispatcherResult
end

function Data.pushInteractions(p4)
	-- upvalues: ReactFeatureFlags (copy), InteractionsRef (copy)
	if ReactFeatureFlags.enableSchedulerTracing then
		local Current = InteractionsRef.current
		InteractionsRef.current = p4.memoizedInteractions
		
		return Current
	else
		return nil
	end
end

function Data.popInteractions(PushInteractionsResult)
	-- upvalues: ReactFeatureFlags (copy), InteractionsRef (copy)
	if ReactFeatureFlags.enableSchedulerTracing then
		InteractionsRef.current = PushInteractionsResult
	end
end

function Module.markCommitTimeOfFallback()
	-- upvalues: v4 (ref), NowFunction (copy)
	v4 = NowFunction()
end

function Module.markSkippedUpdateLanes(p4)
	-- upvalues: ReactFiberWorkInProgressModule (copy)
	ReactFiberWorkInProgressModule.markSkippedUpdateLanes(p4)
end

function Module.renderDidSuspend()
	-- upvalues: A (ref)
	if A == 0 then
		A = 3
	end
end

function Module.renderDidSuspendDelayIfPossible()
	-- upvalues: A (ref), v1 (ref), IncludesNonIdleWorkFunction (copy), WorkInProgressRootSkippedLanesFunction (copy), NoLanes2 (ref), Data (copy), NoLanes (ref)
	if A == 0 or A == 3 then
		A = 4
	end
	if v1 ~= nil and (IncludesNonIdleWorkFunction(WorkInProgressRootSkippedLanesFunction()) or IncludesNonIdleWorkFunction(NoLanes2)) then
		Data.markRootSuspended(v1, NoLanes)
	end
end

function Module.renderDidError()
	-- upvalues: A (ref)
	if A ~= 5 then
		A = 2
	end
end

function Module.renderHasNotSuspendedYet(): boolean
	-- upvalues: A (ref)
	return A == 0
end

function Data.renderRootSync(p4, FinishedLanes)
	-- upvalues: Bits (ref), Data (copy), v1 (ref), NoLanes (ref), Dev (copy), EnableDebugTracing (copy), DebugTracingModule (copy), EnableSchedulingProfiler (copy), SchedulingProfilerModule (copy), Yolo (copy), DescribeError (copy), ResetContextDependenciesFunction (copy), ReactFeatureFlags (copy), WorkInProgress (ref), InvariantFunction (copy), ReactFiberLaneModule (copy), A (ref)
	local Bits1: number = Bits
	Bits = bit32.bor(Bits, 16)
	local PushDispatcherResult = Data.pushDispatcher()
	
	if v1 ~= p4 or NoLanes ~= FinishedLanes then
		Data.prepareFreshStack(p4, FinishedLanes)
		Data.startWorkOnPendingInteractions(p4, FinishedLanes)
	end
	local PushInteractionsResult = Data.pushInteractions(p4)
	
	if Dev and EnableDebugTracing then
		DebugTracingModule.logRenderStarted(FinishedLanes)
	end
	if EnableSchedulingProfiler then
		SchedulingProfilerModule.markRenderStarted(FinishedLanes)
	end
	local Success = nil
	while true do
		local v9 = nil
		if Yolo then
			Success = true
			Data.workLoopSync()
		else
			Success, v194 = xpcall(Data.workLoopSync, DescribeError)
		end
		if Success then break end
		Data.handleError(p4, v9)
	end
	ResetContextDependenciesFunction()
	
	if ReactFeatureFlags.enableSchedulerTracing then
		Data.popInteractions(PushInteractionsResult)
	end
	Bits = Bits1
	Data.popDispatcher(PushDispatcherResult)
	
	if WorkInProgress ~= nil then
		InvariantFunction(false, "Cannot commit an incomplete root. This error is likely caused by a bug in React. Please file an issue.")
	end
	if Dev and EnableDebugTracing then
		DebugTracingModule.logRenderStopped()
	end
	if EnableSchedulingProfiler then
		SchedulingProfilerModule.markRenderStopped()
	end
	v1 = nil
	NoLanes = ReactFiberLaneModule.NoLanes
	
	return A
end

function Data.workLoopSync()
	-- upvalues: WorkInProgress (ref), Data (copy)
	while WorkInProgress ~= nil do
		Data.performUnitOfWork(WorkInProgress)
	end
end

function Data.renderRootConcurrent(p5, FinishedLanes)
	-- upvalues: Bits (ref), Data (copy), v1 (ref), NoLanes (ref), B (ref), NowFunction (copy), Dev (copy), EnableDebugTracing (copy), DebugTracingModule (copy), EnableSchedulingProfiler (copy), SchedulingProfilerModule (copy), Yolo (copy), DescribeError (copy), ResetContextDependenciesFunction (copy), ReactFeatureFlags (copy), WorkInProgress (ref), ReactFiberLaneModule (copy), A (ref)
	local Bits1: number = Bits
	Bits = bit32.bor(Bits, 16)
	local PushDispatcherResult = Data.pushDispatcher()
	
	if v1 ~= p5 or NoLanes ~= FinishedLanes then
		B = NowFunction() + 500
		Data.prepareFreshStack(p5, FinishedLanes)
		Data.startWorkOnPendingInteractions(p5, FinishedLanes)
	end
	local PushInteractionsResult = Data.pushInteractions(p5)
	
	if Dev and EnableDebugTracing then
		DebugTracingModule.logRenderStarted(FinishedLanes)
	end
	if EnableSchedulingProfiler then
		SchedulingProfilerModule.markRenderStarted(FinishedLanes)
	end
	local Success = nil
	local Result = nil
	while true do
		if Yolo then
			Success = true
			Result = "break"
			Data.workLoopConcurrent()
		else
			Success, Result = xpcall(Data.workLoopConcurrent, DescribeError)
			
			if Success then
				Result = "break"
			end
		end
		if Result == "break" then break end
		if not Success then
			Data.handleError(p5, Result)
		end
	end
	ResetContextDependenciesFunction()
	
	if ReactFeatureFlags.enableSchedulerTracing then
		Data.popInteractions(PushInteractionsResult)
	end
	Data.popDispatcher(PushDispatcherResult)
	Bits = Bits1
	
	if Dev and EnableDebugTracing then
		DebugTracingModule.logRenderStopped()
	end
	if WorkInProgress == nil then
		if EnableSchedulingProfiler then
			SchedulingProfilerModule.markRenderStopped()
		end
		v1 = nil
		NoLanes = ReactFiberLaneModule.NoLanes
		
		return A
	else
		if EnableSchedulingProfiler then
			SchedulingProfilerModule.markRenderYielded()
		end
		return 0
	end
end

function Data.workLoopConcurrent()
	-- upvalues: WorkInProgress (ref), ShouldYield (copy), Data (copy)
	while WorkInProgress ~= nil and not ShouldYield() do
		Data.performUnitOfWork(WorkInProgress)
	end
end

if ReactFeatureFlags.enableWorkLoopTrims then
	function Data.performUnitOfWork(WorkInProgress1)
		-- upvalues: RobloxReactProfilingModule (copy), Dev (copy), SetCurrentFiberFunction (copy), ReactFeatureFlags (copy), ReactTypeOfModeModule (copy), ReactProfilerTimerNewModule (copy), Data (copy), Module (copy), ResetCurrentFiberFunction (copy), WorkInProgress (ref), ReactCurrentOwner (copy)
		local EnableUnitOfWorkProfiling = RobloxReactProfilingModule.enableUnitOfWorkProfiling
		local ProfileUnitOfWorkBeforeResult = if EnableUnitOfWorkProfiling then RobloxReactProfilingModule.profileUnitOfWorkBefore(WorkInProgress1) else nil
		local Alternate = WorkInProgress1.alternate
		
		if Dev then
			SetCurrentFiberFunction(WorkInProgress1)
		end
		local BeginWorkResult = nil
		if ReactFeatureFlags.enableProfilerTimer and bit32.band(WorkInProgress1.mode, ReactTypeOfModeModule.ProfileMode) ~= ReactTypeOfModeModule.NoMode then
			ReactProfilerTimerNewModule.startProfilerTimer(WorkInProgress1)
			BeginWorkResult = Data.beginWork(Alternate, WorkInProgress1, Module.subtreeRenderLanes)
			ReactProfilerTimerNewModule.stopProfilerTimerIfRunningAndRecordDelta(WorkInProgress1, true)
		else
			BeginWorkResult = Data.beginWork(Alternate, WorkInProgress1, Module.subtreeRenderLanes)
		end
		if Dev then
			ResetCurrentFiberFunction()
		end
		WorkInProgress1.memoizedProps = WorkInProgress1.pendingProps
		
		if BeginWorkResult == nil then
			Data.completeUnitOfWork(WorkInProgress1)
		else
			WorkInProgress = BeginWorkResult
		end
		ReactCurrentOwner.current = nil
		
		if EnableUnitOfWorkProfiling then
			RobloxReactProfilingModule.profileUnitOfWorkAfter(ProfileUnitOfWorkBeforeResult)
		end
	end
else
	function Data.performUnitOfWork(p6)
		-- upvalues: RobloxReactProfilingModule (copy), SetCurrentFiberFunction (copy), ReactFeatureFlags (copy), ReactTypeOfModeModule (copy), ReactProfilerTimerNewModule (copy), Data (copy), Module (copy), ResetCurrentFiberFunction (copy), WorkInProgress (ref), ReactCurrentOwner (copy)
		local ProfileUnitOfWorkBeforeResult = RobloxReactProfilingModule.profileUnitOfWorkBefore(p6)
		local Alternate = p6.alternate
		SetCurrentFiberFunction(p6)
		local BeginWorkResult = nil
		
		if ReactFeatureFlags.enableProfilerTimer and bit32.band(p6.mode, ReactTypeOfModeModule.ProfileMode) ~= ReactTypeOfModeModule.NoMode then
			ReactProfilerTimerNewModule.startProfilerTimer(p6)
			BeginWorkResult = Data.beginWork(Alternate, p6, Module.subtreeRenderLanes)
			ReactProfilerTimerNewModule.stopProfilerTimerIfRunningAndRecordDelta(p6, true)
		else
			BeginWorkResult = Data.beginWork(Alternate, p6, Module.subtreeRenderLanes)
		end
		ResetCurrentFiberFunction()
		p6.memoizedProps = p6.pendingProps
		
		if BeginWorkResult == nil then
			Data.completeUnitOfWork(p6)
		else
			WorkInProgress = BeginWorkResult
		end
		ReactCurrentOwner.current = nil
		RobloxReactProfilingModule.profileUnitOfWorkAfter(ProfileUnitOfWorkBeforeResult)
	end
end
function Data.completeUnitOfWork(Return)
	-- upvalues: ReactFiberFlagsModule (copy), ReactFeatureFlags (copy), Dev (copy), SetCurrentFiberFunction (copy), ReactTypeOfModeModule (copy), Module (copy), Config (copy), ReactProfilerTimerNewModule (copy), ResetCurrentFiberFunction (copy), WorkInProgress (ref), UnwindWorkFunction (copy), A (ref)
	local Return1 = Return
	local CompleteWorkRefResult = nil
	local Sibling = nil
	local UnwindWorkResult = nil
	repeat
		local Alternate = Return1.alternate
		local Return2 = Return1.return_
		if bit32.band(Return1.flags, ReactFiberFlagsModule.Incomplete) == ReactFiberFlagsModule.NoFlags then
			if ReactFeatureFlags.enableWorkLoopTrims then
				if Dev then
					SetCurrentFiberFunction(Return1)
				end
			else
				SetCurrentFiberFunction(Return1)
			end
			if ReactFeatureFlags.enableProfilerTimer and bit32.band(Return1.mode, ReactTypeOfModeModule.ProfileMode) ~= ReactTypeOfModeModule.NoMode then
				ReactProfilerTimerNewModule.startProfilerTimer(Return1)
				local SubtreeRenderLanes1 = Module.subtreeRenderLanes
				
				if not Config.completeWorkRef then
					Config.completeWorkRef = require(script.Parent["ReactFiberCompleteWork.new"]).completeWork
				end
				CompleteWorkRefResult = Config.completeWorkRef(Alternate, Return1, SubtreeRenderLanes1)
				ReactProfilerTimerNewModule.stopProfilerTimerIfRunningAndRecordDelta(Return1, false)
			else
				local SubtreeRenderLanes = Module.subtreeRenderLanes
				
				if not Config.completeWorkRef then
					Config.completeWorkRef = require(script.Parent["ReactFiberCompleteWork.new"]).completeWork
				end
				CompleteWorkRefResult = Config.completeWorkRef(Alternate, Return1, SubtreeRenderLanes)
			end
			if ReactFeatureFlags.enableWorkLoopTrims then
				if Dev then
					ResetCurrentFiberFunction()
				end
			else
				ResetCurrentFiberFunction()
			end
			if CompleteWorkRefResult ~= nil then
				WorkInProgress = CompleteWorkRefResult
				
				return
			end
		else
			UnwindWorkResult = UnwindWorkFunction(Return1, Module.subtreeRenderLanes)
			
			if UnwindWorkResult ~= nil then
				UnwindWorkResult.flags = bit32.band(UnwindWorkResult.flags, ReactFiberFlagsModule.HostEffectMask)
				WorkInProgress = UnwindWorkResult
				
				return
			end
			if ReactFeatureFlags.enableProfilerTimer and bit32.band(Return1.mode, ReactTypeOfModeModule.ProfileMode) ~= ReactTypeOfModeModule.NoMode then
				ReactProfilerTimerNewModule.stopProfilerTimerIfRunningAndRecordDelta(Return1, false)
				local ActualDuration = Return1.actualDuration or 0
				local Child = Return1.child
				while Child ~= nil do
					ActualDuration += Child.actualDuration or 0
					Child = Child.sibling
				end
				Return1.actualDuration = ActualDuration
			end
			if Return2 ~= nil then
				Return2.flags = bit32.bor(Return2.flags, ReactFiberFlagsModule.Incomplete)
				Return2.subtreeFlags = ReactFiberFlagsModule.NoFlags
				Return2.deletions = nil
			end
		end
		Sibling = Return1.sibling
		
		if Sibling ~= nil then
			WorkInProgress = Sibling
			
			return
		end
		Return1 = Return2
		WorkInProgress = Return1
	until Return1 == nil
	if A == 0 then
		A = 5
	end
end

function Data.commitRoot(p6)
	-- upvalues: GetCurrentPriorityLevelFunction (copy), RunWithPriorityFunction (copy), ImmediatePriority (copy), RobloxReactProfilingModule (copy), Data (copy)
	local CurrentPriorityLevel = GetCurrentPriorityLevelFunction()
	RunWithPriorityFunction(ImmediatePriority, function()
		-- upvalues: RobloxReactProfilingModule (upval), Data (upval), p6 (copy), CurrentPriorityLevel (copy)
		RobloxReactProfilingModule.profileCommitBefore()
		local CommitRootImplResult = Data.commitRootImpl(p6, CurrentPriorityLevel)
		RobloxReactProfilingModule.profileCommitAfter()
		
		return CommitRootImplResult
	end)
	
	return nil
end

function Data.commitRootImpl(p6, p7)
	-- upvalues: Module (copy), v7 (ref), InvariantFunction (copy), Bits (ref), Dev (copy), EnableDebugTracing (copy), DebugTracingModule (copy), EnableSchedulingProfiler (copy), SchedulingProfilerModule (copy), ReactFiberLaneModule (copy), MergeLanesFunction (copy), MarkRootFinishedFunction (copy), NewResult1 (ref), HasDiscreteLanesFunction (copy), v1 (ref), WorkInProgress (ref), NoLanes (ref), ReactFiberFlagsModule (copy), ReactFeatureFlags (copy), GetCurrentUpdateLanePriorityFunction (copy), SetCurrentUpdateLanePriorityFunction (copy), Data (copy), ReactCurrentOwner (copy), Flag1 (ref), ScheduleCallbackFunction (copy), NormalPriority (copy), PrepareForCommitResult (ref), ReactFiberHostConfigModule (copy), Flag2 (ref), ReactProfilerTimerNewModule (copy), SetCurrentFiberFunction (copy), InvokeGuardedCallbackFunction (copy), RecursivelyCommitLayoutEffectsFunction (copy), HasCaughtErrorFunction (copy), ClearCaughtErrorFunction (copy), Callback1 (ref), ResetCurrentFiberFunction (copy), Yolo (copy), DescribeError (copy), RequestPaintFunction (copy), NoLanes4 (ref), NoPriority1 (ref), List (ref), NewResult (ref), EnableDoubleInvokingEffects (copy), SyncLane (copy), v8 (ref), Count (ref), OnCommitRootFunction (copy), OnCommitRootFunction1 (copy), Callback (ref), NowFunction (copy), Flag (ref), v6 (ref), FlushSyncCallbackQueueFunction (copy)
	repeat
		Module.flushPassiveEffects()
	until v7 == nil
	flushRenderPhaseStrictModeWarningsInDEV()
	InvariantFunction(bit32.band(Bits, 48) == 0, "Should not already be working.")
	local FinishedWork = p6.finishedWork
	local FinishedLanes = p6.finishedLanes
	
	if Dev and EnableDebugTracing then
		DebugTracingModule.logCommitStarted(FinishedLanes)
	end
	if EnableSchedulingProfiler then
		SchedulingProfilerModule.markCommitStarted(FinishedLanes)
	end
	if FinishedWork == nil then
		if Dev and EnableDebugTracing then
			DebugTracingModule.logCommitStopped()
		end
		if EnableSchedulingProfiler then
			SchedulingProfilerModule.markCommitStopped(p6)
		end
		return nil
	else
		p6.finishedWork = nil
		p6.finishedLanes = ReactFiberLaneModule.NoLanes
		InvariantFunction(FinishedWork ~= p6.current, "Cannot commit the same tree as before. This error is likely caused by a bug in React. Please file an issue.")
		p6.callbackNode = nil
		local MergeLanesResult = MergeLanesFunction(FinishedWork.lanes, FinishedWork.childLanes)
		MarkRootFinishedFunction(p6, MergeLanesResult)
		
		if NewResult1 ~= nil and not HasDiscreteLanesFunction(MergeLanesResult) and NewResult1:has(p6) then
			NewResult1:delete(p6)
		end
		if p6 == v1 then
			v1 = nil
			WorkInProgress = nil
			NoLanes = ReactFiberLaneModule.NoLanes
		end
		local IsNotBitsMatch = bit32.band(FinishedWork.subtreeFlags, (bit32.bor(ReactFiberFlagsModule.BeforeMutationMask, ReactFiberFlagsModule.MutationMask, ReactFiberFlagsModule.LayoutMask, ReactFiberFlagsModule.PassiveMask))) ~= ReactFiberFlagsModule.NoFlags
		local IsNotBitsMatch1 = bit32.band(FinishedWork.flags, (bit32.bor(ReactFiberFlagsModule.BeforeMutationMask, ReactFiberFlagsModule.MutationMask, ReactFiberFlagsModule.LayoutMask, ReactFiberFlagsModule.PassiveMask))) ~= ReactFiberFlagsModule.NoFlags
		
		if IsNotBitsMatch or IsNotBitsMatch1 then
			local v10 = nil
			
			if ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
				v10 = GetCurrentUpdateLanePriorityFunction()
				SetCurrentUpdateLanePriorityFunction(ReactFiberLaneModule.SyncLanePriority)
			end
			local Bits1: number = Bits
			Bits = bit32.bor(Bits, 32)
			local PushInteractionsResult = Data.pushInteractions(p6)
			ReactCurrentOwner.current = nil
			
			if ReactFeatureFlags.enableCommitTraversalTrims and bit32.band(bit32.bor(FinishedWork.subtreeFlags, FinishedWork.flags), ReactFiberFlagsModule.Passive) ~= ReactFiberFlagsModule.NoFlags and not Flag1 then
				Flag1 = true
				ScheduleCallbackFunction(NormalPriority, function()
					-- upvalues: Module (upval)
					Module.flushPassiveEffects()
					
					return nil
				end)
			end
			PrepareForCommitResult = ReactFiberHostConfigModule.prepareForCommit(p6.containerInfo)
			Flag2 = false
			Data.commitBeforeMutationEffects(FinishedWork)
			PrepareForCommitResult = nil
			
			if ReactFeatureFlags.enableProfilerTimer then
				ReactProfilerTimerNewModule.recordCommitTime()
			end
			Data.commitMutationEffects(FinishedWork, p6, p7)
			
			if Flag2 then
				ReactFiberHostConfigModule.afterActiveInstanceBlur()
			end
			ReactFiberHostConfigModule.resetAfterCommit(p6.containerInfo)
			p6.current = FinishedWork
			
			if Dev and EnableDebugTracing then
				DebugTracingModule.logLayoutEffectsStarted(FinishedLanes)
			end
			if EnableSchedulingProfiler then
				SchedulingProfilerModule.markLayoutEffectsStarted(FinishedLanes)
			end
			if Dev then
				SetCurrentFiberFunction(FinishedWork)
				InvokeGuardedCallbackFunction(nil, RecursivelyCommitLayoutEffectsFunction, nil, FinishedWork, p6, Module.captureCommitPhaseError, Module.schedulePassiveEffectCallback)
				
				if HasCaughtErrorFunction() then
					Callback1(FinishedWork, FinishedWork, (ClearCaughtErrorFunction()))
				end
				ResetCurrentFiberFunction()
			else
				local v11 = nil
				local Success = nil
				
				if Yolo then
					Success = true
					RecursivelyCommitLayoutEffectsFunction(FinishedWork, p6, Module.captureCommitPhaseError, Module.schedulePassiveEffectCallback)
				else
					Success, v228 = xpcall(RecursivelyCommitLayoutEffectsFunction, DescribeError, FinishedWork, p6, Module.captureCommitPhaseError, Module.schedulePassiveEffectCallback)
				end
				if not Success then
					Callback1(FinishedWork, FinishedWork, v11)
				end
			end
			if Dev and EnableDebugTracing then
				DebugTracingModule.logLayoutEffectsStopped()
			end
			if EnableSchedulingProfiler then
				SchedulingProfilerModule.markLayoutEffectsStopped()
			end
			if (bit32.band(FinishedWork.subtreeFlags, ReactFiberFlagsModule.PassiveMask) ~= ReactFiberFlagsModule.NoFlags or bit32.band(FinishedWork.flags, ReactFiberFlagsModule.PassiveMask) ~= ReactFiberFlagsModule.NoFlags) and not Flag1 then
				Flag1 = true
				ScheduleCallbackFunction(NormalPriority, function()
					-- upvalues: Module (upval)
					Module.flushPassiveEffects()
					
					return nil
				end)
			end
			RequestPaintFunction()
			
			if ReactFeatureFlags.enableSchedulerTracing then
				Data.popInteractions(PushInteractionsResult)
			end
			Bits = Bits1
			
			if ReactFeatureFlags.decoupleUpdatePriorityFromScheduler and v10 ~= nil then
				SetCurrentUpdateLanePriorityFunction(v10)
			end
		else
			p6.current = FinishedWork
			
			if ReactFeatureFlags.enableProfilerTimer then
				ReactProfilerTimerNewModule.recordCommitTime()
			end
		end
		local Flag3: boolean = Flag1
		
		if Flag1 then
			Flag1 = false
			v7 = p6
			NoLanes4 = FinishedLanes
			NoPriority1 = p7
		end
		local PendingLanes = p6.pendingLanes
		
		if PendingLanes == ReactFiberLaneModule.NoLanes then
			NewResult = nil
		elseif ReactFeatureFlags.enableSchedulerTracing then
			if List ~= nil then
				local List1 = List
				List = nil
				
				for i = 1, #List1 do
					scheduleInteractions(p6, List1[i], p6.memoizedInteractions)
				end
			end
			Data.schedulePendingInteractions(p6, PendingLanes)
		end
		if Dev and EnableDoubleInvokingEffects and not Flag3 then
			commitDoubleInvokeEffectsInDEV(p6.current, false)
		end
		if ReactFeatureFlags.enableSchedulerTracing and not Flag3 then
			Data.finishPendingInteractions(p6, FinishedLanes)
		end
		if PendingLanes == SyncLane then
			if p6 == v8 then
				Count += 1
			else
				Count = 0
				v8 = p6
			end
		else
			Count = 0
		end
		OnCommitRootFunction(FinishedWork.stateNode, p7)
		
		if Dev then
			OnCommitRootFunction1()
		end
		Callback(p6, NowFunction())
		
		if Flag then
			Flag = false
			local v12 = v6
			v6 = nil
			error(v12)
		end
		if bit32.band(Bits, 8) == 0 then
			FlushSyncCallbackQueueFunction()
			
			if Dev and EnableDebugTracing then
				DebugTracingModule.logCommitStopped()
			end
			if EnableSchedulingProfiler then
				SchedulingProfilerModule.markCommitStopped(p6)
			end
			return nil
		else
			if Dev and EnableDebugTracing then
				DebugTracingModule.logCommitStopped()
			end
			if EnableSchedulingProfiler then
				SchedulingProfilerModule.markCommitStopped(p6)
			end
			return nil
		end
	end
end

function Data.commitBeforeMutationEffects(Child)
	-- upvalues: Data (copy), ReactFiberFlagsModule (copy), ReactFeatureFlags (copy), PrepareForCommitResult (ref), Dev (copy), SetCurrentFiberFunction (copy), InvokeGuardedCallbackFunction (copy), HasCaughtErrorFunction (copy), ClearCaughtErrorFunction (copy), Module (copy), ResetCurrentFiberFunction (copy), Yolo (copy), DescribeError (copy)
	local Sibling = Child
	while Sibling ~= nil do
		if Sibling.deletions ~= nil then
			Data.commitBeforeMutationEffectsDeletions(Sibling.deletions)
		end
		if Sibling.child ~= nil and bit32.band(Sibling.subtreeFlags, ReactFiberFlagsModule.BeforeMutationMask) ~= ReactFiberFlagsModule.NoFlags then
			Data.commitBeforeMutationEffects(Sibling.child)
		end
		if ReactFeatureFlags.enableCommitTraversalTrims then
			if PrepareForCommitResult ~= nil or bit32.band(Sibling.flags, ReactFiberFlagsModule.Snapshot) ~= ReactFiberFlagsModule.NoFlags then
				if Dev then
					SetCurrentFiberFunction(Sibling)
					InvokeGuardedCallbackFunction(nil, Data.commitBeforeMutationEffectsImpl, nil, Sibling)
					
					if HasCaughtErrorFunction() then
						Module.captureCommitPhaseError(Sibling, Sibling.return_, (ClearCaughtErrorFunction()))
					end
					ResetCurrentFiberFunction()
				else
					local v13 = nil
					local Success = nil
					
					if Yolo then
						Success = true
						Data.commitBeforeMutationEffectsImpl(Sibling)
					else
						Success, v235 = xpcall(Data.commitBeforeMutationEffectsImpl, DescribeError, Sibling)
					end
					if not Success then
						Module.captureCommitPhaseError(Sibling, Sibling.return_, v13)
					end
				end
			end
		elseif Dev then
			SetCurrentFiberFunction(Sibling)
			InvokeGuardedCallbackFunction(nil, Data.commitBeforeMutationEffectsImpl, nil, Sibling)
			
			if HasCaughtErrorFunction() then
				Module.captureCommitPhaseError(Sibling, Sibling.return_, (ClearCaughtErrorFunction()))
			end
			ResetCurrentFiberFunction()
		else
			local v14 = nil
			local Success1 = nil
			
			if Yolo then
				Success1 = true
				Data.commitBeforeMutationEffectsImpl(Sibling)
			else
				Success1, v237 = xpcall(Data.commitBeforeMutationEffectsImpl, DescribeError, Sibling)
			end
			if not Success1 then
				Module.captureCommitPhaseError(Sibling, Sibling.return_, v14)
			end
		end
		Sibling = Sibling.sibling
	end
end

function Data.commitBeforeMutationEffectsImpl(Sibling)
	-- upvalues: Flag2 (ref), PrepareForCommitResult (ref), ReactWorkTagsModule (copy), ReactFiberCommitWorkNewModule (copy), DoesFiberContainFunction (copy), ReactFiberHostConfigModule (copy), ReactFiberFlagsModule (copy), SetCurrentFiberFunction (copy), CommitBeforeMutationLifeCyclesFunction (copy), ResetCurrentFiberFunction (copy), ReactFeatureFlags (copy), Flag1 (ref), ScheduleCallbackFunction (copy), NormalPriority (copy), Module (copy)
	local Alternate = Sibling.alternate
	local Flags: number = Sibling.flags
	
	if not Flag2 and PrepareForCommitResult ~= nil and Sibling.tag == ReactWorkTagsModule.SuspenseComponent and ReactFiberCommitWorkNewModule.isSuspenseBoundaryBeingHidden(Alternate, Sibling) and DoesFiberContainFunction(Sibling, PrepareForCommitResult) then
		Flag2 = true
		ReactFiberHostConfigModule.beforeActiveInstanceBlur()
	end
	if bit32.band(Flags, ReactFiberFlagsModule.Snapshot) ~= ReactFiberFlagsModule.NoFlags then
		SetCurrentFiberFunction(Sibling)
		CommitBeforeMutationLifeCyclesFunction(Alternate, Sibling)
		ResetCurrentFiberFunction()
	end
	if not ReactFeatureFlags.enableCommitTraversalTrims and bit32.band(Flags, ReactFiberFlagsModule.Passive) ~= ReactFiberFlagsModule.NoFlags and not Flag1 then
		Flag1 = true
		ScheduleCallbackFunction(NormalPriority, function()
			-- upvalues: Module (upval)
			Module.flushPassiveEffects()
			
			return nil
		end)
	end
end

function Data.commitBeforeMutationEffectsDeletions(Deletions)
	-- upvalues: DoesFiberContainFunction (copy), PrepareForCommitResult (ref), Flag2 (ref), ReactFiberHostConfigModule (copy)
	for i = 1, #Deletions do
		if DoesFiberContainFunction(Deletions[i], PrepareForCommitResult) then
			Flag2 = true
			ReactFiberHostConfigModule.beforeActiveInstanceBlur()
		end
	end
end

function Data.commitMutationEffects(Child, p8, p9)
	-- upvalues: CommitDeletion (copy), DescribeError (copy), Module (copy), ReactFiberFlagsModule (copy), Data (copy), ReactFeatureFlags (copy), Dev (copy), SetCurrentFiberFunction (copy), InvokeGuardedCallbackFunction (copy), HasCaughtErrorFunction (copy), ClearCaughtErrorFunction (copy), ResetCurrentFiberFunction (copy), Yolo (copy)
	local Sibling = Child
	while Sibling ~= nil do
		local Deletions = Sibling.deletions
		
		if Deletions ~= nil then
			for _, Deletion in Deletions do
				local Success, Result = xpcall(CommitDeletion, DescribeError, p8, Deletion, Sibling, p9)
				
				if not Success then
					Module.captureCommitPhaseError(Deletion, Sibling, Result)
				end
			end
		end
		if Sibling.child ~= nil and bit32.band(Sibling.subtreeFlags, ReactFiberFlagsModule.MutationMask) ~= ReactFiberFlagsModule.NoFlags then
			Data.commitMutationEffects(Sibling.child, p8, p9)
		end
		if ReactFeatureFlags.enableCommitTraversalTrims then
			if bit32.band(Sibling.flags, Data.MutationWorkFlags) ~= ReactFiberFlagsModule.NoFlags then
				if Dev then
					SetCurrentFiberFunction(Sibling)
					InvokeGuardedCallbackFunction(nil, Data.commitMutationEffectsImpl, nil, Sibling, p8, p9)
					
					if HasCaughtErrorFunction() then
						Module.captureCommitPhaseError(Sibling, Sibling.return_, (ClearCaughtErrorFunction()))
					end
					ResetCurrentFiberFunction()
				else
					local v15 = nil
					local Success1 = nil
					
					if Yolo then
						Success1 = true
						Data.commitMutationEffectsImpl(Sibling, p8, p9)
					else
						Success1, v245 = xpcall(Data.commitMutationEffectsImpl, DescribeError, Sibling, p8, p9)
					end
					if not Success1 then
						Module.captureCommitPhaseError(Sibling, Sibling.return_, v15)
					end
				end
			end
		elseif Dev then
			SetCurrentFiberFunction(Sibling)
			InvokeGuardedCallbackFunction(nil, Data.commitMutationEffectsImpl, nil, Sibling, p8, p9)
			
			if HasCaughtErrorFunction() then
				Module.captureCommitPhaseError(Sibling, Sibling.return_, (ClearCaughtErrorFunction()))
			end
			ResetCurrentFiberFunction()
		else
			local v16 = nil
			local Success2 = nil
			
			if Yolo then
				Success2 = true
				Data.commitMutationEffectsImpl(Sibling, p8, p9)
			else
				Success2, v247 = xpcall(Data.commitMutationEffectsImpl, DescribeError, Sibling, p8, p9)
			end
			if not Success2 then
				Module.captureCommitPhaseError(Sibling, Sibling.return_, v16)
			end
		end
		Sibling = Sibling.sibling
	end
end

function Data.commitMutationEffectsImpl(Sibling, _, _)
	-- upvalues: ReactFiberFlagsModule (copy), CommitDetachRefFunction (copy), ReactFeatureFlags (copy), CommitPlacementFunction (copy), CommitWorkFunction (copy)
	local Flags: number = Sibling.flags
	
	if bit32.band(Flags, ReactFiberFlagsModule.Ref) ~= 0 then
		local Alternate = Sibling.alternate
		
		if Alternate ~= nil then
			CommitDetachRefFunction(Alternate)
		end
	end
	local Bits = bit32.band(Flags, (bit32.bor(ReactFiberFlagsModule.Placement, ReactFiberFlagsModule.Update, ReactFiberFlagsModule.Hydrating)))
	
	if ReactFeatureFlags.enableCommitTraversalTrims and bit32.band(Flags, ReactFiberFlagsModule.HostUpdate) ~= ReactFiberFlagsModule.NoFlags then
		Bits = bit32.bor(Bits, ReactFiberFlagsModule.Update)
	end
	if Bits == ReactFiberFlagsModule.Placement then
		CommitPlacementFunction(Sibling)
		Sibling.flags = bit32.band(Sibling.flags, (bit32.bnot(ReactFiberFlagsModule.Placement)))
		
		return
	end
	if Bits == ReactFiberFlagsModule.PlacementAndUpdate then
		CommitPlacementFunction(Sibling)
		Sibling.flags = bit32.band(Sibling.flags, (bit32.bnot(ReactFiberFlagsModule.Placement)))
		CommitWorkFunction(Sibling.alternate, Sibling)
	elseif Bits == ReactFiberFlagsModule.Update then
		CommitWorkFunction(Sibling.alternate, Sibling)
	end
end

function Data.commitMutationEffectsDeletions(List, p10, p11, p12)
	-- upvalues: CommitDeletion (copy), DescribeError (copy), Module (copy)
	for _, Value in List do
		local Success, Result = xpcall(CommitDeletion, DescribeError, p11, Value, p10, p12)
		
		if not Success then
			Module.captureCommitPhaseError(Value, p10, Result)
		end
	end
end

function Module.schedulePassiveEffectCallback()
	-- upvalues: Flag1 (ref), ScheduleCallbackFunction (copy), NormalPriority (copy), Module (copy)
	if not Flag1 then
		Flag1 = true
		ScheduleCallbackFunction(NormalPriority, function()
			-- upvalues: Module (upval)
			Module.flushPassiveEffects()
			
			return nil
		end)
	end
end

local v17 = nil

function Module.flushPassiveEffects()
	-- upvalues: NoPriority1 (ref), NoPriority (copy), NormalPriority (copy), ReactFeatureFlags (copy), GetCurrentUpdateLanePriorityFunction (copy), SetCurrentUpdateLanePriorityFunction (copy), SchedulerPriorityToLanePriorityFunction (copy), Yolo (copy), RunWithPriorityFunction (copy), DescribeError (copy), v17 (ref)
	if NoPriority1 == NoPriority then
		return false
	end
	local NormalPriority1 = if NormalPriority < NoPriority1 then NormalPriority else NoPriority1
	NoPriority1 = NoPriority
	
	if not ReactFeatureFlags.decoupleUpdatePriorityFromScheduler then
		return RunWithPriorityFunction(NormalPriority1, v17)
	end
	local CurrentUpdateLanePriority = GetCurrentUpdateLanePriorityFunction()
	SetCurrentUpdateLanePriorityFunction(SchedulerPriorityToLanePriorityFunction(NormalPriority1))
	local Success = nil
	local Result = nil
	
	if Yolo then
		Success = true
		SetCurrentUpdateLanePriorityFunction(SchedulerPriorityToLanePriorityFunction(NormalPriority1))
		Result = RunWithPriorityFunction(NormalPriority1, v17)
	else
		Success, Result = xpcall(RunWithPriorityFunction, DescribeError, NormalPriority1, v17)
	end
	SetCurrentUpdateLanePriorityFunction(CurrentUpdateLanePriority)
	
	if not Success then
		error(Result)
	end
	return Result
end

local function v107(p13, Current)
	-- upvalues: ReactFeatureFlags (copy), ReactWorkTagsModule (copy), v5 (ref), ReactFiberFlagsModule (copy), v107 (ref), Dev (copy), SetCurrentFiberFunction (copy), InvokeGuardedCallbackFunction (copy), CommitPassiveMountFunction (copy), HasCaughtErrorFunction (copy), ClearCaughtErrorFunction (copy), Module (copy), ResetCurrentFiberFunction (copy), Yolo (copy), DescribeError (copy)
	local Sibling = Current
	while Sibling ~= nil do
		local v18 = nil
		
		if ReactFeatureFlags.enableProfilerTimer and ReactFeatureFlags.enableProfilerCommitHooks and Sibling.tag == ReactWorkTagsModule.Profiler then
			v18 = v5
			v5 = Sibling
		end
		local Bits = bit32.band(Sibling.subtreeFlags, ReactFiberFlagsModule.PassiveMask)
		
		if Sibling.child ~= nil and Bits ~= ReactFiberFlagsModule.NoFlags then
			v107(p13, Sibling.child)
		end
		if bit32.band(Sibling.flags, ReactFiberFlagsModule.Passive) ~= ReactFiberFlagsModule.NoFlags then
			if Dev then
				SetCurrentFiberFunction(Sibling)
				InvokeGuardedCallbackFunction(nil, CommitPassiveMountFunction, nil, p13, Sibling)
				
				if HasCaughtErrorFunction() then
					Module.captureCommitPhaseError(Sibling, Sibling.return_, (ClearCaughtErrorFunction()))
				end
				ResetCurrentFiberFunction()
			else
				local v19 = nil
				local Success = nil
				
				if Yolo then
					Success = true
					CommitPassiveMountFunction(p13, Sibling)
				else
					Success, v261 = xpcall(CommitPassiveMountFunction, DescribeError, p13, Sibling)
				end
				if not Success then
					Module.captureCommitPhaseError(Sibling, Sibling.return_, v19)
				end
			end
		end
		if ReactFeatureFlags.enableProfilerTimer and ReactFeatureFlags.enableProfilerCommitHooks and Sibling.tag == ReactWorkTagsModule.Profiler then
			if v18 ~= nil then
				local StateNode = v18.stateNode
				StateNode.passiveEffectDuration += Sibling.stateNode.passiveEffectDuration
			end
			v5 = v18
		end
		Sibling = Sibling.sibling
	end
end

function Data.commitPassiveMountEffectsOnFibers(p14, PassiveMountFibers)
	-- upvalues: Dev (copy), SetCurrentFiberFunction (copy), InvokeGuardedCallbackFunction (copy), CommitPassiveMountFunction (copy), HasCaughtErrorFunction (copy), ClearCaughtErrorFunction (copy), Module (copy), ResetCurrentFiberFunction (copy), Yolo (copy), DescribeError (copy)
	for i = 1, #PassiveMountFibers do
		local PassiveMountFiber = PassiveMountFibers[i]
		
		if Dev then
			SetCurrentFiberFunction(PassiveMountFiber)
			InvokeGuardedCallbackFunction(nil, CommitPassiveMountFunction, nil, p14, PassiveMountFiber)
			
			if HasCaughtErrorFunction() then
				Module.captureCommitPhaseError(PassiveMountFiber, PassiveMountFiber.return_, (ClearCaughtErrorFunction()))
			end
			ResetCurrentFiberFunction()
		else
			local v20 = nil
			local Success = nil
			
			if Yolo then
				Success = true
				CommitPassiveMountFunction(p14, PassiveMountFiber)
			else
				Success, v265 = xpcall(CommitPassiveMountFunction, DescribeError, p14, PassiveMountFiber)
			end
			if not Success then
				Module.captureCommitPhaseError(PassiveMountFiber, PassiveMountFiber.return_, v20)
			end
		end
	end
end

local function flushPassiveUnmountEffects(Current)
	-- upvalues: Data (copy), EnableNewTreeCleanupPath (copy), DeletedTreeCleanUpLevel (copy), ReactFiberFlagsModule (copy), flushPassiveUnmountEffects (copy), SetCurrentFiberFunction (copy), CommitPassiveUnmountFunction (copy), ResetCurrentFiberFunction (copy)
	local Sibling = Current
	while Sibling ~= nil do
		local Deletions = Sibling.deletions
		
		if Deletions ~= nil then
			for i = 1, #Deletions do
				local Deletion = Deletions[i]
				Data.flushPassiveUnmountEffectsInsideOfDeletedTree(Deletion, Sibling)
				
				if not (EnableNewTreeCleanupPath and DeletedTreeCleanUpLevel >= 2) then
					Data.detachFiberAfterEffects(Deletion)
				end
			end
			if EnableNewTreeCleanupPath and DeletedTreeCleanUpLevel >= 1 then
				local Alternate = Sibling.alternate
				
				if Alternate ~= nil then
					local Child1 = Alternate.child
					
					if Child1 ~= nil then
						Alternate.child = nil
						repeat
							local Sibling1 = Child1.sibling
							Child1.sibling = nil
							Child1 = Sibling1
						until Child1 == nil
					end
				end
			end
		end
		local Child = Sibling.child
		
		if Child ~= nil and bit32.band(Sibling.subtreeFlags, ReactFiberFlagsModule.PassiveMask) ~= ReactFiberFlagsModule.NoFlags then
			flushPassiveUnmountEffects(Child)
		end
		if bit32.band(Sibling.flags, ReactFiberFlagsModule.Passive) ~= ReactFiberFlagsModule.NoFlags then
			SetCurrentFiberFunction(Sibling)
			CommitPassiveUnmountFunction(Sibling)
			ResetCurrentFiberFunction()
		end
		Sibling = Sibling.sibling
	end
end

function Data.flushPassiveUnmountEffectsCollecting(Child, List)
	-- upvalues: Data (copy), EnableNewTreeCleanupPath (copy), DeletedTreeCleanUpLevel (copy), ReactFiberFlagsModule (copy), SetCurrentFiberFunction (copy), CommitPassiveUnmountFunction (copy), ResetCurrentFiberFunction (copy)
	local Sibling = Child
	while Sibling ~= nil do
		local Deletions = Sibling.deletions
		
		if Deletions ~= nil then
			for i = 1, #Deletions do
				local Deletion = Deletions[i]
				Data.flushPassiveUnmountEffectsInsideOfDeletedTree(Deletion, Sibling)
				
				if not (EnableNewTreeCleanupPath and DeletedTreeCleanUpLevel >= 2) then
					Data.detachFiberAfterEffects(Deletion)
				end
			end
			if EnableNewTreeCleanupPath and DeletedTreeCleanUpLevel >= 1 then
				local Alternate = Sibling.alternate
				
				if Alternate ~= nil then
					local Child2 = Alternate.child
					
					if Child2 ~= nil then
						Alternate.child = nil
						repeat
							local Sibling1 = Child2.sibling
							Child2.sibling = nil
							Child2 = Sibling1
						until Child2 == nil
					end
				end
			end
		end
		local Child1 = Sibling.child
		
		if Child1 ~= nil and bit32.band(Sibling.subtreeFlags, ReactFiberFlagsModule.PassiveMask) ~= ReactFiberFlagsModule.NoFlags then
			Data.flushPassiveUnmountEffectsCollecting(Child1, List)
		end
		if bit32.band(Sibling.flags, ReactFiberFlagsModule.Passive) ~= ReactFiberFlagsModule.NoFlags then
			table.insert(List, Sibling)
			SetCurrentFiberFunction(Sibling)
			CommitPassiveUnmountFunction(Sibling)
			ResetCurrentFiberFunction()
		end
		Sibling = Sibling.sibling
	end
end

function Data.flushPassiveUnmountEffectsInsideOfDeletedTree(Child, Sibling)
	-- upvalues: ReactFiberFlagsModule (copy), EnableNewTreeCleanupPath (copy), DeletedTreeCleanUpLevel (copy), Data (copy), SetCurrentFiberFunction (copy), CommitPassiveUnmountInsideDeletedTreeFunction (copy), ResetCurrentFiberFunction (copy)
	if bit32.band(Child.subtreeFlags, ReactFiberFlagsModule.PassiveStatic) ~= ReactFiberFlagsModule.NoFlags or EnableNewTreeCleanupPath and DeletedTreeCleanUpLevel >= 2 then
		local Child1 = Child.child
		while Child1 ~= nil do
			local Sibling1 = Child1.sibling
			Data.flushPassiveUnmountEffectsInsideOfDeletedTree(Child1, Sibling)
			Child1 = Sibling1
		end
	end
	if bit32.band(Child.flags, ReactFiberFlagsModule.PassiveStatic) ~= ReactFiberFlagsModule.NoFlags then
		SetCurrentFiberFunction(Child)
		CommitPassiveUnmountInsideDeletedTreeFunction(Child, Sibling)
		ResetCurrentFiberFunction()
	end
	if EnableNewTreeCleanupPath and DeletedTreeCleanUpLevel >= 2 then
		Data.detachFiberAfterEffects(Child)
	end
end

v17 = function(): boolean
	-- upvalues: v7 (ref), NoLanes4 (ref), ReactFiberLaneModule (copy), InvariantFunction (copy), Bits (ref), Dev (copy), EnableDebugTracing (copy), DebugTracingModule (copy), EnableSchedulingProfiler (copy), SchedulingProfilerModule (copy), Data (copy), ReactFeatureFlags (copy), flushPassiveUnmountEffects (copy), v107 (ref), EnableDoubleInvokingEffects (copy), FlushSyncCallbackQueueFunction (copy), Count1 (ref)
	if v7 == nil then
		return false
	end
	local v21 = v7
	local NoLanes = NoLanes4
	v7 = nil
	NoLanes4 = ReactFiberLaneModule.NoLanes
	InvariantFunction(bit32.band(Bits, 48) == 0, "Cannot flush passive effects while already rendering.")
	
	if Dev and EnableDebugTracing then
		DebugTracingModule.logPassiveEffectsStarted(NoLanes)
	end
	if EnableSchedulingProfiler then
		SchedulingProfilerModule.markPassiveEffectsStarted(NoLanes)
	end
	local Bits1: number = Bits
	Bits = bit32.bor(Bits, 32)
	local PushInteractionsResult = Data.pushInteractions(v21)
	
	if ReactFeatureFlags.enableCommitTraversalTrims then
		if ReactFeatureFlags.enableProfilerTimer and ReactFeatureFlags.enableProfilerCommitHooks then
			flushPassiveUnmountEffects(v21.current)
			v107(v21, v21.current)
		else
			local PassiveMountFibers = Data.passiveMountFibers or {}
			Data.passiveMountFibers = nil
			Data.flushPassiveUnmountEffectsCollecting(v21.current, PassiveMountFibers)
			Data.commitPassiveMountEffectsOnFibers(v21, PassiveMountFibers)
			table.clear(PassiveMountFibers)
			Data.passiveMountFibers = PassiveMountFibers
		end
	else
		flushPassiveUnmountEffects(v21.current)
		v107(v21, v21.current)
	end
	if Dev and EnableDebugTracing then
		DebugTracingModule.logPassiveEffectsStopped()
	end
	if EnableSchedulingProfiler then
		SchedulingProfilerModule.markPassiveEffectsStopped(v21)
	end
	if Dev and EnableDoubleInvokingEffects then
		commitDoubleInvokeEffectsInDEV(v21.current, true)
	end
	if ReactFeatureFlags.enableSchedulerTracing then
		Data.popInteractions(PushInteractionsResult)
		Data.finishPendingInteractions(v21, NoLanes)
	end
	Bits = Bits1
	FlushSyncCallbackQueueFunction()
	
	if v7 == nil then
		Count1 = 0
	else
		Count1 += 1
	end
	return true
end

function Module.isAlreadyFailedLegacyErrorBoundary(StateNode)
	-- upvalues: NewResult (ref)
	return NewResult ~= nil and NewResult:has(StateNode)
end

function Module.markLegacyErrorBoundaryAsFailed(p15)
	-- upvalues: NewResult (ref), Set (copy)
	if NewResult == nil then
		NewResult = Set.new({ p15 })
	else
		NewResult:add(p15)
	end
end

function Module.onUncaughtError(p15)
	-- upvalues: Flag (ref), v6 (ref)
	if not Flag then
		Flag = true
		v6 = p15
	end
end

Callback1 = function(FinishedWork, FinishedWork1, p15)
	-- upvalues: CreateCapturedValueFunction (copy), CreateRootErrorUpdateFunction (copy), SyncLane (copy), Module (copy), EnqueueUpdateFunction (copy), Data (copy), MarkRootUpdatedFunction (copy), Callback (ref)
	EnqueueUpdateFunction(FinishedWork, (CreateRootErrorUpdateFunction(FinishedWork, CreateCapturedValueFunction(p15, FinishedWork1), SyncLane, Module.onUncaughtError)))
	local RequestEventTimeResult = Module.requestEventTime()
	local MarkUpdateLaneFromFiberToRootResult = Data.markUpdateLaneFromFiberToRoot(FinishedWork, SyncLane)
	
	if MarkUpdateLaneFromFiberToRootResult ~= nil then
		MarkRootUpdatedFunction(MarkUpdateLaneFromFiberToRootResult, SyncLane, RequestEventTimeResult)
		Callback(MarkUpdateLaneFromFiberToRootResult, RequestEventTimeResult)
		Data.schedulePendingInteractions(MarkUpdateLaneFromFiberToRootResult, SyncLane)
	end
end

function Module.captureCommitPhaseError(Sibling, Return, p15)
	-- upvalues: ReactWorkTagsModule (copy), Callback1 (ref), SkipUnmountedBoundaries (copy), Module (copy), CreateCapturedValueFunction (copy), CreateClassErrorUpdateFunction (copy), SyncLane (copy), EnqueueUpdateFunction (copy), Data (copy), MarkRootUpdatedFunction (copy), Callback (ref)
	if Sibling.tag == ReactWorkTagsModule.HostRoot then
		Callback1(Sibling, Sibling, p15)
		
		return
	end
	local Return1 = if SkipUnmountedBoundaries then Return else Sibling.return_
	while Return1 ~= nil do
		if Return1.tag == ReactWorkTagsModule.HostRoot then
			Callback1(Return1, Sibling, p15)
			break
		end
		if Return1.tag == ReactWorkTagsModule.ClassComponent then
			local StateNode = Return1.stateNode
			
			if typeof(Return1.type.getDerivedStateFromError) == "function" or typeof(StateNode.componentDidCatch) == "function" and not Module.isAlreadyFailedLegacyErrorBoundary(StateNode) then
				EnqueueUpdateFunction(Return1, (CreateClassErrorUpdateFunction(Return1, CreateCapturedValueFunction(p15, Sibling), SyncLane)))
				local RequestEventTimeResult = Module.requestEventTime()
				local MarkUpdateLaneFromFiberToRootResult = Data.markUpdateLaneFromFiberToRoot(Return1, SyncLane)
				
				if MarkUpdateLaneFromFiberToRootResult ~= nil then
					MarkRootUpdatedFunction(MarkUpdateLaneFromFiberToRootResult, SyncLane, RequestEventTimeResult)
					Callback(MarkUpdateLaneFromFiberToRootResult, RequestEventTimeResult)
					Data.schedulePendingInteractions(MarkUpdateLaneFromFiberToRootResult, SyncLane)
				end
				break
			end
		end
		Return1 = Return1.return_
	end
end

function Module.pingSuspendedRoot(p16, Key, p17)
	-- upvalues: Module (copy), MarkRootPingedFunction (copy), v1 (ref), IsSubsetOfLanesFunction (copy), NoLanes (ref), A (ref), IncludesOnlyRetriesFunction (copy), NowFunction (copy), v4 (ref), Data (copy), ReactFiberLaneModule (copy), NoLanes3 (ref), MergeLanesFunction (copy), Callback (ref)
	local PingCache = p16.pingCache
	
	if PingCache ~= nil then
		PingCache[Key] = nil
	end
	local RequestEventTimeResult = Module.requestEventTime()
	MarkRootPingedFunction(p16, p17, RequestEventTimeResult)
	
	if v1 == p16 and IsSubsetOfLanesFunction(NoLanes, p17) then
		if A == 4 or A == 3 and IncludesOnlyRetriesFunction(NoLanes) and NowFunction() - v4 < 500 then
			Data.prepareFreshStack(p16, ReactFiberLaneModule.NoLanes)
		else
			NoLanes3 = MergeLanesFunction(NoLanes3, p17)
		end
	end
	Callback(p16, RequestEventTimeResult)
	Data.schedulePendingInteractions(p16, p17)
end

function retryTimedOutBoundary(p16, NoLane)
	-- upvalues: ReactFiberLaneModule (copy), Module (copy), Data (copy), MarkRootUpdatedFunction (copy), Callback (ref)
	if NoLane == ReactFiberLaneModule.NoLane then
		NoLane = requestRetryLane(p16)
	end
	local RequestEventTimeResult = Module.requestEventTime()
	local MarkUpdateLaneFromFiberToRootResult = Data.markUpdateLaneFromFiberToRoot(p16, NoLane)
	
	if MarkUpdateLaneFromFiberToRootResult ~= nil then
		MarkRootUpdatedFunction(MarkUpdateLaneFromFiberToRootResult, NoLane, RequestEventTimeResult)
		Callback(MarkUpdateLaneFromFiberToRootResult, RequestEventTimeResult)
		Data.schedulePendingInteractions(MarkUpdateLaneFromFiberToRootResult, NoLane)
	end
end

function Module.resolveRetryWakeable(p16, p17)
	-- upvalues: ReactFiberLaneModule (copy)
	local NoLane = ReactFiberLaneModule.NoLane
	local StateNode = p16.stateNode
	
	if StateNode ~= nil then
		StateNode:delete(p17)
	end
	retryTimedOutBoundary(p16, NoLane)
end

function jnd(A: number): number
	return if A < 120 then 120 elseif A < 480 then 480 elseif A < 1080 then 1080 elseif A < 1920 then 1920 elseif A < 3000 then 3000 elseif A < 4320 then 4320 else math.ceil(A / 1960) * 1960
end

function Data.checkForNestedUpdates()
	-- upvalues: Count (ref), v8 (ref), InvariantFunction (copy), Dev (copy), Count1 (ref), Console (copy)
	if Count > 50 then
		Count = 0
		v8 = nil
		InvariantFunction(false, "Maximum update depth exceeded. This can happen when a component repeatedly calls setState inside componentWillUpdate or componentDidUpdate. React limits the number of nested updates to prevent infinite loops.")
	end
	if Dev and Count1 > 50 then
		Count1 = 0
		Console.error("Maximum update depth exceeded. This can happen when a component calls setState inside useEffect, but useEffect either doesn't have a dependency array, or one of the dependencies changes on every render.")
	end
end

function flushRenderPhaseStrictModeWarningsInDEV()
	-- upvalues: Dev (copy), ReactStrictModeWarningsNewModule (copy), ReactFeatureFlags (copy)
	if Dev then
		ReactStrictModeWarningsNewModule.flushLegacyContextWarning()
		
		if ReactFeatureFlags.warnAboutDeprecatedLifecycles then
			ReactStrictModeWarningsNewModule.flushPendingUnsafeLifecycleWarnings()
		end
	end
end

function commitDoubleInvokeEffectsInDEV(p16, p17)
	-- upvalues: Dev (copy), EnableDoubleInvokingEffects (copy), SetCurrentFiberFunction (copy), ReactFiberFlagsModule (copy), InvokeLayoutEffectUnmountInDEV (copy), InvokePassiveEffectUnmountInDEV (copy), InvokeLayoutEffectMountInDEV (copy), InvokePassiveEffectMountInDEV (copy), ResetCurrentFiberFunction (copy)
	if Dev and EnableDoubleInvokingEffects then
		SetCurrentFiberFunction(p16)
		invokeEffectsInDev(p16, ReactFiberFlagsModule.MountLayoutDev, InvokeLayoutEffectUnmountInDEV)
		
		if p17 then
			invokeEffectsInDev(p16, ReactFiberFlagsModule.MountPassiveDev, InvokePassiveEffectUnmountInDEV)
		end
		invokeEffectsInDev(p16, ReactFiberFlagsModule.MountLayoutDev, InvokeLayoutEffectMountInDEV)
		
		if p17 then
			invokeEffectsInDev(p16, ReactFiberFlagsModule.MountPassiveDev, InvokePassiveEffectMountInDEV)
		end
		ResetCurrentFiberFunction()
	end
end

function invokeEffectsInDev(Sibling, Mask: number, Callback: (any) -> ())
	-- upvalues: Dev (copy), EnableDoubleInvokingEffects (copy), ReactFiberFlagsModule (copy)
	if Dev and EnableDoubleInvokingEffects then
		local Sibling1 = Sibling
		while Sibling1 ~= nil do
			if Sibling1.child ~= nil and bit32.band(Sibling1.subtreeFlags, Mask) ~= ReactFiberFlagsModule.NoFlags then
				invokeEffectsInDev(Sibling1.child, Mask, Callback)
			end
			if bit32.band(Sibling1.flags, Mask) ~= ReactFiberFlagsModule.NoFlags then
				Callback(Sibling1)
			end
			Sibling1 = Sibling1.sibling
		end
	end
end

local Map = nil

function Data.warnAboutUpdateOnNotYetMountedFiberInDEV(p16)
	-- upvalues: Dev (copy), Bits (ref), ReactTypeOfModeModule (copy), ReactWorkTagsModule (copy), GetComponentNameFunction (copy), Map (ref), ReactCurrentFiberModule (copy), SetCurrentFiberFunction (copy), Console (copy), ResetCurrentFiberFunction (copy)
	if Dev then
		if bit32.band(Bits, 16) ~= 0 then return end
		if bit32.band(p16.mode, (bit32.bor(ReactTypeOfModeModule.BlockingMode, ReactTypeOfModeModule.ConcurrentMode))) == 0 then return end
		local Tag = p16.tag
		
		if Tag ~= ReactWorkTagsModule.IndeterminateComponent and Tag ~= ReactWorkTagsModule.HostRoot and Tag ~= ReactWorkTagsModule.ClassComponent and Tag ~= ReactWorkTagsModule.FunctionComponent and Tag ~= ReactWorkTagsModule.ForwardRef and Tag ~= ReactWorkTagsModule.MemoComponent and Tag ~= ReactWorkTagsModule.SimpleMemoComponent and Tag ~= ReactWorkTagsModule.Block then return end
		local ComponentName = GetComponentNameFunction(p16.type) or "ReactComponent"
		
		if Map == nil then
			Map = { [ComponentName] = true }
		else
			if Map[ComponentName] then return end
			Map[ComponentName] = true
		end
		local Current = ReactCurrentFiberModule.current
		local Success, Result = pcall(function()
			-- upvalues: SetCurrentFiberFunction (upval), p16 (copy), Console (upval)
			SetCurrentFiberFunction(p16)
			Console.error("Can't perform a React state update on a component that hasn't mounted yet. This indicates that you have a side-effect in your render function that asynchronously later calls tries to update the component. Move this work to useEffect instead.")
		end)
		
		if Current then
			SetCurrentFiberFunction(p16)
		else
			ResetCurrentFiberFunction()
		end
		if not Success then
			error(Result)
		end
	end
end

if Dev and ReactFeatureFlags.replayFailedUnitOfWorkWithInvokeGuardedCallback then
	function Data.beginWork(Alternate, p16, SubtreeRenderLanes)
		-- upvalues: ReactFiberNewModule (copy), BeginWork (copy), DescribeError (copy), ResetContextDependenciesFunction (copy), Config (copy), ReactFiberHooksNewModule (ref), UnwindInterruptedWorkFunction (copy), ReactFeatureFlags (copy), ReactTypeOfModeModule (copy), ReactProfilerTimerNewModule (copy), InvokeGuardedCallbackFunction (copy), HasCaughtErrorFunction (copy), ClearCaughtErrorFunction (copy)
		local AssignFiberPropertiesInDEVResult = ReactFiberNewModule.assignFiberPropertiesInDEV(nil, p16)
		local Success, Result = xpcall(BeginWork, DescribeError, Alternate, p16, SubtreeRenderLanes)
		
		if not Success then
			if Result ~= nil and typeof(Result) == "table" and typeof(Result.andThen) == "function" then
				error(Result)
			end
			ResetContextDependenciesFunction()
			
			if not Config.resetHooksAfterThrowRef then
				ReactFiberHooksNewModule = require(script.Parent["ReactFiberHooks.new"])
				Config.resetHooksAfterThrowRef = ReactFiberHooksNewModule.resetHooksAfterThrow
				Config.ContextOnlyDispatcherRef = ReactFiberHooksNewModule.ContextOnlyDispatcher
				Config.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = ReactFiberHooksNewModule.getIsUpdatingOpaqueValueInRenderPhaseInDEV
			end
			local _ = Config.resetHooksAfterThrowRef()
			UnwindInterruptedWorkFunction(p16)
			ReactFiberNewModule.assignFiberPropertiesInDEV(p16, AssignFiberPropertiesInDEVResult)
			
			if ReactFeatureFlags.enableProfilerTimer and bit32.band(p16.mode, ReactTypeOfModeModule.ProfileMode) ~= 0 then
				ReactProfilerTimerNewModule.startProfilerTimer(p16)
			end
			InvokeGuardedCallbackFunction(nil, BeginWork, nil, Alternate, p16, SubtreeRenderLanes)
			
			if HasCaughtErrorFunction() then
				error((ClearCaughtErrorFunction()))
				
				return Result
			end
			error(Result)
		end
		return Result
	end
else
	Data.beginWork = BeginWork
end
local Flag3 = false
local T = if Dev then {} else nil

function Data.warnAboutRenderPhaseUpdatesInDEV(p16)
	-- upvalues: Dev (copy), ReactCurrentFiberModule (copy), Bits (ref), Config (copy), ReactFiberHooksNewModule (ref), ReactWorkTagsModule (copy), WorkInProgress (ref), GetComponentNameFunction (copy), T (ref), Console (copy), Flag3 (ref)
	if Dev and ReactCurrentFiberModule.isRendering and bit32.band(Bits, 16) ~= 0 then
		if not Config.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef then
			ReactFiberHooksNewModule = require(script.Parent["ReactFiberHooks.new"])
			Config.resetHooksAfterThrowRef = ReactFiberHooksNewModule.resetHooksAfterThrow
			Config.ContextOnlyDispatcherRef = ReactFiberHooksNewModule.ContextOnlyDispatcher
			Config.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef = ReactFiberHooksNewModule.getIsUpdatingOpaqueValueInRenderPhaseInDEV
		end
		if not Config.getIsUpdatingOpaqueValueInRenderPhaseInDEVRef() then
			if p16.tag == ReactWorkTagsModule.FunctionComponent or p16.tag == ReactWorkTagsModule.ForwardRef or p16.tag == ReactWorkTagsModule.SimpleMemoComponent then
				local ComponentName = WorkInProgress and GetComponentNameFunction(WorkInProgress.type) or "Unknown"
				
				if T[ComponentName] == nil then
					T[ComponentName] = true
					Console.error("Cannot update a component (`%s`) while rendering a different component (`%s`). To locate the bad setState() call inside `%s`, follow the stack trace as described in https://reactjs.org/link/setstate-in-render", GetComponentNameFunction(p16.type) or "Unknown", ComponentName, ComponentName)
				end
			elseif p16.tag == ReactWorkTagsModule.ClassComponent and not Flag3 then
				Console.error("Cannot update during an existing state transition (such as within `render`). Render methods should be a pure function of props and state.")
				Flag3 = true
			end
		end
	end
end

Module.IsThisRendererActing = { current = false }

function Module.warnIfNotScopedWithMatchingAct(p16)
	-- upvalues: Dev (copy), ReactFiberHostConfigModule (copy), IsSomeRendererActing (copy), Module (copy), ReactCurrentFiberModule (copy), SetCurrentFiberFunction (copy), Console (copy), ResetCurrentFiberFunction (copy)
	if Dev and ReactFiberHostConfigModule.warnsIfNotActing == true and IsSomeRendererActing.current == true and Module.IsThisRendererActing.current ~= true then
		local Current = ReactCurrentFiberModule.current
		local Success, Result = pcall(function()
			-- upvalues: SetCurrentFiberFunction (upval), p16 (copy), Console (upval)
			SetCurrentFiberFunction(p16)
			Console.error("It looks like you're using the wrong act() around your test interactions.\nBe sure to use the matching version of act() corresponding to your renderer:\n\n-- for react-roblox:\nlocal React = require(Packages.React)\n-- ...\nReact.TestUtils.act(function() ... end)\n\n-- for react-test-renderer:\nlocal TestRenderer = require(Packages.ReactTestRenderer)\n-- ...\nTestRenderer.act(function() ... end)")
		end)
		
		if Current then
			SetCurrentFiberFunction(p16)
		else
			ResetCurrentFiberFunction()
		end
		if not Success then
			error(Result)
		end
	end
end

function Module.warnIfNotCurrentlyActingEffectsInDEV(p16)
	-- upvalues: Dev (copy), ReactFiberHostConfigModule (copy), ReactTypeOfModeModule (copy), IsSomeRendererActing (copy), Module (copy), Console (copy), GetComponentNameFunction (copy)
	if Dev and ReactFiberHostConfigModule.warnsIfNotActing == true and bit32.band(p16.mode, ReactTypeOfModeModule.StrictMode) ~= ReactTypeOfModeModule.NoMode and IsSomeRendererActing.current == false and Module.IsThisRendererActing.current == false then
		Console.error("An update to %s ran an effect, but was not wrapped in act(...).\n\nWhen testing, code that causes React state updates should be wrapped into act(...):\n\nact(function()\n  --[[ fire events that update state ]]\nend)\n--[[ assert on the output ]]\n\nThis ensures that you're testing the behavior the user would see in the real client. Learn more at https://reactjs.org/link/wrap-tests-with-act", GetComponentNameFunction(p16.type))
	end
end

function Module.warnIfNotCurrentlyActingUpdatesInDEV(p16)
	-- upvalues: Dev (copy), ReactFiberHostConfigModule (copy), Bits (ref), IsSomeRendererActing (copy), Module (copy), Current (copy), SetCurrentFiberFunction (copy), Console (copy), GetComponentNameFunction (copy), ResetCurrentFiberFunction (copy)
	if Dev and ReactFiberHostConfigModule.warnsIfNotActing == true and Bits == 0 and IsSomeRendererActing.current == false and Module.IsThisRendererActing.current == false then
		local Success, Result = pcall(function()
			-- upvalues: SetCurrentFiberFunction (upval), p16 (copy), Console (upval), GetComponentNameFunction (upval)
			SetCurrentFiberFunction(p16)
			Console.error("An update to %s inside a test was not wrapped in act(...).\n\nWhen testing, code that causes React state updates should be wrapped into act(...):\n\nact(function()\n  --[[ fire events that update state ]]\nend)\n--[[ assert on the output ]]\n\nThis ensures that you're testing the behavior the user would see in the client application. Learn more at https://reactjs.org/link/wrap-tests-with-act", GetComponentNameFunction(p16.type))
		end)
		
		if Current then
			SetCurrentFiberFunction(p16)
		else
			ResetCurrentFiberFunction()
		end
		if Success then
			return Result
		end
	end
end

local Enabled = false

function Module.warnIfUnmockedScheduler(p16)
	-- upvalues: Dev (copy), Enabled (ref), SchedulerModule (copy), ReactTypeOfModeModule (copy), Console (copy), ReactFeatureFlags (copy)
	if Dev and Enabled == false and SchedulerModule.unstable_flushAllWithoutAsserting == nil then
		if bit32.band(p16.mode, ReactTypeOfModeModule.BlockingMode) ~= 0 or bit32.band(p16.mode, ReactTypeOfModeModule.ConcurrentMode) ~= 0 then
			Enabled = true
			Console.error("In Concurrent or Sync modes, the 'scheduler' module needs to be mocked to guarantee consistent behaviour across tests and client application. For example, with Jest: \njest.mock('scheduler', function() return require(Packages.Scheduler).unstable_mock end)\n\nFor more info, visit https://reactjs.org/link/mock-scheduler")
			
			return
		end
		if ReactFeatureFlags.warnAboutUnmockedScheduler == true then
			Enabled = true
			Console.error("Starting from React v18, the 'scheduler' module will need to be mocked to guarantee consistent behaviour across tests and client applications. For example, with Jest: \njest.mock('scheduler', function() return require(Packages.Scheduler).unstable_mock end)\n\nFor more info, visit https://reactjs.org/link/mock-scheduler")
		end
	end
end

function computeThreadID(p16, Scale: number): number
	return Scale * 1000 + p16.interactionThreadID
end

function Module.markSpawnedWork(p16)
	-- upvalues: ReactFeatureFlags (copy), List (ref)
	if not ReactFeatureFlags.enableSchedulerTracing then return end
	if List == nil then
		List = { p16 }
	else
		table.insert(List, p16)
	end
end

function scheduleInteractions(p16, p17, List)
	-- upvalues: ReactFeatureFlags (copy), Set (copy), SubscriberRef (copy)
	if not ReactFeatureFlags.enableSchedulerTracing then return end
	if List.size > 0 then
		local PendingInteractionMap = p16.pendingInteractionMap
		local GetResult = PendingInteractionMap:get(p17)
		
		if GetResult == nil then
			PendingInteractionMap:set(p17, Set.new(List))
			
			for _, Value in List do
				Value.__count += 1
			end
		else
			List:forEach(function(p18)
				-- upvalues: GetResult (copy)
				if not GetResult:has(p18) then
					p18.__count += 1
				end
				GetResult:add(p18)
			end)
		end
		local Current = SubscriberRef.current
		
		if Current ~= nil then
			Current.onWorkScheduled(List, (computeThreadID(p16, p17)))
		end
	end
end

function Data.schedulePendingInteractions(MarkUpdateLaneFromFiberToRootResult, SyncLane)
	-- upvalues: ReactFeatureFlags (copy), InteractionsRef (copy)
	if ReactFeatureFlags.enableSchedulerTracing then
		scheduleInteractions(MarkUpdateLaneFromFiberToRootResult, SyncLane, InteractionsRef.current)
	end
end

function Data.startWorkOnPendingInteractions(p18, SubtreeRenderLanes)
	-- upvalues: ReactFeatureFlags (copy), Set (copy), IncludesSomeLaneFunction (copy), SubscriberRef (copy), DescribeError (copy), ScheduleCallbackFunction (copy), ImmediatePriority (copy)
	if not ReactFeatureFlags.enableSchedulerTracing then return end
	local NewSet = Set.new()
	p18.pendingInteractionMap:forEach(function(p19, p20)
		-- upvalues: IncludesSomeLaneFunction (upval), SubtreeRenderLanes (copy), NewSet (copy)
		if IncludesSomeLaneFunction(SubtreeRenderLanes, p20) then
			p19:forEach(function(p21)
				-- upvalues: NewSet (upval)
				NewSet:add(p21)
			end)
		end
	end)
	p18.memoizedInteractions = NewSet
	
	if NewSet.size > 0 then
		local Current = SubscriberRef.current
		
		if Current ~= nil then
			local Success, Result = xpcall(Current.onWorkStarted, DescribeError, NewSet, (computeThreadID(p18, SubtreeRenderLanes)))
			
			if not Success then
				ScheduleCallbackFunction(ImmediatePriority, function()
					-- upvalues: Result (copy)
					error(Result)
				end)
			end
		end
	end
end

function Data.finishPendingInteractions(p18, FinishedLanes)
	-- upvalues: ReactFeatureFlags (copy), SubscriberRef (copy), DescribeError (copy), IncludesSomeLaneFunction (copy), ScheduleCallbackFunction (copy), ImmediatePriority (copy)
	if not ReactFeatureFlags.enableSchedulerTracing then return end
	local PendingLanes = p18.pendingLanes
	local Current = nil
	local Enabled = true
	local v21 = nil
	
	if Current ~= nil and p18.memoizedInteractions.size > 0 then
		Current = SubscriberRef.current
		Enabled, v326 = xpcall(Current.onWorkStopped, DescribeError, p18.memoizedInteractions, (computeThreadID(p18, FinishedLanes)))
	end
	local PendingInteractionMap = p18.pendingInteractionMap
	PendingInteractionMap:forEach(function(p19, p20)
		-- upvalues: IncludesSomeLaneFunction (upval), PendingLanes (copy), PendingInteractionMap (copy), Current (ref), DescribeError (upval), ScheduleCallbackFunction (upval), ImmediatePriority (upval)
		if not IncludesSomeLaneFunction(PendingLanes, p20) then
			PendingInteractionMap:delete(p20)
			p19:forEach(function(p21)
				-- upvalues: Current (upval), DescribeError (upval), ScheduleCallbackFunction (upval), ImmediatePriority (upval)
				p21.__count -= 1
				
				if Current ~= nil and p21.__count == 0 then
					local Success, Result = xpcall(Current.onInteractionScheduledWorkCompleted, DescribeError, p21)
					
					if not Success then
						ScheduleCallbackFunction(ImmediatePriority, function()
							-- upvalues: Result (copy)
							error(Result)
						end)
					end
				end
			end)
		end
	end)
	
	if not Enabled then
		ScheduleCallbackFunction(ImmediatePriority, function()
			-- upvalues: v21 (ref)
			error(v21)
		end)
	end
end

local Flag4 = false
local Flag5 = false
local UnstableFlushAllWithoutAsserting = SchedulerModule.unstable_flushAllWithoutAsserting
local IsFunction = typeof(UnstableFlushAllWithoutAsserting) == "function"

local function flushActWork()
	-- upvalues: UnstableFlushAllWithoutAsserting (copy), Flag4 (ref), DescribeError (copy), Module (copy)
	if UnstableFlushAllWithoutAsserting == nil then
		local Flag: boolean = Flag4
		Flag4 = true
		local Success1, Result1 = xpcall(function(): boolean
			-- upvalues: Module (upval)
			local Flag = false
			while Module.flushPassiveEffects() do
				Flag = true
			end
			return Flag
		end, DescribeError)
		Flag4 = Flag
		
		if Success1 then
			return Result1
		else
			error(Result1)
		end
	else
		local Flag: boolean = Flag4
		Flag4 = true
		local Success, Result = xpcall(UnstableFlushAllWithoutAsserting, DescribeError)
		Flag4 = Flag
		
		if Success then
			return Result
		else
			error(Result)
		end
	end
end

local function flushWorkAndMicroTasks(Callback: (any) -> ())
	-- upvalues: flushActWork (copy), DescribeError (copy), EnqueueTask (copy), flushWorkAndMicroTasks (copy)
	local Success, Result = xpcall(flushActWork, DescribeError)
	
	if Success then
		Success, Result = xpcall(EnqueueTask, DescribeError, function()
			-- upvalues: flushActWork (upval), flushWorkAndMicroTasks (upval), Callback (copy)
			if flushActWork() then
				flushWorkAndMicroTasks(Callback)
			else
				Callback()
			end
		end)
	end
	if not Success then
		Callback(Result)
	end
end

function Module.act(p18)
	-- upvalues: Dev (copy), ReactGlobalsModule (copy), Enabled1 (ref), Console (copy), Count2 (ref), IsSomeRendererActing (copy), Module (copy), Flag5 (ref), DescribeError (copy), PromiseModule (copy), IsFunction (copy), flushWorkAndMicroTasks (copy), flushActWork (copy)
	if not Dev and not ReactGlobalsModule.__ROACT_17_MOCK_SCHEDULER__ and Enabled1 == false then
		Enabled1 = true
		Console.error("act(...) is not supported in production builds of React, and might not behave as expected.")
	end
	local Count: number = Count2
	Count2 += 1
	local Current = IsSomeRendererActing.current
	local Current1 = Module.IsThisRendererActing.current
	local Flag: boolean = Flag5
	IsSomeRendererActing.current = true
	Module.IsThisRendererActing.current = true
	Flag5 = true
	
	local function onDone() --[[ Line: 4338 | Recovered 6 calls inlined by the compiler ]]
		-- upvalues: Count2 (upval), IsSomeRendererActing (upval), Current (copy), Module (upval), Current1 (copy), Flag5 (upval), Flag (copy), Dev (upval), Count (copy), Console (upval)
		Count2 -= 1
		IsSomeRendererActing.current = Current
		Module.IsThisRendererActing.current = Current1
		Flag5 = Flag
		
		if Dev and Count < Count2 then
			Console.error("You seem to have overlapping act() calls, this is not supported. Be sure to await previous act() calls before making a new one. ")
		end
	end
	
	local Success, Result = xpcall(Module.batchedUpdates, DescribeError, p18)
	
	if not Success then
		onDone()
		error(Result)
	end
	if Result == nil or typeof(Result) ~= "table" or typeof(Result.andThen) ~= "function" then
		if Dev and Result ~= nil then
			Console.error("The callback passed to act(...) function must return nil, or a Promise. You returned %s", (tostring(Result)))
		end
		local Success1, Result1 = xpcall(function()
			-- upvalues: Count2 (upval), IsFunction (upval), Current (copy), flushActWork (upval), IsSomeRendererActing (upval), Module (upval), Current1 (copy), Flag5 (upval), Flag (copy), Dev (upval), Count (copy), Console (upval), onDone (copy)
			if Count2 == 1 and (IsFunction == false or Current == false) then
				flushActWork()
			end
			onDone()
		end, DescribeError)
		
		if not Success1 then
			onDone()
			error(Result1)
		end
		return {
			andThen = function(_, Callback: () -> (), _)
				-- upvalues: Dev (upval), Console (upval)
				if Dev then
					Console.error("Do not await the result of calling act(...) with sync logic, it is not a Promise.")
				end
				Callback()
			end
		}
	else
		local Enabled = false
		
		if Dev and typeof(PromiseModule) ~= nil then
			PromiseModule.resolve():andThen(function() end):andThen(function()
				-- upvalues: Enabled (ref), Console (upval)
				if Enabled == false then
					Console.error("You called act(Promise.new(function() --[[ ... ]] end)) without :await() or :expect(). This could lead to unexpected testing behaviour, interleaving multiple act calls and mixing their scopes. You should - act(function() Promise.new(function() --[[ ... ]] end):await() end);")
				end
			end)
		end
		return {
			andThen = function(_, Callback, Callback1)
				-- upvalues: Enabled (ref), Result (copy), Count2 (upval), IsFunction (upval), Current (copy), IsSomeRendererActing (upval), Module (upval), Current1 (copy), Flag5 (upval), Flag (copy), Dev (upval), Count (copy), Console (upval), flushWorkAndMicroTasks (upval), onDone (copy)
				Enabled = true
				
				return Result:andThen(function()
					-- upvalues: Count2 (upval), IsFunction (upval), Current (upval), IsSomeRendererActing (upval), Module (upval), Current1 (upval), Flag5 (upval), Flag (upval), Dev (upval), Count (upval), Console (upval), Callback (copy), flushWorkAndMicroTasks (upval), Callback1 (copy), onDone (upval)
					if Count2 > 1 or IsFunction == true and Current == true then
						onDone()
						Callback()
					else
						flushWorkAndMicroTasks(function(p19)
							-- upvalues: Count2 (upval), IsSomeRendererActing (upval), Current (upval), Module (upval), Current1 (upval), Flag5 (upval), Flag (upval), Dev (upval), Count (upval), Console (upval), Callback1 (upval), Callback (upval), onDone (upval)
							onDone()
							if p19 then
								Callback1(p19)
							else
								Callback()
							end
						end)
					end
				end, function(p19)
					-- upvalues: Count2 (upval), IsSomeRendererActing (upval), Current (upval), Module (upval), Current1 (upval), Flag5 (upval), Flag (upval), Dev (upval), Count (upval), Console (upval), Callback1 (copy), onDone (upval)
					onDone()
					Callback1(p19)
				end)
			end
		}
	end
end

function Data.detachFiberAfterEffects(Alternate)
	-- upvalues: EnableNewTreeCleanupPath (copy), Data (copy), DeletedTreeCleanUpLevel (copy), Dev (copy)
	if EnableNewTreeCleanupPath then
		local Alternate1 = Alternate.alternate
		
		if Alternate1 ~= nil then
			Alternate.alternate = nil
			Data.detachFiberAfterEffects(Alternate1)
		end
	end
	if EnableNewTreeCleanupPath and DeletedTreeCleanUpLevel >= 2 then
		Alternate.child = nil
		Alternate.deletions = nil
		Alternate.sibling = nil
		
		if Dev then
			Alternate._debugOwner = nil
		end
		if DeletedTreeCleanUpLevel >= 3 then
			Alternate.return_ = nil
			Alternate.dependencies = nil
			Alternate.memoizedProps = nil
			Alternate.memoizedState = nil
			Alternate.pendingProps = nil
			Alternate.stateNode = nil
			Alternate.updateQueue = nil
		end
	else
		Alternate.child = nil
		Alternate.deletions = nil
		Alternate.dependencies = nil
		Alternate.memoizedProps = nil
		Alternate.memoizedState = nil
		Alternate.pendingProps = nil
		Alternate.sibling = nil
		Alternate.stateNode = nil
		Alternate.updateQueue = nil
		
		if Dev then
			Alternate._debugOwner = nil
		end
	end
end

return Module