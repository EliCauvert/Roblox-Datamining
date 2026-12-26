-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 55.0ms ]]

local function unimplemented(Text) --[[ Line: 12 | Recovered 1 call inlined by the compiler ]]
	print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
	print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
	print("UNIMPLEMENTED ERROR: " .. Text)
	error("FIXME (roblox): " .. Text .. " is unimplemented")
end

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Error1 = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local Dev = ReactGlobalsModule.__DEV__
local CreateRefFunction = require(Parent.React).createRef
local CreateBindingFunction = require(Parent.React).createBinding
local Console = require(Parent.Shared).console
local MemoValues = require(Parent.Shared).MemoValues
local _ = require(Parent.Shared)
local _ = require(script.Parent.ReactInternalTypes)
local ReactFiberLaneModule = require(script.Parent.ReactFiberLane)
local ReactHookEffectTagsModule = require(script.Parent.ReactHookEffectTags)
local ReactSharedInternals = require(Parent.Shared).ReactSharedInternals
local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
local EnableDebugTracing = ReactFeatureFlags.enableDebugTracing
local EnableSchedulingProfiler = ReactFeatureFlags.enableSchedulingProfiler
local EnableNewReconciler = ReactFeatureFlags.enableNewReconciler
local EnableDoubleInvokingEffects = ReactFeatureFlags.enableDoubleInvokingEffects
local EnableAllocationTrims = ReactFeatureFlags.enableAllocationTrims
local EnableHookDoubleBuffering = ReactFeatureFlags.enableHookDoubleBuffering
local DebugTracingMode = require(script.Parent.ReactTypeOfMode).DebugTracingMode
local NoLane = ReactFiberLaneModule.NoLane
local NoLanes = ReactFiberLaneModule.NoLanes
local IsSubsetOfLanesFunction = ReactFiberLaneModule.isSubsetOfLanes
local MergeLanesFunction = ReactFiberLaneModule.mergeLanes
local RemoveLanesFunction = ReactFiberLaneModule.removeLanes
local MarkRootEntangledFunction = ReactFiberLaneModule.markRootEntangled
local MarkRootMutableReadFunction = ReactFiberLaneModule.markRootMutableRead
local ReadContextFunction = require(script.Parent["ReactFiberNewContext.new"]).readContext
local ReactFiberFlagsModule = require(script.Parent.ReactFiberFlags)
local Update = ReactFiberFlagsModule.Update
local Passive = ReactFiberFlagsModule.Passive
local PassiveStatic = ReactFiberFlagsModule.PassiveStatic
local MountLayoutDev = ReactFiberFlagsModule.MountLayoutDev
local MountPassiveDev = ReactFiberFlagsModule.MountPassiveDev
local HasEffect = ReactHookEffectTagsModule.HasEffect
local Layout = ReactHookEffectTagsModule.Layout
local Passive1 = ReactHookEffectTagsModule.Passive
local ReactFiberWorkLoopNewModule = require(script.Parent["ReactFiberWorkLoop.new"])
local WarnIfNotCurrentlyActingUpdatesInDEVFunction = ReactFiberWorkLoopNewModule.warnIfNotCurrentlyActingUpdatesInDEV
local ScheduleUpdateOnFiberFunction = ReactFiberWorkLoopNewModule.scheduleUpdateOnFiber
local WarnIfNotScopedWithMatchingActFunction = ReactFiberWorkLoopNewModule.warnIfNotScopedWithMatchingAct
local RequestEventTimeFunction = ReactFiberWorkLoopNewModule.requestEventTime
local RequestUpdateLaneFunction = ReactFiberWorkLoopNewModule.requestUpdateLane
local MarkSkippedUpdateLanesFunction = ReactFiberWorkLoopNewModule.markSkippedUpdateLanes
local GetWorkInProgressRootFunction = ReactFiberWorkLoopNewModule.getWorkInProgressRoot
local WarnIfNotCurrentlyActingEffectsInDEVFunction = ReactFiberWorkLoopNewModule.warnIfNotCurrentlyActingEffectsInDEV
local InvariantFunction = require(Parent.Shared).invariant
local GetComponentNameFunction = require(Parent.Shared).getComponentName

local function is(EagerState: number, LastRenderedState: number): boolean --[[ Line: 120 | Recovered 2 calls inlined by the compiler ]]
	return EagerState == LastRenderedState and (EagerState ~= 0 or 1 / EagerState == 1 / LastRenderedState) or EagerState ~= EagerState and LastRenderedState ~= LastRenderedState
end

local MarkWorkInProgressReceivedUpdateFunction = require(script.Parent["ReactFiberBeginWork.new"]).markWorkInProgressReceivedUpdate
local GetIsHydratingFunction = require(script.Parent["ReactFiberHydrationContext.new"]).getIsHydrating
local MakeClientId = require(script.Parent.ReactFiberHostConfig).makeClientId
local ReactMutableSourceNewModule = require(script.Parent["ReactMutableSource.new"])
local WarnAboutMultipleRenderersDEVFunction = ReactMutableSourceNewModule.warnAboutMultipleRenderersDEV
local GetWorkInProgressVersionFunction = ReactMutableSourceNewModule.getWorkInProgressVersion
local SetWorkInProgressVersionFunction = ReactMutableSourceNewModule.setWorkInProgressVersion
local MarkSourceAsDirtyFunction = ReactMutableSourceNewModule.markSourceAsDirty
local LogStateUpdateScheduledFunction = require(script.Parent.DebugTracing).logStateUpdateScheduled
local MarkStateUpdateScheduledFunction = require(script.Parent.SchedulingProfiler).markStateUpdateScheduled
local ReactCurrentDispatcher = ReactSharedInternals.ReactCurrentDispatcher
local T = if Dev then {} else nil
local Value = NoLanes
local Alternate = nil
local Alternate1 = nil
local v1 = nil
local Next = nil
local LastEffect = nil
local Flag = false
local Flag1 = false
local v2 = nil
local List = nil
local Index = 0
local Current = nil
local Current1 = nil
local Current2 = nil
local v3 = nil
local Current3 = nil
local Current4 = nil
local Current5 = nil

local function getHighestIndex(List): number
	local A = 0
	
	for i, _ in List do
		if A < i then
			A = i
		end
	end
	return A
end

local function isArrayOrSparseArray(List): boolean
	if type(List) ~= "table" then
		return false
	end
	for i, _ in List do
		if type(i) ~= "number" then
			return false
		end
	end
	return true
end

local function mountHookTypesDev() --[[ Line: 300 | Recovered 26 calls inlined by the compiler ]]
	-- upvalues: Dev (copy), v2 (ref), List (ref)
	if Dev then
		local v4 = v2
		
		if List == nil then
			List = { v4 }
			
			return
		end
		table.insert(List, v4)
	end
end

function updateHookTypesDev()
	-- upvalues: Dev (copy), v2 (ref), List (ref), Index (ref)
	if Dev then
		local v4 = v2
		
		if List ~= nil then
			Index += 1
			
			if List[Index] ~= v4 then
				warnOnHookMismatchInDev(v4)
			end
		end
	end
end

