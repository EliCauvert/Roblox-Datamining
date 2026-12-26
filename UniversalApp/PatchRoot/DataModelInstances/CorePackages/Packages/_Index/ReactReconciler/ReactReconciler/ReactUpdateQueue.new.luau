-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.9ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local Object = require(Parent.LuauPolyfill).Object
local Dev = ReactGlobalsModule.__DEV__
local Yolo = ReactGlobalsModule.__YOLO__
local Console = require(Parent.Shared).console
local _ = require(script.Parent.ReactInternalTypes)
local ReactFiberLaneModule = require(script.Parent.ReactFiberLane)
local NoLane = ReactFiberLaneModule.NoLane
local NoLanes = ReactFiberLaneModule.NoLanes
local IsSubsetOfLanesFunction = ReactFiberLaneModule.isSubsetOfLanes
local MergeLanesFunction = ReactFiberLaneModule.mergeLanes
local ReactFiberNewContextNewModule = nil

local function enterDisallowedContextReadInDEV() --[[ Line: 115 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ReactFiberNewContextNewModule (ref)
	if not ReactFiberNewContextNewModule then
		ReactFiberNewContextNewModule = require(script.Parent["ReactFiberNewContext.new"])
	end
	ReactFiberNewContextNewModule.enterDisallowedContextReadInDEV()
end

local function exitDisallowedContextReadInDEV() --[[ Line: 121 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ReactFiberNewContextNewModule (ref)
	if not ReactFiberNewContextNewModule then
		ReactFiberNewContextNewModule = require(script.Parent["ReactFiberNewContext.new"])
	end
	ReactFiberNewContextNewModule.exitDisallowedContextReadInDEV()
end

local ReactFiberFlagsModule = require(script.Parent.ReactFiberFlags)
local Callback = ReactFiberFlagsModule.Callback
local ShouldCapture = ReactFiberFlagsModule.ShouldCapture
local DidCapture = ReactFiberFlagsModule.DidCapture
local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
local DebugRenderPhaseSideEffectsForStrictMode = ReactFeatureFlags.debugRenderPhaseSideEffectsForStrictMode
local EnableAllocationTrims = ReactFeatureFlags.enableAllocationTrims
local StrictMode = require(script.Parent.ReactTypeOfMode).StrictMode
local MarkSkippedUpdateLanesFunction = require(script.Parent.ReactFiberWorkInProgress).markSkippedUpdateLanes
local DescribeError = require(Parent.Shared).describeError
local ConsolePatchingDev = require(Parent.Shared).ConsolePatchingDev
local DisableLogsFunction = ConsolePatchingDev.disableLogs
local ReenableLogsFunction = ConsolePatchingDev.reenableLogs
local Module = {
	UpdateState = 0,
	ReplaceState = 1,
	ForceUpdate = 2,
	CaptureUpdate = 3
}
local Flag = false
local Flag1: boolean? = nil
local Shared = nil

if Dev then
	Flag1 = false
	Shared = nil
	
	function Module.resetCurrentlyProcessingQueue()
		-- upvalues: Shared (ref)
		Shared = nil
	end
end
local Buffer = table.create(210)
local Index = 210

for i = 1, 210 do
	Buffer[i] = {
		eventTime = -1,
		lane = -1,
		tag = -1,
		payload = nil,
		callback = nil,
		next = nil
	}
end
function Module.initializeUpdateQueue(p1)
	p1.updateQueue = {
		firstBaseUpdate = nil,
		lastBaseUpdate = nil,
		effects = nil,
		baseState = p1.memoizedState,
		shared = { pending = nil }
	}
end

function Module.cloneUpdateQueue(p1, p2)
	local UpdateQueue = p1.updateQueue
	
	if p2.updateQueue == UpdateQueue then
		p2.updateQueue = table.clone(UpdateQueue)
	end
end

function Module.createUpdate(EventTime, Lane, Payload, Callback)
	-- upvalues: Index (ref), Buffer (copy)
	if Index > 0 then
		local BufferEntry = Buffer[Index]
		Buffer[Index] = nil
		Index -= 1
		BufferEntry.eventTime = EventTime
		BufferEntry.lane = Lane
		BufferEntry.tag = 0
		BufferEntry.payload = Payload
		BufferEntry.callback = Callback
		
		return BufferEntry
	else
		return {
			tag = 0,
			next = nil,
			eventTime = EventTime,
			lane = Lane,
			payload = Payload,
			callback = Callback
		}
	end
end

function Module.enqueueUpdate(p1, Pending)
	-- upvalues: Dev (copy), Shared (ref), Flag1 (ref), Console (copy)
	local UpdateQueue = p1.updateQueue
	
	if UpdateQueue == nil then return end
	local Shared1 = UpdateQueue.shared
	local Pending1 = Shared1.pending
	
	if Pending1 == nil then
		Pending.next = Pending
	else
		Pending.next = Pending1.next
		Pending1.next = Pending
	end
	Shared1.pending = Pending
	
	if Dev and Shared == Shared1 and not Flag1 then
		Console.error("An update (setState, replaceState, or forceUpdate) was scheduled from inside an update function. Update functions should be pure, with zero side-effects. Consider using componentDidUpdate or a callback.")
		Flag1 = true
	end
end

function Module.enqueueCapturedUpdate(p1, LastBaseUpdate)
	local UpdateQueue = p1.updateQueue
	local Alternate = p1.alternate
	
	if Alternate ~= nil then
		local UpdateQueue1 = Alternate.updateQueue
		
		if UpdateQueue == UpdateQueue1 then
			local FirstBaseUpdate = nil
			local v1 = nil
			local FirstBaseUpdate1 = UpdateQueue.firstBaseUpdate
			local LastBaseUpdate2 = nil
			
			if FirstBaseUpdate1 == nil then
				LastBaseUpdate2 = LastBaseUpdate
				FirstBaseUpdate = LastBaseUpdate
			else
				local Next = FirstBaseUpdate1
				repeat
					local Data = {
						next = nil,
						eventTime = Next.eventTime,
						lane = Next.lane,
						tag = Next.tag,
						payload = Next.payload,
						callback = Next.callback
					}
					if v1 == nil then
						v1 = Data
						FirstBaseUpdate = Data
					else
						v1.next = Data
						v1 = Data
					end
					Next = Next.next
				until Next == nil
				if v1 == nil then
					LastBaseUpdate2 = LastBaseUpdate
					FirstBaseUpdate = LastBaseUpdate
				else
					v1.next = LastBaseUpdate
					LastBaseUpdate2 = LastBaseUpdate
				end
			end
			UpdateQueue = {
				baseState = UpdateQueue1.baseState,
				firstBaseUpdate = FirstBaseUpdate,
				lastBaseUpdate = LastBaseUpdate2,
				shared = UpdateQueue1.shared,
				effects = UpdateQueue1.effects
			}
			p1.updateQueue = UpdateQueue
			
			return
		end
	end
	local LastBaseUpdate1 = UpdateQueue.lastBaseUpdate
	
	if LastBaseUpdate1 == nil then
		UpdateQueue.firstBaseUpdate = LastBaseUpdate
	else
		LastBaseUpdate1.next = LastBaseUpdate
	end
	UpdateQueue.lastBaseUpdate = LastBaseUpdate
end

local function getStateFromUpdate(p1, _, Update, Tbl, p2, _)
	-- upvalues: Dev (copy), ReactFiberNewContextNewModule (ref), DebugRenderPhaseSideEffectsForStrictMode (copy), StrictMode (copy), DisableLogsFunction (copy), Yolo (copy), DescribeError (copy), ReenableLogsFunction (copy), ShouldCapture (copy), DidCapture (copy), EnableAllocationTrims (copy), Object (copy), Flag (ref), enterDisallowedContextReadInDEV (copy), exitDisallowedContextReadInDEV (copy)
	local Tag = Update.tag
	
	if Tag == 1 then
		local PayloadFunction1 = Update.payload
		
		if type(PayloadFunction1) ~= "function" then
			return PayloadFunction1
		end
		if Dev then
			enterDisallowedContextReadInDEV()
		end
		local PayloadResult = PayloadFunction1(Tbl, p2)
		
		if Dev then
			if DebugRenderPhaseSideEffectsForStrictMode and bit32.band(p1.mode, StrictMode) ~= 0 then
				DisableLogsFunction()
				local v1 = nil
				local Success = nil
				
				if Yolo then
					Success = true
					PayloadFunction1(Tbl, p2)
				else
					Success, v47 = xpcall(PayloadFunction1, DescribeError, Tbl, p2)
				end
				ReenableLogsFunction()
				
				if not Success then
					error(v1)
				end
			end
			exitDisallowedContextReadInDEV()
		end
		return PayloadResult
	elseif Tag == 3 or Tag == 0 then
		if Tag == 3 then
			p1.flags = bit32.bor(bit32.band(p1.flags, (bit32.bnot(ShouldCapture))), DidCapture)
		end
		local PayloadFunction = Update.payload
		local Payload = nil
		
		if type(PayloadFunction) == "function" then
			if Dev then
				enterDisallowedContextReadInDEV()
			end
			Payload = PayloadFunction(Tbl, p2)
			
			if Dev then
				if DebugRenderPhaseSideEffectsForStrictMode and bit32.band(p1.mode, StrictMode) ~= 0 then
					DisableLogsFunction()
					local v2 = nil
					local Success1 = nil
					
					if Yolo then
						Success1 = true
						PayloadFunction(Tbl, p2)
					else
						Success1, v50 = xpcall(PayloadFunction, DescribeError, Tbl, p2)
					end
					ReenableLogsFunction()
					
					if not Success1 then
						error(v2)
					end
				end
				exitDisallowedContextReadInDEV()
			end
		else
			Payload = PayloadFunction
		end
		if Payload == nil then
			return Tbl
		elseif EnableAllocationTrims then
			local Copy = if type(Tbl) == "table" and getmetatable(Tbl) == nil then table.clone(Tbl) else Object.assign({}, Tbl)
			
			return Object.assign(Copy, Payload)
		else
			return Object.assign({}, Tbl, Payload)
		end
	elseif Tag == 2 then
		Flag = true
		
		return Tbl
	else
		return Tbl
	end
end

Module.getStateFromUpdate = getStateFromUpdate

function Module.processUpdateQueue(p1, p2, p3, p4)
	-- upvalues: Flag (ref), Dev (copy), Shared (ref), NoLanes (copy), IsSubsetOfLanesFunction (copy), MergeLanesFunction (copy), NoLane (copy), getStateFromUpdate (copy), Callback (copy), MarkSkippedUpdateLanesFunction (copy)
	local UpdateQueue = p1.updateQueue
	Flag = false
	
	if Dev then
		Shared = UpdateQueue.shared
	end
	local FirstBaseUpdate = UpdateQueue.firstBaseUpdate
	local LastBaseUpdate = UpdateQueue.lastBaseUpdate
	local Pending = UpdateQueue.shared.pending
	
	if Pending ~= nil then
		UpdateQueue.shared.pending = nil
		local Next = Pending.next
		Pending.next = nil
		
		if LastBaseUpdate == nil then
			FirstBaseUpdate = Next
		else
			LastBaseUpdate.next = Next
		end
		local Alternate = p1.alternate
		
		if Alternate ~= nil then
			local UpdateQueue1 = Alternate.updateQueue
			local LastBaseUpdate1 = UpdateQueue1.lastBaseUpdate
			
			if LastBaseUpdate1 ~= Pending then
				if LastBaseUpdate1 == nil then
					UpdateQueue1.firstBaseUpdate = Next
				else
					LastBaseUpdate1.next = Next
				end
				UpdateQueue1.lastBaseUpdate = Pending
			end
		end
	end
	repeat
		if FirstBaseUpdate == nil then break end
		local BaseState = UpdateQueue.baseState
		local Lanes = NoLanes
		local BaseState1 = nil
		local FirstBaseUpdate1 = nil
		local LastBaseUpdate2 = nil
		local Next = FirstBaseUpdate
		while true do
			local Lane = Next.lane
			local EventTime = Next.eventTime
			if IsSubsetOfLanesFunction(p4, Lane) then
				if LastBaseUpdate2 ~= nil then
					local Data = {
						next = nil,
						eventTime = EventTime,
						lane = NoLane,
						tag = Next.tag,
						payload = Next.payload,
						callback = Next.callback
					}
					LastBaseUpdate2.next = Data
					LastBaseUpdate2 = Data
				end
				BaseState = getStateFromUpdate(p1, UpdateQueue, Next, BaseState, p2, p3)
				
				if Next.callback ~= nil and Next.lane ~= NoLane then
					p1.flags = bit32.bor(p1.flags, Callback)
					local Effects = UpdateQueue.effects
					
					if Effects == nil then
						UpdateQueue.effects = { Next }
					else
						table.insert(Effects, Next)
					end
				end
			else
				local Data = {
					next = nil,
					eventTime = EventTime,
					lane = Lane,
					tag = Next.tag,
					payload = Next.payload,
					callback = Next.callback
				}
				
				if LastBaseUpdate2 == nil then
					FirstBaseUpdate1 = Data
					LastBaseUpdate2 = Data
					BaseState1 = BaseState
				else
					LastBaseUpdate2.next = Data
					LastBaseUpdate2 = Data
				end
				Lanes = MergeLanesFunction(Lanes, Lane)
			end
			Next = Next.next
			
			if Next ~= nil then continue end
			local Pending1 = UpdateQueue.shared.pending
			
			if Pending1 == nil then break end
			local Next1 = Pending1.next
			Pending1.next = nil
			Next = Next1
			UpdateQueue.lastBaseUpdate = Pending1
			UpdateQueue.shared.pending = nil
		end
		if LastBaseUpdate2 == nil then
			BaseState1 = BaseState
		end
		UpdateQueue.baseState = BaseState1
		UpdateQueue.firstBaseUpdate = FirstBaseUpdate1
		UpdateQueue.lastBaseUpdate = LastBaseUpdate2
		MarkSkippedUpdateLanesFunction(Lanes)
		p1.lanes = Lanes
		p1.memoizedState = BaseState
	until true
	if Dev then
		Shared = nil
	end
end

local function callCallback(Callback: (any) -> (), p1) --[[ Line: 706 | Recovered 1 call inlined by the compiler ]]
	if type(Callback) ~= "function" then
		error(string.format("Invalid argument passed as callback. Expected a function. Instead received: %s", (tostring(Callback))))
	end
	Callback(p1)
end

function Module.resetHasForceUpdateBeforeProcessing()
	-- upvalues: Flag (ref)
	Flag = false
end

function Module.checkHasForceUpdateAfterProcessing()
	-- upvalues: Flag (ref)
	return Flag
end

function Module:commitUpdateQueue(p1, p2)
	-- upvalues: Buffer (copy), Index (ref), callCallback (copy)
	local Effects = p1.effects
	p1.effects = nil
	
	if Effects ~= nil then
		for _, Effect in Effects do
			local Callback: (any) -> () = Effect.callback
			
			if Callback ~= nil then
				callCallback(Callback, p2)
			end
			table.clear(Effect)
			table.insert(Buffer, Effect)
			Index += 1
		end
	end
end

return Module