local function checkDepsAreArrayDev(List) --[[ Line: 327 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: Dev (copy), Console (copy), v2 (ref)
	if Dev and List ~= nil then
		local Flag = nil
		if type(List) == "table" then
			Flag = true
			
			for i, _ in List do
				if type(i) ~= "number" then
					Flag = false
					break
				end
			end
		else
			Flag = false
		end
		if not Flag then
			Console.error("%s received a final argument that is not an array (instead, received `%s`). When specified, the final argument must be an array.", v2, (type(List)))
		end
	end
end

function warnOnHookMismatchInDev(p1)
	-- upvalues: Dev (copy), GetComponentNameFunction (copy), Alternate (ref), T (ref), List (ref), Index (ref), Console (copy)
	if Dev then
		local ComponentName = GetComponentNameFunction(Alternate.type) or "Component"
		
		if not T[ComponentName] then
			T[ComponentName] = true
			
			if List ~= nil then
				local Text = ""
				
				for i = 1, Index do
					local Item = List[i]
					local Item1 = if i == Index then p1 else Item
					local Text1 = tostring(i) .. ". " .. (Item or "undefined")
					while string.len(Text1) < 30 do
						Text1 ..= " "
					end
					Text ..= Text1 .. Item1 .. "\n"
				end
				Console.error("React has detected a change in the order of Hooks called by %s. This will lead to bugs and errors if not fixed. For more information, read the Rules of Hooks: https://reactjs.org/link/rules-of-hooks\n\n   Previous render            Next render\n   ------------------------------------------------------\n%s   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n", ComponentName, Text)
			end
		end
	end
end

local function throwInvalidHookError()
	-- upvalues: Error1 (copy)
	error(Error1.new("Invalid hook call. Hooks can only be called inside of the body of a function component. This could happen for one of the following reasons:\n1. You might have mismatching versions of React and the renderer (such as React DOM)\n2. You might be breaking the Rules of Hooks\n3. You might have more than one copy of React in the same app\nSee https://reactjs.org/link/invalid-hook-call for tips about how to debug and fix this problem."))
end

local function areHookInputsEqual(BaseState, BaseState1): boolean
	-- upvalues: Dev (copy), Console (copy), v2 (ref)
	if BaseState1 == nil then
		if Dev then
			Console.error("%s received a final argument during this render, but not during the previous render. Even though the final argument is optional, its type cannot change between renders.", v2)
		end
		return false
	else
		local A = 0
		
		for i, _ in BaseState do
			if A < i then
				A = i
			end
		end
		local B = 0
		
		for i, _ in BaseState1 do
			if B < i then
				B = i
			end
		end
		if A ~= B then
			return false
		end
		for i = 1, math.min(B, A) do
			local BaseStateEntry: number = BaseState[i]
			local BaseStateEntry1: number = BaseState1[i]
			
			if (BaseStateEntry ~= BaseStateEntry1 or BaseStateEntry == 0 and 1 / BaseStateEntry ~= 1 / BaseStateEntry1) and (BaseStateEntry == BaseStateEntry or BaseStateEntry1 == BaseStateEntry1) then
				return false
			end
		end
		return true
	end
end

local Module = {
	bailoutHooks = function(p2, p3, p4)
		-- upvalues: EnableHookDoubleBuffering (copy), Dev (copy), EnableDoubleInvokingEffects (copy), MountPassiveDev (copy), Passive (copy), MountLayoutDev (copy), Update (copy), RemoveLanesFunction (copy)
		if EnableHookDoubleBuffering and p2.updateQueue ~= nil then
			p2.updateQueue.alternate = nil
		end
		p3.updateQueue = p2.updateQueue
		
		if Dev and EnableDoubleInvokingEffects then
			p3.flags = bit32.band(p3.flags, (bit32.bnot((bit32.bor(MountPassiveDev, Passive, MountLayoutDev, Update)))))
		else
			p3.flags = bit32.band(p3.flags, (bit32.bnot((bit32.bor(Passive, Update)))))
		end
		p2.lanes = RemoveLanesFunction(p2.lanes, p4)
	end
}
local Flag2 = false

function Module.resetHooksAfterThrow()
	-- upvalues: ReactCurrentDispatcher (copy), Module (copy), Flag (ref), Alternate (ref), Value (ref), NoLanes (copy), Alternate1 (ref), v1 (ref), EnableHookDoubleBuffering (copy), Next (ref), LastEffect (ref), Dev (copy), List (ref), Index (ref), v2 (ref), Flag2 (ref), Flag1 (ref)
	ReactCurrentDispatcher.current = Module.ContextOnlyDispatcher
	
	if Flag then
		local MemoizedState = Alternate.memoizedState
		while MemoizedState ~= nil do
			local Queue = MemoizedState.queue
			
			if Queue ~= nil then
				Queue.pending = nil
			end
			MemoizedState = MemoizedState.next
		end
		Flag = false
	end
	Value = NoLanes
	Alternate = nil
	Alternate1 = nil
	v1 = nil
	
	if EnableHookDoubleBuffering then
		Next = nil
		LastEffect = nil
	end
	if Dev then
		List = nil
		Index = 0
		v2 = nil
		Flag2 = false
	end
	Flag1 = false
end

local function mountWorkInProgressHook()
	-- upvalues: EnableAllocationTrims (copy), v1 (ref), Alternate (ref)
	local Config = if EnableAllocationTrims then {
		memoizedState = nil,
		baseState = nil,
		queue = nil,
		next = nil
	} else {
		memoizedState = nil,
		baseState = nil,
		baseQueue = nil,
		queue = nil,
		next = nil
	}
	
	if v1 == nil then
		Alternate.memoizedState = Config
		v1 = Config
	else
		v1.next = Config
		v1 = Config
	end
	return v1
end

local function updateWorkInProgressHook()
	-- upvalues: Alternate1 (ref), Alternate (ref), v1 (ref), Error1 (copy), EnableHookDoubleBuffering (copy), EnableAllocationTrims (copy)
	local MemoizedState = nil
	if Alternate1 == nil then
		local Alternate2 = Alternate.alternate
		MemoizedState = if Alternate2 == nil then nil else Alternate2.memoizedState
	else
		MemoizedState = Alternate1.next
	end
	local MemoizedState1 = if v1 == nil then Alternate.memoizedState else v1.next
	
	if MemoizedState1 == nil then
		if MemoizedState == nil then
			error(Error1.new("Rendered more hooks than during the previous render."))
		end
		Alternate1 = MemoizedState
		local Alternate3 = nil
		
		if EnableHookDoubleBuffering then
			Alternate3 = Alternate1.alternate
			
			if Alternate3 == nil then
				Alternate3 = {
					next = nil,
					memoizedState = Alternate1.memoizedState,
					baseState = Alternate1.baseState,
					baseQueue = Alternate1.baseQueue,
					queue = Alternate1.queue,
					alternate = Alternate1
				}
				Alternate1.alternate = Alternate3
			else
				local MemoizedState2 = Alternate1.memoizedState
				
				if MemoizedState2 ~= nil or Alternate3.memoizedState ~= nil then
					Alternate3.memoizedState = MemoizedState2
				end
				local BaseState = Alternate1.baseState
				
				if BaseState ~= nil or Alternate3.baseState ~= nil then
					Alternate3.baseState = BaseState
				end
				local BaseQueue = Alternate1.baseQueue
				
				if BaseQueue ~= nil or Alternate3.baseQueue ~= nil then
					Alternate3.baseQueue = BaseQueue
				end
				local Queue = Alternate1.queue
				
				if Queue ~= nil or Alternate3.queue ~= nil then
					Alternate3.queue = Queue
				end
				if Alternate3.next ~= nil then
					Alternate3.next = nil
				end
			end
		elseif EnableAllocationTrims then
			local BaseQueue = Alternate1.baseQueue
			Alternate3 = if BaseQueue == nil then {
				next = nil,
				memoizedState = Alternate1.memoizedState,
				baseState = Alternate1.baseState,
				queue = Alternate1.queue
			} else {
				next = nil,
				memoizedState = Alternate1.memoizedState,
				baseState = Alternate1.baseState,
				baseQueue = BaseQueue,
				queue = Alternate1.queue
			}
		else
			Alternate3 = {
				next = nil,
				memoizedState = Alternate1.memoizedState,
				baseState = Alternate1.baseState,
				baseQueue = Alternate1.baseQueue,
				queue = Alternate1.queue
			}
		end
		if v1 == nil then
			v1 = Alternate3
			Alternate.memoizedState = Alternate3
		else
			v1.next = Alternate3
			v1 = Alternate3
		end
	else
		v1 = MemoizedState1
		local _ = v1.next
		Alternate1 = MemoizedState
	end
	return v1
end

function basicStateReducer(p2, Callback)
	if type(Callback) == "function" then
		return Callback(p2)
	else
		return Callback
	end
end

function mountReducer(LastRenderedReducer, p2, Callback)
	-- upvalues: mountWorkInProgressHook (copy), Alternate (ref)
	local MountWorkInProgressHookResult = mountWorkInProgressHook()
	local CallbackResult = if Callback == nil then p2 else Callback(p2)
	MountWorkInProgressHookResult.baseState = CallbackResult
	MountWorkInProgressHookResult.memoizedState = MountWorkInProgressHookResult.baseState
	local Queue = {
		pending = nil,
		dispatch = nil,
		lastRenderedReducer = LastRenderedReducer,
		lastRenderedState = CallbackResult
	}
	MountWorkInProgressHookResult.queue = Queue
	local Alternate1 = Alternate
	
	local function Dispatch(p3, ...)
		-- upvalues: Alternate1 (copy), Queue (copy)
		dispatchAction(Alternate1, Queue, p3, ...)
	end
	
	Queue.dispatch = Dispatch
	
	return MountWorkInProgressHookResult.memoizedState, Dispatch
end

function updateReducer(Callback, _, _)
	-- upvalues: updateWorkInProgressHook (copy), Alternate1 (ref), Value (ref), Alternate (ref), MergeLanesFunction (copy), MarkSkippedUpdateLanesFunction (copy), NoLane (copy), MarkWorkInProgressReceivedUpdateFunction (copy)
	local UpdateWorkInProgressHookResult = updateWorkInProgressHook()
	local Queue = UpdateWorkInProgressHookResult.queue
	assert(Queue ~= nil, "Should have a queue. This is likely a bug in React. Please file an issue.")
	Queue.lastRenderedReducer = Callback
	local Alternate2 = Alternate1
	local BaseQueue = Alternate2.baseQueue
	local Pending = Queue.pending
	
	if Pending ~= nil then
		if BaseQueue ~= nil then
			local Next = BaseQueue.next
			BaseQueue.next = Pending.next
			Pending.next = Next
		end
		BaseQueue = Pending
		Alternate2.baseQueue = BaseQueue
		Queue.pending = nil
	end
	if BaseQueue ~= nil then
		local Next = BaseQueue.next
		local BaseState = Alternate2.baseState
		local BaseState1: number? = nil
		local v4 = nil
		local Next1 = nil
		local Next2 = Next
		repeat
			local Lane: number = Next2.lane
			if bit32.band(Value, Lane) == Lane then
				if Next1 ~= nil then
					Next1.next = {
						next = nil,
						lane = NoLane,
						action = Next2.action,
						eagerReducer = Next2.eagerReducer,
						eagerState = Next2.eagerState
					}
					Next1 = Next1.next
				end
				if Next2.eagerReducer == Callback then
					BaseState = Next2.eagerState
				else
					BaseState = Callback(BaseState, Next2.action)
				end
			else
				local Data = {
					next = nil,
					lane = Lane,
					action = Next2.action,
					eagerReducer = Next2.eagerReducer,
					eagerState = Next2.eagerState
				}
				
				if Next1 == nil then
					Next1 = Data
					v4 = Next1
					BaseState1 = BaseState
				else
					Next1.next = Data
					Next1 = Next1.next
				end
				Alternate.lanes = MergeLanesFunction(Alternate.lanes, Lane)
				MarkSkippedUpdateLanesFunction(Lane)
			end
			Next2 = Next2.next
		until Next2 == nil or Next2 == Next
		if Next1 == nil then
			BaseState1 = BaseState
		else
			Next1.next = v4
		end
		local MemoizedState: number = UpdateWorkInProgressHookResult.memoizedState
		
		if (BaseState ~= MemoizedState or BaseState == 0 and 1 / BaseState ~= 1 / MemoizedState) and (BaseState == BaseState or MemoizedState == MemoizedState) then
			MarkWorkInProgressReceivedUpdateFunction()
		end
		UpdateWorkInProgressHookResult.memoizedState = BaseState
		UpdateWorkInProgressHookResult.baseState = BaseState1
		UpdateWorkInProgressHookResult.baseQueue = Next1
		Queue.lastRenderedState = BaseState
	end
	return UpdateWorkInProgressHookResult.memoizedState, Queue.dispatch
end

function rerenderReducer(Callback, _, _)
	-- upvalues: updateWorkInProgressHook (copy), MarkWorkInProgressReceivedUpdateFunction (copy)
	local UpdateWorkInProgressHookResult = updateWorkInProgressHook()
	local Queue = UpdateWorkInProgressHookResult.queue
	assert(Queue ~= nil, "Should have a queue. This is likely a bug in React. Please file an issue.")
	Queue.lastRenderedReducer = Callback
	local Dispatch = Queue.dispatch
	local Pending = Queue.pending
	local MemoizedState = UpdateWorkInProgressHookResult.memoizedState
	
	if Pending ~= nil then
		Queue.pending = nil
		local Next = Pending.next
		local Next1 = Next
		repeat
			MemoizedState = Callback(MemoizedState, Next1.action)
			Next1 = Next1.next
		until Next1 == Next
		local MemoizedState1: number = UpdateWorkInProgressHookResult.memoizedState
		
		if (MemoizedState ~= MemoizedState1 or MemoizedState == 0 and 1 / MemoizedState ~= 1 / MemoizedState1) and (MemoizedState == MemoizedState or MemoizedState1 == MemoizedState1) then
			MarkWorkInProgressReceivedUpdateFunction()
		end
		UpdateWorkInProgressHookResult.memoizedState = MemoizedState
		
		if UpdateWorkInProgressHookResult.baseQueue == nil then
			UpdateWorkInProgressHookResult.baseState = MemoizedState
		end
		Queue.lastRenderedState = MemoizedState
	end
	return MemoizedState, Dispatch
end

function readFromUnsubcribedMutableSource(p2, p3, Callback)
	-- upvalues: Dev (copy), WarnAboutMultipleRenderersDEVFunction (copy), GetWorkInProgressVersionFunction (copy), IsSubsetOfLanesFunction (copy), Value (ref), SetWorkInProgressVersionFunction (copy), Console (copy), MarkSourceAsDirtyFunction (copy), Error1 (copy)
	if Dev then
		WarnAboutMultipleRenderersDEVFunction(p3)
	end
	local Version = p3._getVersion(p3._source)
	local WorkInProgressVersion = GetWorkInProgressVersionFunction(p3)
	local IsWorkInProgressVersionMatch = nil
	
	if WorkInProgressVersion == nil then
		IsWorkInProgressVersionMatch = IsSubsetOfLanesFunction(Value, p2.mutableReadLanes)
		
		if IsWorkInProgressVersionMatch then
			SetWorkInProgressVersionFunction(p3, Version)
		end
	else
		IsWorkInProgressVersionMatch = WorkInProgressVersion == Version
	end
	if not IsWorkInProgressVersionMatch then
		MarkSourceAsDirtyFunction(p3)
		error(Error1.new("Cannot read from mutable source during the current render without tearing. This is a bug in React. Please file an issue."))
		
		return
	end
	local CallbackResult = Callback(p3._source)
	
	if Dev and type(CallbackResult) == "function" then
		Console.error("Mutable source should not return a function as the snapshot value. Functions may close over mutable values and cause tearing.")
	end
	return CallbackResult
end

function useMutableSource(p2, Source: number, Callback1: number, Callback: number)
	-- upvalues: GetWorkInProgressRootFunction (copy), InvariantFunction (copy), ReactCurrentDispatcher (copy), v1 (ref), Alternate (ref), Dev (copy), Console (copy), RequestUpdateLaneFunction (copy), MarkRootMutableReadFunction (copy), MarkRootEntangledFunction (copy)
	local WorkInProgressRoot = GetWorkInProgressRootFunction()
	InvariantFunction(WorkInProgressRoot ~= nil, "Expected a work-in-progress root. This is a bug in React. Please file an issue.")
	local GetVersionFunction = Source._getVersion
	local Version = GetVersionFunction(Source._source)
	local Current = ReactCurrentDispatcher.current
	assert(Current ~= nil, "dispatcher was nil, this is a bug in React")
	local UseStateResult, UseStateResult2 = Current.useState(function()
		-- upvalues: WorkInProgressRoot (copy), Source (copy), Callback1 (copy)
		return readFromUnsubcribedMutableSource(WorkInProgressRoot, Source, Callback1)
	end)
	local v4 = v1
	local MemoizedState = p2.memoizedState
	
	if MemoizedState.refs == nil then
		error((tostring(debug.traceback())))
	end
	local Refs = MemoizedState.refs
	local GetSnapshot: number = Refs.getSnapshot
	local Source1: number = MemoizedState.source
	local Subscribe: number = MemoizedState.subscribe
	local Alternate1 = Alternate
	p2.memoizedState = { refs = Refs, source = Source, subscribe = Callback }
	Current.useEffect(function()
		-- upvalues: Refs (copy), Callback1 (copy), UseStateResult2 (ref), GetVersionFunction (copy), Source (copy), Version (copy), Dev (upval), Console (upval), UseStateResult (ref), RequestUpdateLaneFunction (upval), Alternate1 (copy), MarkRootMutableReadFunction (upval), WorkInProgressRoot (copy), MarkRootEntangledFunction (upval)
		Refs.getSnapshot = Callback1
		Refs.setSnapshot = UseStateResult2
		local Version1: number = GetVersionFunction(Source._source)
		
		if (Version ~= Version1 or Version == 0 and 1 / Version ~= 1 / Version1) and (Version == Version or Version1 == Version1) then
			local CallbackResult: number = Callback1(Source._source)
			
			if Dev and type(CallbackResult) == "function" then
				Console.error("Mutable source should not return a function as the snapshot value. Functions may close over mutable values and cause tearing.")
			end
			local FromUnsubcribedMutableSource: number = UseStateResult
			
			if (FromUnsubcribedMutableSource ~= CallbackResult or FromUnsubcribedMutableSource == 0 and 1 / FromUnsubcribedMutableSource ~= 1 / CallbackResult) and (FromUnsubcribedMutableSource == FromUnsubcribedMutableSource or CallbackResult == CallbackResult) then
				UseStateResult2(CallbackResult)
				MarkRootMutableReadFunction(WorkInProgressRoot, (RequestUpdateLaneFunction(Alternate1)))
			end
			MarkRootEntangledFunction(WorkInProgressRoot, WorkInProgressRoot.mutableReadLanes)
		end
	end, { Callback1, Source, Callback })
	Current.useEffect(function()
		-- upvalues: Refs (copy), Source (copy), RequestUpdateLaneFunction (upval), Alternate1 (copy), MarkRootMutableReadFunction (upval), WorkInProgressRoot (copy), Callback (copy), Dev (upval), Console (upval)
		local CallbackResult = Callback(Source._source, function()
			-- upvalues: Refs (upval), Source (upval), RequestUpdateLaneFunction (upval), Alternate1 (upval), MarkRootMutableReadFunction (upval), WorkInProgressRoot (upval)
			local GetSnapshotFunction = Refs.getSnapshot
			local SetSnapshotFunction: (any) -> () = Refs.setSnapshot
			local Success, Result = pcall(function()
				-- upvalues: SetSnapshotFunction (copy), GetSnapshotFunction (copy), Source (upval), RequestUpdateLaneFunction (upval), Alternate1 (upval), MarkRootMutableReadFunction (upval), WorkInProgressRoot (upval)
				SetSnapshotFunction(GetSnapshotFunction(Source._source))
				MarkRootMutableReadFunction(WorkInProgressRoot, (RequestUpdateLaneFunction(Alternate1)))
			end)
			
			if not Success then
				SetSnapshotFunction(function()
					-- upvalues: Result (copy)
					error(Result)
				end)
			end
		end)
		
		if Dev and type(CallbackResult) ~= "function" then
			Console.error("Mutable source subscribe function must return an unsubscribe function.")
		end
		return CallbackResult
	end, { Source, Callback })
	
	if (GetSnapshot ~= Callback1 or GetSnapshot == 0 and 1 / GetSnapshot ~= 1 / Callback1) and (GetSnapshot == GetSnapshot or Callback1 == Callback1) or (Source1 ~= Source or Source1 == 0 and 1 / Source1 ~= 1 / Source) and (Source1 == Source1 or Source == Source) or (Subscribe ~= Callback or Subscribe == 0 and 1 / Subscribe ~= 1 / Callback) and (Subscribe == Subscribe or Callback == Callback) then
		local Queue = {
			pending = nil,
			dispatch = nil,
			lastRenderedReducer = basicStateReducer,
			lastRenderedState = UseStateResult
		}
		local Alternate2 = Alternate
		
		UseStateResult2 = function(...)
			-- upvalues: Alternate2 (copy), Queue (copy)
			dispatchAction(Alternate2, Queue, ...)
		end
		
		Queue.dispatch = UseStateResult2
		v4.queue = Queue
		v4.baseQueue = nil
		UseStateResult = readFromUnsubcribedMutableSource(WorkInProgressRoot, Source, Callback1)
		v4.baseState = UseStateResult
		v4.memoizedState = v4.baseState
	end
	return UseStateResult
end

function mountMutableSource(Source, GetSnapshot, Subscribe)
	-- upvalues: mountWorkInProgressHook (copy)
	local MountWorkInProgressHookResult = mountWorkInProgressHook()
	MountWorkInProgressHookResult.memoizedState = {
		refs = { setSnapshot = nil, getSnapshot = GetSnapshot },
		source = Source,
		subscribe = Subscribe
	}
	
	return useMutableSource(MountWorkInProgressHookResult, Source, GetSnapshot, Subscribe)
end

function updateMutableSource(p2, p3, p4)
	-- upvalues: updateWorkInProgressHook (copy)
	return useMutableSource(updateWorkInProgressHook(), p2, p3, p4)
end

function mountState(Callback)
	-- upvalues: mountWorkInProgressHook (copy), Alternate (ref)
	local MountWorkInProgressHookResult = mountWorkInProgressHook()
	
	if type(Callback) == "function" then
		Callback = Callback()
	end
	MountWorkInProgressHookResult.baseState = Callback
	MountWorkInProgressHookResult.memoizedState = MountWorkInProgressHookResult.baseState
	local Queue = {
		pending = nil,
		dispatch = nil,
		lastRenderedReducer = nil,
		lastRenderedState = Callback
	}
	Queue.lastRenderedReducer = basicStateReducer
	MountWorkInProgressHookResult.queue = Queue
	local Alternate1 = Alternate
	
	local function Dispatch(p2, ...)
		-- upvalues: Alternate1 (copy), Queue (copy)
		dispatchAction(Alternate1, Queue, p2, ...)
	end
	
	Queue.dispatch = Dispatch
	
	return MountWorkInProgressHookResult.memoizedState, Dispatch
end

function updateState(p2)
	return updateReducer(basicStateReducer, p2)
end

function rerenderState(p2)
	return rerenderReducer(basicStateReducer, p2)
end

local function reuseFunctionComponentUpdateQueue()
	-- upvalues: Alternate (ref), LastEffect (ref), Next (ref)
	local Alternate1 = Alternate.alternate
	local UpdateQueue = if Alternate1 == nil then nil else Alternate1.updateQueue
	local Alternate2 = if UpdateQueue == nil then nil else UpdateQueue.alternate
	
	if Alternate2 ~= nil then
		local LastEffect1 = Alternate2.lastEffect
		LastEffect = LastEffect1
		Next = if LastEffect1 == nil then nil else LastEffect1.next
		Alternate2.lastEffect = nil
		
		return Alternate2
	end
	Next = nil
	LastEffect = nil
	
	if UpdateQueue == nil then
		return { lastEffect = nil }
	else
		local Alternate3 = { lastEffect = nil, alternate = UpdateQueue }
		UpdateQueue.alternate = Alternate3
		
		return Alternate3
	end
end

local function pushEffect(Tag, Create, Destroy, Deps)
	-- upvalues: EnableHookDoubleBuffering (copy), Alternate (ref), reuseFunctionComponentUpdateQueue (copy), Next (ref), LastEffect (ref)
	if EnableHookDoubleBuffering then
		local UpdateQueue = Alternate.updateQueue
		
		if UpdateQueue == nil then
			UpdateQueue = reuseFunctionComponentUpdateQueue()
			Alternate.updateQueue = UpdateQueue
		end
		local LastEffect2 = Next
		
		if LastEffect2 == nil then
			LastEffect2 = {
				next = nil,
				tag = Tag,
				create = Create,
				destroy = Destroy,
				deps = Deps
			}
		else
			Next = if LastEffect2 == LastEffect then nil else LastEffect2.next
			LastEffect2.tag = Tag
			LastEffect2.create = Create
			
			if Destroy ~= nil or LastEffect2.destroy ~= nil then
				LastEffect2.destroy = Destroy
			end
			LastEffect2.deps = Deps
		end
		local LastEffect3 = UpdateQueue.lastEffect
		
		if LastEffect3 == nil then
			LastEffect2.next = LastEffect2
		else
			LastEffect2.next = LastEffect3.next
			LastEffect3.next = LastEffect2
		end
		UpdateQueue.lastEffect = LastEffect2
		
		return LastEffect2
	else
		local LastEffect1 = {
			next = nil,
			tag = Tag,
			create = Create,
			destroy = Destroy,
			deps = Deps
		}
		local UpdateQueue1 = Alternate.updateQueue
		
		if UpdateQueue1 == nil then
			UpdateQueue1 = { lastEffect = nil }
			Alternate.updateQueue = UpdateQueue1
			LastEffect1.next = LastEffect1
			UpdateQueue1.lastEffect = LastEffect1
			
			return LastEffect1
		end
		local LastEffect4 = UpdateQueue1.lastEffect
		
		if LastEffect4 == nil then
			UpdateQueue1.lastEffect = LastEffect1
			LastEffect1.next = LastEffect1
			
			return LastEffect1
		else
			local Next1 = LastEffect4.next
			LastEffect4.next = LastEffect1
			LastEffect1.next = Next1
			UpdateQueue1.lastEffect = LastEffect1
			
			return LastEffect1
		end
	end
end

function mountBinding(p2)
	-- upvalues: mountWorkInProgressHook (copy), CreateBindingFunction (copy), EnableAllocationTrims (copy)
	local MountWorkInProgressHookResult = mountWorkInProgressHook()
	local Binding, Binding2 = CreateBindingFunction(p2)
	
	if EnableAllocationTrims then
		MountWorkInProgressHookResult.memoizedState = Binding
		MountWorkInProgressHookResult.baseState = Binding2
		
		return Binding, Binding2
	else
		MountWorkInProgressHookResult.memoizedState = { Binding, Binding2 }
		
		return Binding, Binding2
	end
end

function updateBinding(_)
	-- upvalues: updateWorkInProgressHook (copy), EnableAllocationTrims (copy)
	local UpdateWorkInProgressHookResult = updateWorkInProgressHook()
	
	if EnableAllocationTrims then
		return UpdateWorkInProgressHookResult.memoizedState, UpdateWorkInProgressHookResult.baseState
	else
		return unpack(UpdateWorkInProgressHookResult.memoizedState)
	end
end

function mountRef(Current)
	-- upvalues: mountWorkInProgressHook (copy), CreateRefFunction (copy)
	local MountWorkInProgressHookResult = mountWorkInProgressHook()
	local Ref = CreateRefFunction()
	Ref.current = Current
	MountWorkInProgressHookResult.memoizedState = Ref
	
	return Ref
end

function updateRef(_)
	-- upvalues: updateWorkInProgressHook (copy)
	return updateWorkInProgressHook().memoizedState
end

local function mountEffectImpl(Mask: number, Mask1: number, Create, ConcatResult) --[[ Line: 1466 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: mountWorkInProgressHook (copy), Alternate (ref), pushEffect (copy), HasEffect (copy)
	local MountWorkInProgressHookResult = mountWorkInProgressHook()
	Alternate.flags = bit32.bor(Alternate.flags, Mask)
	MountWorkInProgressHookResult.memoizedState = pushEffect(bit32.bor(HasEffect, Mask1), Create, nil, ConcatResult)
end

function updateEffectImpl(Mask: number, Mask1: number, Create, Deps)
	-- upvalues: updateWorkInProgressHook (copy), Alternate1 (ref), areHookInputsEqual (copy), pushEffect (copy), Alternate (ref), HasEffect (copy)
	local UpdateWorkInProgressHookResult = updateWorkInProgressHook()
	local Destroy = nil
	
	if Alternate1 ~= nil then
		local MemoizedState = Alternate1.memoizedState
		Destroy = MemoizedState.destroy
		
		if Deps ~= nil and areHookInputsEqual(Deps, MemoizedState.deps) then
			UpdateWorkInProgressHookResult.memoizedState = pushEffect(Mask1, Create, Destroy, Deps)
			
			return
		end
	end
	Alternate.flags = bit32.bor(Alternate.flags, Mask)
	UpdateWorkInProgressHookResult.memoizedState = pushEffect(bit32.bor(HasEffect, Mask1), Create, Destroy, Deps)
end

local function mountEffect(p2, p3)
	-- upvalues: Dev (copy), ReactGlobalsModule (copy), WarnIfNotCurrentlyActingEffectsInDEVFunction (copy), Alternate (ref), EnableDoubleInvokingEffects (copy), MountPassiveDev (copy), Passive (copy), PassiveStatic (copy), Passive1 (copy), mountWorkInProgressHook (copy), pushEffect (copy), HasEffect (copy), mountEffectImpl (copy)
	if Dev and (type(_G.jest) ~= "nil" or ReactGlobalsModule.__TESTEZ_RUNNING_TEST__) then
		WarnIfNotCurrentlyActingEffectsInDEVFunction(Alternate)
	end
	if Dev and EnableDoubleInvokingEffects then
		local Bits = bit32.bor(MountPassiveDev, Passive, PassiveStatic)
		mountEffectImpl(Bits, Passive1, p2, p3)
	else
		local Bits = bit32.bor(Passive, PassiveStatic)
		mountEffectImpl(Bits, Passive1, p2, p3)
	end
end

local function updateEffect(p2, p3)
	-- upvalues: Dev (copy), ReactGlobalsModule (copy), WarnIfNotCurrentlyActingEffectsInDEVFunction (copy), Alternate (ref), Passive (copy), Passive1 (copy)
	if Dev and (type(_G.jest) ~= "nil" or ReactGlobalsModule.__TESTEZ_RUNNING_TEST__) then
		WarnIfNotCurrentlyActingEffectsInDEVFunction(Alternate)
	end
	updateEffectImpl(Passive, Passive1, p2, p3)
end

local function mountLayoutEffect(p2, p3)
	-- upvalues: Dev (copy), EnableDoubleInvokingEffects (copy), MountLayoutDev (copy), Update (copy), Layout (copy), mountWorkInProgressHook (copy), Alternate (ref), pushEffect (copy), HasEffect (copy), mountEffectImpl (copy)
	if Dev and EnableDoubleInvokingEffects then
		local Bits = bit32.bor(MountLayoutDev, Update)
		mountEffectImpl(Bits, Layout, p2, p3)
	else
		mountEffectImpl(Update, Layout, p2, p3)
	end
end

local function updateLayoutEffect(p2, p3)
	-- upvalues: Update (copy), Layout (copy)
	updateEffectImpl(Update, Layout, p2, p3)
end

function imperativeHandleEffect(Callback1, Callback: (any) -> ())
	-- upvalues: Dev (copy), Object (copy), Console (copy), Array (copy)
	if Callback ~= nil and type(Callback) == "function" then
		Callback((Callback1()))
		
		return function()
			-- upvalues: Callback (copy)
			return Callback(nil)
		end
	end
	if Callback == nil then
		return nil
	end
	if Dev and (getmetatable(Callback) == nil or #Object.keys(Callback) ~= 0) then
		Console.error("Expected useImperativeHandle() first argument to either be a ref callback or React.createRef() object. Instead received: %s.", "an object with keys {" .. Array.join(Object.keys(Callback), ", ") .. "}")
	end
	Callback.current = Callback1()
	
	return function()
		-- upvalues: Callback (copy)
		Callback.current = nil
	end
end

function mountImperativeHandle(p2, Callback, p3)
	-- upvalues: Dev (copy), Console (copy), Array (copy), EnableDoubleInvokingEffects (copy), mountEffectImpl (copy), MountLayoutDev (copy), Update (copy), Layout (copy)
	if Dev and type(Callback) ~= "function" then
		Console.error("Expected useImperativeHandle() second argument to be a function that creates a handle. Instead received: %s.", if Callback == nil then "nil" else type(Callback))
	end
	local ConcatResult = if p3 == nil then nil else Array.concat(p3, { p2 })
	
	if Dev and EnableDoubleInvokingEffects then
		return mountEffectImpl(bit32.bor(MountLayoutDev, Update), Layout, function()
			-- upvalues: Callback (copy), p2 (copy)
			return imperativeHandleEffect(Callback, p2)
		end, ConcatResult)
	else
		return mountEffectImpl(Update, Layout, function()
			-- upvalues: Callback (copy), p2 (copy)
			return imperativeHandleEffect(Callback, p2)
		end, ConcatResult)
	end
end

function updateImperativeHandle(p2, Callback, Tbl)
	-- upvalues: Dev (copy), Console (copy), Update (copy), Layout (copy)
	if Dev and type(Callback) ~= "function" then
		Console.error("Expected useImperativeHandle() second argument to be a function that creates a handle. Instead received: %s.", if Callback then type(Callback) else "nil")
	end
	local List = nil
	
	if Tbl ~= nil then
		List = table.clone(Tbl)
		table.insert(List, p2)
	end
	return updateEffectImpl(Update, Layout, function()
		-- upvalues: Callback (copy), p2 (copy)
		return imperativeHandleEffect(Callback, p2)
	end, List)
end

function mountDebugValue(_, _) end

local Callback = mountDebugValue

function mountCallback(MemoizedState, BaseState)
	-- upvalues: mountWorkInProgressHook (copy), EnableAllocationTrims (copy)
	local MountWorkInProgressHookResult = mountWorkInProgressHook()
	
	if EnableAllocationTrims then
		MountWorkInProgressHookResult.memoizedState = MemoizedState
		MountWorkInProgressHookResult.baseState = BaseState
		
		return MemoizedState
	else
		MountWorkInProgressHookResult.memoizedState = { MemoizedState, BaseState }
		
		return MemoizedState
	end
end

function updateCallback(MemoizedState, BaseState)
	-- upvalues: updateWorkInProgressHook (copy), EnableAllocationTrims (copy), areHookInputsEqual (copy)
	local UpdateWorkInProgressHookResult = updateWorkInProgressHook()
	
	if not EnableAllocationTrims then
		local MemoizedState1 = UpdateWorkInProgressHookResult.memoizedState
		
		if MemoizedState1 == nil or BaseState == nil or not areHookInputsEqual(BaseState, MemoizedState1[2]) then
			UpdateWorkInProgressHookResult.memoizedState = { MemoizedState, BaseState }
			
			return MemoizedState
		else
			return MemoizedState1[1]
		end
	elseif BaseState == nil or not areHookInputsEqual(BaseState, UpdateWorkInProgressHookResult.baseState) then
		UpdateWorkInProgressHookResult.memoizedState = MemoizedState
		UpdateWorkInProgressHookResult.baseState = BaseState
		
		return MemoizedState
	else
		return UpdateWorkInProgressHookResult.memoizedState
	end
end

function mountMemo(Callback, BaseState)
	-- upvalues: mountWorkInProgressHook (copy), EnableAllocationTrims (copy), MemoValues (copy)
	local MountWorkInProgressHookResult = mountWorkInProgressHook()
	
	if EnableAllocationTrims then
		local PackResult = MemoValues.pack(Callback())
		MountWorkInProgressHookResult.memoizedState = PackResult
		MountWorkInProgressHookResult.baseState = BaseState
		
		return MemoValues.unpack(PackResult)
	else
		local List = { Callback() }
		MountWorkInProgressHookResult.memoizedState = { List, BaseState }
		
		return unpack(List)
	end
end

function updateMemo(Callback, BaseState)
	-- upvalues: updateWorkInProgressHook (copy), EnableAllocationTrims (copy), areHookInputsEqual (copy), MemoValues (copy)
	local UpdateWorkInProgressHookResult = updateWorkInProgressHook()
	
	if not EnableAllocationTrims then
		local MemoizedState = UpdateWorkInProgressHookResult.memoizedState
		
		if MemoizedState == nil or BaseState == nil or not areHookInputsEqual(BaseState, MemoizedState[2]) then
			local List = { Callback() }
			UpdateWorkInProgressHookResult.memoizedState = { List, BaseState }
			
			return unpack(List)
		else
			return unpack(MemoizedState[1])
		end
	elseif BaseState == nil or not areHookInputsEqual(BaseState, UpdateWorkInProgressHookResult.baseState) then
		local PackResult = MemoValues.pack(Callback())
		UpdateWorkInProgressHookResult.memoizedState = PackResult
		UpdateWorkInProgressHookResult.baseState = BaseState
		
		return MemoValues.unpack(PackResult)
	else
		return MemoValues.unpack(UpdateWorkInProgressHookResult.memoizedState)
	end
end

function Module.getIsUpdatingOpaqueValueInRenderPhaseInDEV()
	-- upvalues: Dev (copy)
	return not Dev and nil
end

function mountOpaqueIdentifier()
	-- upvalues: Dev (copy), Console (copy), MakeClientId (copy), GetIsHydratingFunction (copy), unimplemented (copy)
	local Callback = nil
	
	if Dev then
		Console.warn("!!! unimplemented: warnOnOpaqueIdentifierAccessInDEV")
	else
		Callback = MakeClientId
	end
	if GetIsHydratingFunction() then
		unimplemented("ReactFiberHooks: getIsHydrating() true")
		
		return nil
	else
		local CallbackResult = Callback()
		mountState(CallbackResult)
		
		return CallbackResult
	end
end

function updateOpaqueIdentifier()
	local UpdateStateResult, _ = updateState(nil)
	
	return UpdateStateResult
end

function rerenderOpaqueIdentifier()
	local RerenderStateResult, _ = rerenderState(nil)
	
	return RerenderStateResult
end

function dispatchAction(p2, Queue, Action, ...)
	-- upvalues: Dev (copy), Console (copy), RequestEventTimeFunction (copy), RequestUpdateLaneFunction (copy), Alternate (ref), Flag (ref), Flag1 (ref), NoLanes (copy), ReactCurrentDispatcher (copy), Current4 (ref), ReactFeatureFlags (copy), ReactGlobalsModule (copy), WarnIfNotScopedWithMatchingActFunction (copy), WarnIfNotCurrentlyActingUpdatesInDEVFunction (copy), ScheduleUpdateOnFiberFunction (copy), EnableDebugTracing (copy), DebugTracingMode (copy), GetComponentNameFunction (copy), LogStateUpdateScheduledFunction (copy), EnableSchedulingProfiler (copy), MarkStateUpdateScheduledFunction (copy), is (copy)
	if Dev and type(if select("#", ...) == 1 then select(1, ...) else nil) == "function" then
		Console.error("State updates from the useState() and useReducer() Hooks don't support the second callback argument. To execute a side effect after rendering, declare it in the component body with useEffect().")
	end
	local RequestEventTimeResult = RequestEventTimeFunction()
	local RequestUpdateLaneResult = RequestUpdateLaneFunction(p2)
	local Pending = {
		eagerReducer = nil,
		eagerState = nil,
		next = nil,
		lane = RequestUpdateLaneResult,
		action = Action
	}
	local Pending1 = Queue.pending
	
	if Pending1 == nil then
		Pending.next = Pending
	else
		Pending.next = Pending1.next
		Pending1.next = Pending
	end
	Queue.pending = Pending
	local Alternate1 = p2.alternate
	
	if p2 == Alternate or Alternate1 ~= nil and Alternate1 == Alternate then
		Flag = true
		Flag1 = true
	else
		if p2.lanes == NoLanes and (Alternate1 == nil or Alternate1.lanes == NoLanes) then
			local LastRenderedReducer = Queue.lastRenderedReducer
			
			if LastRenderedReducer ~= nil then
				local Current = nil
				
				if Dev then
					Current = ReactCurrentDispatcher.current
					ReactCurrentDispatcher.current = Current4
				end
				local LastRenderedState: number = Queue.lastRenderedState
				local Success, Result = pcall(LastRenderedReducer, LastRenderedState, Action)
				
				if Success then
					Pending.eagerReducer = LastRenderedReducer
					Pending.eagerState = Result
				end
				if Dev then
					ReactCurrentDispatcher.current = Current
				end
				if ReactFeatureFlags.fixEagerReducerError then
					if Success and is(Result, LastRenderedState) then
						if Pending1 == nil then
							Queue.pending = nil
							
							return
						else
							Pending1.next = Pending.next
							Queue.pending = Pending1
							
							return
						end
					end
				elseif is(Result, LastRenderedState) then
					if Pending1 == nil then
						Queue.pending = nil
						
						return
					else
						Pending1.next = Pending.next
						Queue.pending = Pending1
						
						return
					end
				end
			end
		end
		if Dev and (type(_G.jest) ~= "nil" or ReactGlobalsModule.__TESTEZ_RUNNING_TEST__) then
			WarnIfNotScopedWithMatchingActFunction(p2)
			WarnIfNotCurrentlyActingUpdatesInDEVFunction(p2)
		end
		ScheduleUpdateOnFiberFunction(p2, RequestUpdateLaneResult, RequestEventTimeResult)
	end
	if Dev and EnableDebugTracing and bit32.band(p2.mode, DebugTracingMode) ~= 0 then
		LogStateUpdateScheduledFunction(GetComponentNameFunction(p2.type) or "Unknown", RequestUpdateLaneResult, Action)
	end
	if EnableSchedulingProfiler then
		MarkStateUpdateScheduledFunction(p2, RequestUpdateLaneResult)
	end
end

local ContextOnlyDispatcher = {
	readContext = ReadContextFunction,
	useCallback = throwInvalidHookError,
	useContext = throwInvalidHookError,
	useEffect = throwInvalidHookError,
	useImperativeHandle = throwInvalidHookError,
	useLayoutEffect = throwInvalidHookError,
	useMemo = throwInvalidHookError,
	useReducer = throwInvalidHookError,
	useRef = throwInvalidHookError,
	useBinding = throwInvalidHookError,
	useState = throwInvalidHookError,
	useDebugValue = throwInvalidHookError,
	useMutableSource = throwInvalidHookError,
	useOpaqueIdentifier = throwInvalidHookError,
	unstable_isNewReconciler = EnableNewReconciler
}
Module.ContextOnlyDispatcher = ContextOnlyDispatcher
local Data = {
	readContext = ReadContextFunction,
	useCallback = mountCallback,
	useContext = ReadContextFunction,
	useEffect = mountEffect,
	useImperativeHandle = mountImperativeHandle,
	useLayoutEffect = mountLayoutEffect,
	useMemo = mountMemo,
	useReducer = mountReducer,
	useRef = mountRef,
	useBinding = mountBinding,
	useState = mountState,
	useDebugValue = mountDebugValue,
	useMutableSource = mountMutableSource,
	useOpaqueIdentifier = mountOpaqueIdentifier,
	unstable_isNewReconciler = EnableNewReconciler
}
local Data1 = {
	readContext = ReadContextFunction,
	useCallback = updateCallback,
	useContext = ReadContextFunction,
	useEffect = updateEffect,
	useImperativeHandle = updateImperativeHandle,
	useLayoutEffect = updateLayoutEffect,
	useMemo = updateMemo,
	useReducer = updateReducer,
	useRef = updateRef,
	useBinding = updateBinding,
	useState = updateState,
	useDebugValue = Callback,
	useMutableSource = updateMutableSource,
	useOpaqueIdentifier = updateOpaqueIdentifier,
	unstable_isNewReconciler = EnableNewReconciler
}
local Data2 = {
	readContext = ReadContextFunction,
	useCallback = updateCallback,
	useContext = ReadContextFunction,
	useEffect = updateEffect,
	useImperativeHandle = updateImperativeHandle,
	useLayoutEffect = updateLayoutEffect,
	useMemo = updateMemo,
	useReducer = rerenderReducer,
	useRef = updateRef,
	useBinding = updateBinding,
	useState = rerenderState,
	useDebugValue = Callback,
	useMutableSource = updateMutableSource,
	useOpaqueIdentifier = rerenderOpaqueIdentifier,
	unstable_isNewReconciler = EnableNewReconciler
}

if Dev then
	local function v77() --[[ Line: 2266 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Console (copy)
		Console.error("Context can only be read while React is rendering. In classes, you can read it in the render method or getDerivedStateFromProps. In function components, you can read it directly in the function body, but not inside Hooks like useReducer() or useMemo().")
	end
	
	local function restoreDispatcherAndReturn(Current, Success, ...)
		-- upvalues: ReactCurrentDispatcher (copy)
		ReactCurrentDispatcher.current = Current
		
		if not Success then
			error((...))
		end
		return ...
	end
	
	local function v79() --[[ Line: 2284 | Recovered 39 calls inlined by the compiler ]]
		-- upvalues: Console (copy)
		Console.error("Do not call Hooks inside useEffect(...), useMemo(...), or other built-in Hooks. You can only call Hooks at the top level of your React function. For more information, see https://reactjs.org/link/rules-of-hooks")
	end
	
	Current = {
		readContext = function(p2, p3)
			-- upvalues: ReadContextFunction (copy)
			return ReadContextFunction(p2, p3)
		end,
		useCallback = function(p2, p3)
			-- upvalues: v2 (ref), Dev (copy), List (ref), Console (copy), mountHookTypesDev (copy), checkDepsAreArrayDev (copy)
			v2 = "useCallback"
			mountHookTypesDev()
			checkDepsAreArrayDev(p3)
			return mountCallback(p2, p3)
		end,
		useContext = function(p2, p3)
			-- upvalues: v2 (ref), Dev (copy), List (ref), ReadContextFunction (copy), mountHookTypesDev (copy)
			v2 = "useContext"
			mountHookTypesDev()
			return ReadContextFunction(p2, p3)
		end,
		useEffect = function(p2, p3)
			-- upvalues: v2 (ref), Dev (copy), List (ref), Console (copy), mountEffect (copy), mountHookTypesDev (copy), checkDepsAreArrayDev (copy)
			v2 = "useEffect"
			mountHookTypesDev()
			checkDepsAreArrayDev(p3)
			return mountEffect(p2, p3)
		end,
		useImperativeHandle = function(p2, p3, p4)
			-- upvalues: v2 (ref), Dev (copy), List (ref), Console (copy), mountHookTypesDev (copy), checkDepsAreArrayDev (copy)
			v2 = "useImperativeHandle"
			mountHookTypesDev()
			checkDepsAreArrayDev(p4)
			return mountImperativeHandle(p2, p3, p4)
		end,
		useLayoutEffect = function(p2, p3)
			-- upvalues: v2 (ref), Dev (copy), List (ref), Console (copy), mountLayoutEffect (copy), mountHookTypesDev (copy), checkDepsAreArrayDev (copy)
			v2 = "useLayoutEffect"
			mountHookTypesDev()
			checkDepsAreArrayDev(p3)
			return mountLayoutEffect(p2, p3)
		end,
		useMemo = function(p2, p3)
			-- upvalues: v2 (ref), Dev (copy), List (ref), Console (copy), ReactCurrentDispatcher (copy), Current3 (ref), EnableAllocationTrims (copy), restoreDispatcherAndReturn (copy), mountHookTypesDev (copy), checkDepsAreArrayDev (copy)
			v2 = "useMemo"
			mountHookTypesDev()
			checkDepsAreArrayDev(p3)
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current3
			
			if EnableAllocationTrims then
				return restoreDispatcherAndReturn(Current, pcall(mountMemo, p2, p3))
			end
			local List1 = { pcall(mountMemo, p2, p3) }
			ReactCurrentDispatcher.current = Current
			
			if not List1[1] then
				error(List1[2])
			end
			return unpack(List1, 2)
		end,
		useReducer = function(p2, p3, p4)
			-- upvalues: v2 (ref), Dev (copy), List (ref), ReactCurrentDispatcher (copy), Current3 (ref), mountHookTypesDev (copy)
			v2 = "useReducer"
			mountHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current3
			local Success, Result, Result3 = pcall(mountReducer, p2, p3, p4)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useRef = function(p2)
			-- upvalues: v2 (ref), Dev (copy), List (ref), mountHookTypesDev (copy)
			v2 = "useRef"
			mountHookTypesDev()
			return mountRef(p2)
		end,
		useBinding = function(p2)
			-- upvalues: v2 (ref), Dev (copy), List (ref), mountHookTypesDev (copy)
			v2 = "useBinding"
			mountHookTypesDev()
			return mountBinding(p2)
		end,
		useState = function(p2)
			-- upvalues: v2 (ref), Dev (copy), List (ref), ReactCurrentDispatcher (copy), Current3 (ref), mountHookTypesDev (copy)
			v2 = "useState"
			mountHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current3
			local Success, Result, Result3 = pcall(mountState, p2)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useDebugValue = function(p2, p3)
			-- upvalues: v2 (ref), Dev (copy), List (ref), mountHookTypesDev (copy)
			v2 = "useDebugValue"
			mountHookTypesDev()
			return mountDebugValue(p2, p3)
		end,
		useMutableSource = function(p2, p3, p4)
			-- upvalues: v2 (ref), Dev (copy), List (ref), mountHookTypesDev (copy)
			v2 = "useMutableSource"
			mountHookTypesDev()
			return mountMutableSource(p2, p3, p4)
		end,
		useOpaqueIdentifier = function()
			-- upvalues: v2 (ref), Dev (copy), List (ref), mountHookTypesDev (copy)
			v2 = "useOpaqueIdentifier"
			mountHookTypesDev()
			return mountOpaqueIdentifier()
		end,
		unstable_isNewReconciler = EnableNewReconciler
	}
	Current1 = {
		readContext = function(p2, p3)
			-- upvalues: ReadContextFunction (copy)
			return ReadContextFunction(p2, p3)
		end,
		useCallback = function(p2, p3)
			-- upvalues: v2 (ref), Dev (copy), Console (copy), checkDepsAreArrayDev (copy)
			v2 = "useCallback"
			updateHookTypesDev()
			checkDepsAreArrayDev(p3)
			return mountCallback(p2, p3)
		end,
		useContext = function(p2, p3)
			-- upvalues: v2 (ref), ReadContextFunction (copy)
			v2 = "useContext"
			updateHookTypesDev()
			
			return ReadContextFunction(p2, p3)
		end,
		useEffect = function(p2, p3)
			-- upvalues: v2 (ref), mountEffect (copy)
			v2 = "useEffect"
			updateHookTypesDev()
			
			return mountEffect(p2, p3)
		end,
		useImperativeHandle = function(p2, p3, p4)
			-- upvalues: v2 (ref)
			v2 = "useImperativeHandle"
			updateHookTypesDev()
			
			return mountImperativeHandle(p2, p3, p4)
		end,
		useLayoutEffect = function(p2, p3)
			-- upvalues: v2 (ref), mountLayoutEffect (copy)
			v2 = "useLayoutEffect"
			updateHookTypesDev()
			
			return mountLayoutEffect(p2, p3)
		end,
		useMemo = function(p2, p3)
			-- upvalues: v2 (ref), ReactCurrentDispatcher (copy), Current3 (ref), EnableAllocationTrims (copy), restoreDispatcherAndReturn (copy)
			v2 = "useMemo"
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current3
			
			if EnableAllocationTrims then
				return restoreDispatcherAndReturn(Current, pcall(mountMemo, p2, p3))
			end
			local List = { pcall(mountMemo, p2, p3) }
			ReactCurrentDispatcher.current = Current
			
			if not List[1] then
				error(List[2])
			end
			return unpack(List, 2)
		end,
		useReducer = function(p2, p3, p4)
			-- upvalues: v2 (ref), ReactCurrentDispatcher (copy), Current3 (ref)
			v2 = "useReducer"
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current3
			local Success, Result, Result3 = pcall(mountReducer, p2, p3, p4)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useRef = function(p2)
			-- upvalues: v2 (ref)
			v2 = "useRef"
			updateHookTypesDev()
			
			return mountRef(p2)
		end,
		useBinding = function(p2)
			-- upvalues: v2 (ref)
			v2 = "useBinding"
			updateHookTypesDev()
			
			return mountBinding(p2)
		end,
		useState = function(p2)
			-- upvalues: v2 (ref), ReactCurrentDispatcher (copy), Current3 (ref)
			v2 = "useState"
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current3
			local Success, Result, Result3 = pcall(mountState, p2)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useDebugValue = function(p2, p3)
			-- upvalues: v2 (ref)
			v2 = "useDebugValue"
			updateHookTypesDev()
			
			return mountDebugValue(p2, p3)
		end,
		useMutableSource = function(p2, p3, p4)
			-- upvalues: v2 (ref)
			v2 = "useMutableSource"
			updateHookTypesDev()
			
			return mountMutableSource(p2, p3, p4)
		end,
		useOpaqueIdentifier = function()
			-- upvalues: v2 (ref)
			v2 = "useOpaqueIdentifier"
			updateHookTypesDev()
			
			return mountOpaqueIdentifier()
		end,
		unstable_isNewReconciler = EnableNewReconciler
	}
	Current2 = {
		readContext = function(p2, p3)
			-- upvalues: ReadContextFunction (copy)
			return ReadContextFunction(p2, p3)
		end,
		useCallback = function(p2, p3)
			-- upvalues: v2 (ref)
			v2 = "useCallback"
			updateHookTypesDev()
			
			return updateCallback(p2, p3)
		end,
		useContext = function(p2, p3)
			-- upvalues: v2 (ref), ReadContextFunction (copy)
			v2 = "useContext"
			updateHookTypesDev()
			
			return ReadContextFunction(p2, p3)
		end,
		useEffect = function(p2, p3)
			-- upvalues: v2 (ref), updateEffect (copy)
			v2 = "useEffect"
			updateHookTypesDev()
			
			return updateEffect(p2, p3)
		end,
		useImperativeHandle = function(p2, p3, p4)
			-- upvalues: v2 (ref)
			v2 = "useImperativeHandle"
			updateHookTypesDev()
			
			return updateImperativeHandle(p2, p3, p4)
		end,
		useLayoutEffect = function(p2, p3)
			-- upvalues: v2 (ref), updateLayoutEffect (copy)
			v2 = "useLayoutEffect"
			updateHookTypesDev()
			
			return updateLayoutEffect(p2, p3)
		end,
		useMemo = function(p2, p3)
			-- upvalues: v2 (ref), ReactCurrentDispatcher (copy), Current4 (ref), EnableAllocationTrims (copy), restoreDispatcherAndReturn (copy)
			v2 = "useMemo"
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current4
			
			if EnableAllocationTrims then
				return restoreDispatcherAndReturn(Current, pcall(updateMemo, p2, p3))
			end
			local List = { pcall(updateMemo, p2, p3) }
			ReactCurrentDispatcher.current = Current
			
			if not List[1] then
				error(List[2])
			end
			return unpack(List, 2)
		end,
		useReducer = function(p2, p3, p4)
			-- upvalues: v2 (ref), ReactCurrentDispatcher (copy), Current4 (ref)
			v2 = "useReducer"
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current4
			local Success, Result, Result3 = pcall(updateReducer, p2, p3, p4)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useRef = function(p2)
			-- upvalues: v2 (ref)
			v2 = "useRef"
			updateHookTypesDev()
			
			return updateRef(p2)
		end,
		useBinding = function(p2)
			-- upvalues: v2 (ref)
			v2 = "useBinding"
			updateHookTypesDev()
			
			return updateBinding(p2)
		end,
		useState = function(p2)
			-- upvalues: v2 (ref), ReactCurrentDispatcher (copy), Current4 (ref)
			v2 = "useState"
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current4
			local Success, Result, Result3 = pcall(updateState, p2)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useDebugValue = function(p2, p3)
			-- upvalues: v2 (ref), Callback (copy)
			v2 = "useDebugValue"
			updateHookTypesDev()
			
			return Callback(p2, p3)
		end,
		useMutableSource = function(p2, p3, p4)
			-- upvalues: v2 (ref)
			v2 = "useMutableSource"
			updateHookTypesDev()
			
			return updateMutableSource(p2, p3, p4)
		end,
		useOpaqueIdentifier = function()
			-- upvalues: v2 (ref)
			v2 = "useOpaqueIdentifier"
			updateHookTypesDev()
			
			return updateOpaqueIdentifier()
		end,
		unstable_isNewReconciler = EnableNewReconciler
	}
	v3 = {
		readContext = function(p2, p3)
			-- upvalues: ReadContextFunction (copy)
			return ReadContextFunction(p2, p3)
		end,
		useCallback = function(p2, p3)
			-- upvalues: v2 (ref)
			v2 = "useCallback"
			updateHookTypesDev()
			
			return updateCallback(p2, p3)
		end,
		useContext = function(p2, p3)
			-- upvalues: v2 (ref), ReadContextFunction (copy)
			v2 = "useContext"
			updateHookTypesDev()
			
			return ReadContextFunction(p2, p3)
		end,
		useEffect = function(p2, p3)
			-- upvalues: v2 (ref), updateEffect (copy)
			v2 = "useEffect"
			updateHookTypesDev()
			
			return updateEffect(p2, p3)
		end,
		useImperativeHandle = function(p2, p3, p4)
			-- upvalues: v2 (ref)
			v2 = "useImperativeHandle"
			updateHookTypesDev()
			
			return updateImperativeHandle(p2, p3, p4)
		end,
		useLayoutEffect = function(p2, p3)
			-- upvalues: v2 (ref), updateLayoutEffect (copy)
			v2 = "useLayoutEffect"
			updateHookTypesDev()
			
			return updateLayoutEffect(p2, p3)
		end,
		useMemo = function(p2, p3)
			-- upvalues: v2 (ref), ReactCurrentDispatcher (copy), Current5 (ref), EnableAllocationTrims (copy), restoreDispatcherAndReturn (copy)
			v2 = "useMemo"
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current5
			
			if EnableAllocationTrims then
				return restoreDispatcherAndReturn(Current, pcall(updateMemo, p2, p3))
			end
			local List = { pcall(updateMemo, p2, p3) }
			ReactCurrentDispatcher.current = Current
			
			if not List[1] then
				error(List[2])
			end
			return unpack(List, 2)
		end,
		useReducer = function(p2, p3, p4)
			-- upvalues: v2 (ref), ReactCurrentDispatcher (copy), Current5 (ref)
			v2 = "useReducer"
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current5
			local Success, Result, Result3 = pcall(rerenderReducer, p2, p3, p4)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useRef = function(p2)
			-- upvalues: v2 (ref)
			v2 = "useRef"
			updateHookTypesDev()
			
			return updateRef(p2)
		end,
		useBinding = function(p2)
			-- upvalues: v2 (ref)
			v2 = "useBinding"
			updateHookTypesDev()
			
			return updateBinding(p2)
		end,
		useState = function(p2)
			-- upvalues: v2 (ref), ReactCurrentDispatcher (copy), Current5 (ref)
			v2 = "useState"
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current5
			local Success, Result, Result3 = pcall(rerenderState, p2)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useDebugValue = function(p2, p3)
			-- upvalues: v2 (ref), Callback (copy)
			v2 = "useDebugValue"
			updateHookTypesDev()
			
			return Callback(p2, p3)
		end,
		useMutableSource = function(p2, p3, p4)
			-- upvalues: v2 (ref)
			v2 = "useMutableSource"
			updateHookTypesDev()
			
			return updateMutableSource(p2, p3, p4)
		end,
		useOpaqueIdentifier = function()
			-- upvalues: v2 (ref)
			v2 = "useOpaqueIdentifier"
			updateHookTypesDev()
			
			return rerenderOpaqueIdentifier()
		end,
		unstable_isNewReconciler = EnableNewReconciler
	}
	Current3 = {
		readContext = function(p2, p3)
			-- upvalues: Console (copy), ReadContextFunction (copy), v77 (copy)
			v77()
			
			return ReadContextFunction(p2, p3)
		end,
		useCallback = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), Dev (copy), List (ref), mountHookTypesDev (copy), v79 (copy)
			v2 = "useCallback"
			v79()
			mountHookTypesDev()
			return mountCallback(p2, p3)
		end,
		useContext = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), Dev (copy), List (ref), ReadContextFunction (copy), mountHookTypesDev (copy), v79 (copy)
			v2 = "useContext"
			v79()
			mountHookTypesDev()
			return ReadContextFunction(p2, p3)
		end,
		useEffect = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), Dev (copy), List (ref), mountEffect (copy), mountHookTypesDev (copy), v79 (copy)
			v2 = "useEffect"
			v79()
			mountHookTypesDev()
			return mountEffect(p2, p3)
		end,
		useImperativeHandle = function(p2, p3, p4)
			-- upvalues: v2 (ref), Console (copy), Dev (copy), List (ref), mountHookTypesDev (copy), v79 (copy)
			v2 = "useImperativeHandle"
			v79()
			mountHookTypesDev()
			return mountImperativeHandle(p2, p3, p4)
		end,
		useLayoutEffect = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), Dev (copy), List (ref), mountLayoutEffect (copy), mountHookTypesDev (copy), v79 (copy)
			v2 = "useLayoutEffect"
			v79()
			mountHookTypesDev()
			return mountLayoutEffect(p2, p3)
		end,
		useMemo = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), Dev (copy), List (ref), ReactCurrentDispatcher (copy), Current3 (ref), EnableAllocationTrims (copy), restoreDispatcherAndReturn (copy), mountHookTypesDev (copy), v79 (copy)
			v2 = "useMemo"
			v79()
			mountHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current3
			
			if EnableAllocationTrims then
				return restoreDispatcherAndReturn(Current, pcall(mountMemo, p2, p3))
			end
			local List1 = { pcall(mountMemo, p2, p3) }
			ReactCurrentDispatcher.current = Current
			
			if not List1[1] then
				error(List1[2])
			end
			return unpack(List1, 2)
		end,
		useReducer = function(p2, p3, p4)
			-- upvalues: v2 (ref), Console (copy), Dev (copy), List (ref), ReactCurrentDispatcher (copy), Current3 (ref), mountHookTypesDev (copy), v79 (copy)
			v2 = "useReducer"
			v79()
			mountHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current3
			local Success, Result, Result3 = pcall(mountReducer, p2, p3, p4)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useRef = function(p2)
			-- upvalues: v2 (ref), Console (copy), Dev (copy), List (ref), mountHookTypesDev (copy), v79 (copy)
			v2 = "useRef"
			v79()
			mountHookTypesDev()
			return mountRef(p2)
		end,
		useBinding = function(p2)
			-- upvalues: v2 (ref), Console (copy), Dev (copy), List (ref), mountHookTypesDev (copy), v79 (copy)
			v2 = "useBinding"
			v79()
			mountHookTypesDev()
			return mountBinding(p2)
		end,
		useState = function(p2)
			-- upvalues: v2 (ref), Console (copy), Dev (copy), List (ref), ReactCurrentDispatcher (copy), Current3 (ref), mountHookTypesDev (copy), v79 (copy)
			v2 = "useState"
			v79()
			mountHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current3
			local Success, Result, Result3 = pcall(mountState, p2)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useDebugValue = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), Dev (copy), List (ref), mountHookTypesDev (copy), v79 (copy)
			v2 = "useDebugValue"
			v79()
			mountHookTypesDev()
			return mountDebugValue(p2, p3)
		end,
		useMutableSource = function(p2, p3, p4)
			-- upvalues: v2 (ref), Console (copy), Dev (copy), List (ref), mountHookTypesDev (copy), v79 (copy)
			v2 = "useMutableSource"
			v79()
			mountHookTypesDev()
			return mountMutableSource(p2, p3, p4)
		end,
		useOpaqueIdentifier = function()
			-- upvalues: v2 (ref), Console (copy), Dev (copy), List (ref), mountHookTypesDev (copy), v79 (copy)
			v2 = "useOpaqueIdentifier"
			v79()
			mountHookTypesDev()
			return mountOpaqueIdentifier()
		end,
		unstable_isNewReconciler = EnableNewReconciler
	}
	Current4 = {
		readContext = function(p2, p3)
			-- upvalues: Console (copy), ReadContextFunction (copy), v77 (copy)
			v77()
			
			return ReadContextFunction(p2, p3)
		end,
		useCallback = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), v79 (copy)
			v2 = "useCallback"
			v79()
			updateHookTypesDev()
			
			return mountCallback(p2, p3)
		end,
		useContext = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), ReadContextFunction (copy), v79 (copy)
			v2 = "useContext"
			v79()
			updateHookTypesDev()
			
			return ReadContextFunction(p2, p3)
		end,
		useEffect = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), updateEffect (copy), v79 (copy)
			v2 = "useEffect"
			v79()
			updateHookTypesDev()
			
			return updateEffect(p2, p3)
		end,
		useImperativeHandle = function(p2, p3, p4)
			-- upvalues: v2 (ref), Console (copy), v79 (copy)
			v2 = "useImperativeHandle"
			v79()
			updateHookTypesDev()
			
			return updateImperativeHandle(p2, p3, p4)
		end,
		useLayoutEffect = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), updateLayoutEffect (copy), v79 (copy)
			v2 = "useLayoutEffect"
			v79()
			updateHookTypesDev()
			
			return updateLayoutEffect(p2, p3)
		end,
		useMemo = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), ReactCurrentDispatcher (copy), Current4 (ref), EnableAllocationTrims (copy), restoreDispatcherAndReturn (copy), v79 (copy)
			v2 = "useMemo"
			v79()
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current4
			
			if EnableAllocationTrims then
				return restoreDispatcherAndReturn(Current, pcall(updateMemo, p2, p3))
			end
			local List = { pcall(updateMemo, p2, p3) }
			ReactCurrentDispatcher.current = Current
			
			if not List[1] then
				error(List[2])
			end
			return unpack(List, 2)
		end,
		useReducer = function(p2, p3, p4)
			-- upvalues: v2 (ref), Console (copy), ReactCurrentDispatcher (copy), Current4 (ref), v79 (copy)
			v2 = "useReducer"
			v79()
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current4
			local Success, Result, Result3 = pcall(updateReducer, p2, p3, p4)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useRef = function(p2)
			-- upvalues: v2 (ref), Console (copy), v79 (copy)
			v2 = "useRef"
			v79()
			updateHookTypesDev()
			
			return updateRef(p2)
		end,
		useBinding = function(p2)
			-- upvalues: v2 (ref), Console (copy), v79 (copy)
			v2 = "useBinding"
			v79()
			updateHookTypesDev()
			
			return updateBinding(p2)
		end,
		useState = function(p2)
			-- upvalues: v2 (ref), Console (copy), ReactCurrentDispatcher (copy), Current4 (ref), v79 (copy)
			v2 = "useState"
			v79()
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current4
			local Success, Result, Result3 = pcall(updateState, p2)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useDebugValue = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), Callback (copy), v79 (copy)
			v2 = "useDebugValue"
			v79()
			updateHookTypesDev()
			
			return Callback(p2, p3)
		end,
		useMutableSource = function(p2, p3, p4)
			-- upvalues: v2 (ref), Console (copy), v79 (copy)
			v2 = "useMutableSource"
			v79()
			updateHookTypesDev()
			
			return updateMutableSource(p2, p3, p4)
		end,
		useOpaqueIdentifier = function()
			-- upvalues: v2 (ref), Console (copy), v79 (copy)
			v2 = "useOpaqueIdentifier"
			v79()
			updateHookTypesDev()
			
			return updateOpaqueIdentifier()
		end,
		unstable_isNewReconciler = EnableNewReconciler
	}
	Current5 = {
		readContext = function(p2, p3)
			-- upvalues: Console (copy), ReadContextFunction (copy), v77 (copy)
			v77()
			
			return ReadContextFunction(p2, p3)
		end,
		useCallback = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), v79 (copy)
			v2 = "useCallback"
			v79()
			updateHookTypesDev()
			
			return updateCallback(p2, p3)
		end,
		useContext = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), ReadContextFunction (copy), v79 (copy)
			v2 = "useContext"
			v79()
			updateHookTypesDev()
			
			return ReadContextFunction(p2, p3)
		end,
		useEffect = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), updateEffect (copy), v79 (copy)
			v2 = "useEffect"
			v79()
			updateHookTypesDev()
			
			return updateEffect(p2, p3)
		end,
		useImperativeHandle = function(p2, p3, p4)
			-- upvalues: v2 (ref), Console (copy), v79 (copy)
			v2 = "useImperativeHandle"
			v79()
			updateHookTypesDev()
			
			return updateImperativeHandle(p2, p3, p4)
		end,
		useLayoutEffect = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), updateLayoutEffect (copy), v79 (copy)
			v2 = "useLayoutEffect"
			v79()
			updateHookTypesDev()
			
			return updateLayoutEffect(p2, p3)
		end,
		useMemo = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), ReactCurrentDispatcher (copy), Current4 (ref), EnableAllocationTrims (copy), restoreDispatcherAndReturn (copy), v79 (copy)
			v2 = "useMemo"
			v79()
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current4
			
			if EnableAllocationTrims then
				return restoreDispatcherAndReturn(Current, pcall(updateMemo, p2, p3))
			end
			local List = { pcall(updateMemo, p2, p3) }
			ReactCurrentDispatcher.current = Current
			
			if not List[1] then
				error(List[2])
			end
			return unpack(List, 2)
		end,
		useReducer = function(p2, p3, p4)
			-- upvalues: v2 (ref), Console (copy), ReactCurrentDispatcher (copy), Current4 (ref), v79 (copy)
			v2 = "useReducer"
			v79()
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current4
			local Success, Result, Result3 = pcall(rerenderReducer, p2, p3, p4)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useRef = function(p2)
			-- upvalues: v2 (ref), Console (copy), v79 (copy)
			v2 = "useRef"
			v79()
			updateHookTypesDev()
			
			return updateRef(p2)
		end,
		useBinding = function(p2)
			-- upvalues: v2 (ref), Console (copy), v79 (copy)
			v2 = "useBinding"
			v79()
			updateHookTypesDev()
			
			return updateBinding(p2)
		end,
		useState = function(p2)
			-- upvalues: v2 (ref), Console (copy), ReactCurrentDispatcher (copy), Current4 (ref), v79 (copy)
			v2 = "useState"
			v79()
			updateHookTypesDev()
			local Current = ReactCurrentDispatcher.current
			ReactCurrentDispatcher.current = Current4
			local Success, Result, Result3 = pcall(rerenderState, p2)
			ReactCurrentDispatcher.current = Current
			
			if not Success then
				error(Result)
			end
			return Result, Result3
		end,
		useDebugValue = function(p2, p3)
			-- upvalues: v2 (ref), Console (copy), Callback (copy), v79 (copy)
			v2 = "useDebugValue"
			v79()
			updateHookTypesDev()
			
			return Callback(p2, p3)
		end,
		useMutableSource = function(p2, p3, p4)
			-- upvalues: v2 (ref), Console (copy), v79 (copy)
			v2 = "useMutableSource"
			v79()
			updateHookTypesDev()
			
			return updateMutableSource(p2, p3, p4)
		end,
		useOpaqueIdentifier = function()
			-- upvalues: v2 (ref), Console (copy), v79 (copy)
			v2 = "useOpaqueIdentifier"
			v79()
			updateHookTypesDev()
			
			return rerenderOpaqueIdentifier()
		end,
		unstable_isNewReconciler = EnableNewReconciler
	}
end
function Module.renderWithHooks(p2, p3, Callback, p4, p5, p6)
	-- upvalues: Value (ref), Alternate (ref), Dev (copy), List (ref), Index (ref), ReactFeatureFlags (copy), NoLanes (copy), ReactCurrentDispatcher (copy), Current2 (ref), Current1 (ref), Current (ref), Data (copy), Data1 (copy), Flag1 (ref), Error1 (copy), Alternate1 (ref), v1 (ref), v3 (ref), Data2 (copy), ContextOnlyDispatcher (copy), EnableHookDoubleBuffering (copy), Next (ref), LastEffect (ref), v2 (ref), Flag (ref), GetComponentNameFunction (copy)
	Value = p6
	Alternate = p3
	
	if Dev then
		List = if p2 == nil then nil else p2._debugHookTypes
		Index = 0
	end
	if ReactFeatureFlags.enableWorkLoopTrims then
		if p3.memoizedState ~= nil then
			p3.memoizedState = nil
		end
		if p3.updateQueue ~= nil then
			p3.updateQueue = nil
		end
	else
		p3.memoizedState = nil
		p3.updateQueue = nil
	end
	p3.lanes = NoLanes
	
	if Dev then
		if p2 == nil or p2.memoizedState == nil then
			if List == nil then
				ReactCurrentDispatcher.current = Current
			else
				ReactCurrentDispatcher.current = Current1
			end
		else
			ReactCurrentDispatcher.current = Current2
		end
	else
		ReactCurrentDispatcher.current = (p2 == nil or p2.memoizedState == nil) and Data or Data1
	end
	local CallbackResult = Callback(p4, p5)
	
	if Flag1 then
		local Count = 0
		repeat
			Flag1 = false
			if Count >= 25 then
				error(Error1.new("Too many re-renders. React limits the number of renders to prevent an infinite loop."))
			end
			Count += 1
			Alternate1 = nil
			v1 = nil
			p3.updateQueue = nil
			
			if Dev then
				Index = 0
			end
			ReactCurrentDispatcher.current = Dev and v3 or Data2
			CallbackResult = Callback(p4, p5)
		until not Flag1
	end
	ReactCurrentDispatcher.current = ContextOnlyDispatcher
	
	if Dev then
		p3._debugHookTypes = List
	end
	local HasNext: boolean = Alternate1 ~= nil and Alternate1.next ~= nil
	Value = NoLanes
	Alternate = nil
	Alternate1 = nil
	v1 = nil
	
	if EnableHookDoubleBuffering then
		Next = nil
		LastEffect = nil
	end
	if Dev then
		v2 = nil
		List = nil
		Index = 0
	end
	Flag = false
	
	if HasNext then
		local v4 = "unknown"
		
		if CallbackResult and CallbackResult.type then
			v4 = GetComponentNameFunction(CallbackResult.type) or v4
		end
		error(Error1.new("Rendered fewer hooks than expected. This may be caused by an accidental " .. "early return statement. Inside '" .. v4 .. "'"))
	end
	return CallbackResult
end

return Module