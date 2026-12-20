local Parent = script:FindFirstAncestor("Data").Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local DataStatus = require(script.Parent.DataStatus).DataStatus
local ObserveIdentityModule = require(script.Parent.observeIdentity)
local CreateMutationLayerModule = require(script.Parent.createMutationLayer)
local CreateRequestQueueModule = require(script.Parent.createRequestQueue)

local function FORCE_FETCH(): boolean
	return true
end

return function(p1, p2)
	-- upvalues: HostFlagsModule (copy), CreateRequestQueueModule (copy), SignalsModule (copy), CreateMutationLayerModule (copy), ObserveIdentityModule (copy), PromiseModule (copy), DataStatus (copy), FORCE_FETCH (copy)
	local NoCanMultiGet = p2.canMultiGet == nil or p2.canMultiGet
	local HostFlagsModuleResult = HostFlagsModule(p1)
	local RequestBatchSize = p2.requestBatchSize or (if NoCanMultiGet then HostFlagsModuleResult.FIntLuaAppDataHydrationDefaultBatchSize else 1)
	local QueueProcessDelaySec = p2.queueProcessDelaySec or (if NoCanMultiGet then HostFlagsModuleResult.FIntLuaAppDataHydrationQueueProcessDelaySec else 0)
	local RequestTimeoutSec = p2.requestTimeoutSec or HostFlagsModuleResult.FIntLuaAppDataHydrationDefaultRequestTimeoutSec
	local Cache = p2.cache
	local RequestQueueModule = CreateRequestQueueModule()
	local Clock = p1.clock
	local Identity = p2.identity or "clear"
	
	local function currentUserId()
		-- upvalues: p1 (copy)
		return p1.identity.userId(false)
	end
	
	local t = {}
	local Tbl = {}
	local Tbl1 = {}
	
	local function notifySettled(Key, p3, p4)
		-- upvalues: Tbl (copy), Tbl1 (copy)
		local Entry = Tbl[Key]
		local Entry1 = Tbl1[Key]
		Tbl[Key] = nil
		Tbl1[Key] = nil
		
		if Entry then
			for _, value in Entry do
				value(p3, p4)
			end
		end
		if Entry1 then
			for _, value1 in Entry1 do
				value1()
			end
		end
	end
	
	local function notifyAllFailed(p5)
		-- upvalues: Tbl1 (copy), Tbl (copy), notifySettled (copy)
		table.clear(Tbl1)
		
		for i in table.clone(Tbl) do
			notifySettled(i, false, p5)
		end
	end
	
	local t1 = {}
	local Callback1: (() -> ())? = nil
	local Flag = false
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	local MutationLayerModule = if p2.canMutate then CreateMutationLayerModule() else nil
	
	local function applyCommitted(p6, p7)
		-- upvalues: Cache (copy)
		Cache.updateItem(p6, p7)
	end
	
	local function _(p6)
		-- upvalues: p2 (copy)
		if p2.logError then
			p2.logError(p6)
		end
	end
	
	local _ = function(List)
		-- upvalues: t1 (copy)
		local t = {}
		
		for _, value in List do
			t[value] = t1[value] or 0
		end
		return t
	end
	
	local function filterCurrentIds(List, p6)
		-- upvalues: t1 (copy)
		local List1 = {}
		
		for _, value in List do
			if p6[value] == (t1[value] or 0) then
				table.insert(List1, value)
			end
		end
		return List1
	end
	
	local function handleFailure(Message, PopResult, UserIdResult, p7, p8)
		-- upvalues: Signal (copy), ObserveIdentityModule (upval), Identity (copy), currentUserId (copy), filterCurrentIds (copy), p2 (copy), t (ref), Cache (copy), MutationLayerModule (copy), applyCommitted (copy), notifySettled (copy)
		if p7 ~= Signal(false) or ObserveIdentityModule.identityTransition(Identity, UserIdResult, currentUserId()) ~= "none" then return end
		local FilterCurrentIdsResult = filterCurrentIds(PopResult, p8)
		
		if #FilterCurrentIdsResult == 0 then return end
		if p2.logError then
			p2.logError(Message)
		end
		for _, value in FilterCurrentIdsResult do
			t[value] = nil
		end
		Cache.markItemsAsFailed(FilterCurrentIdsResult)
		
		if MutationLayerModule then
			MutationLayerModule.drainCommitted(FilterCurrentIdsResult, applyCommitted)
		end
		for _, value1 in FilterCurrentIdsResult do
			notifySettled(value1, false, Message)
		end
	end
	
	local function handleSuccess(List, PopResult, UserIdResult, p9, p10)
		-- upvalues: Signal (copy), ObserveIdentityModule (upval), Identity (copy), currentUserId (copy), filterCurrentIds (copy), t1 (copy), t (ref), p2 (copy), Cache (copy), MutationLayerModule (copy), applyCommitted (copy), handleFailure (copy), notifySettled (copy)
		if p9 ~= Signal(false) or ObserveIdentityModule.identityTransition(Identity, UserIdResult, currentUserId()) ~= "none" then return end
		local FilterCurrentIdsResult = filterCurrentIds(PopResult, p10)
		local t2 = {}
		
		for i, value in List do
			if p10[i] == nil or p10[i] == (t1[i] or 0) then
				t2[i] = value
			end
		end
		for i1 in t2 do
			t[i1] = nil
		end
		if p2.shouldReplaceItems then
			Cache.replaceItems(t2)
		else
			Cache.updateItems(t2)
		end
		local List1 = {}
		
		for _, value1 in FilterCurrentIdsResult do
			if t2[value1] == nil then
				if MutationLayerModule and MutationLayerModule.isCommitted(value1) then
					t[value1] = nil
				else
					table.insert(List1, value1)
				end
			end
		end
		if MutationLayerModule then
			MutationLayerModule.drainCommitted(FilterCurrentIdsResult, applyCommitted)
		end
		if #List1 > 0 then
			handleFailure("Items missing in response", List1, UserIdResult, p9, p10)
		end
		for i2 in t2 do
			notifySettled(i2, true, nil)
		end
	end
	
	local Callback = nil
	
	local function processQueue()
		-- upvalues: p1 (copy), Signal (copy), Flag (ref), Callback1 (ref), RequestQueueModule (copy), RequestBatchSize (copy), t (ref), t1 (copy), Cache (copy), Clock (copy), RequestTimeoutSec (copy), p2 (copy), handleFailure (copy), handleSuccess (copy), NoCanMultiGet (copy), PromiseModule (upval), Callback (ref)
		local UserIdResult = p1.identity.userId(false)
		local SignalResult = Signal(false)
		Flag = false
		Callback1 = nil
		
		if RequestQueueModule.isEmpty() then return end
		local PopResult = RequestQueueModule.pop(RequestBatchSize)
		
		for _, value in PopResult do
			t[value] = true
		end
		local t3 = {}
		
		for _, value1 in PopResult do
			t3[value1] = t1[value1] or 0
		end
		local Items = Cache.getItems(PopResult)
		local Flag1 = false
		local Flag2 = false
		local DelayResult: () -> () = Clock.delay(RequestTimeoutSec, function()
			-- upvalues: Flag2 (ref), p2 (upval), Flag1 (ref), handleFailure (upval), RequestTimeoutSec (upval), PopResult (copy), UserIdResult (copy), SignalResult (copy), t3 (copy)
			if Flag2 then return end
			if p2.shouldIgnoreResponsesAfterTimeout then
				Flag1 = true
			end
			handleFailure(`No fetch response after {RequestTimeoutSec} sec`, PopResult, UserIdResult, SignalResult, t3)
		end)
		
		local function onSuccess(Result)
			-- upvalues: Flag1 (ref), Flag2 (ref), DelayResult (copy), handleSuccess (upval), PopResult (copy), UserIdResult (copy), SignalResult (copy), t3 (copy)
			if not Flag1 then
				Flag2 = true
				DelayResult()
				handleSuccess(Result, PopResult, UserIdResult, SignalResult, t3)
				
				return
			end
		end
		
		local function onFailure(Err)
			-- upvalues: Flag1 (ref), Flag2 (ref), DelayResult (copy), handleFailure (upval), PopResult (copy), UserIdResult (copy), SignalResult (copy), t3 (copy)
			if not Flag1 then
				Flag2 = true
				DelayResult()
				handleFailure(Err, PopResult, UserIdResult, SignalResult, t3)
				
				return
			end
		end
		
		local Success, Result = pcall(function()
			-- upvalues: NoCanMultiGet (upval), PopResult (copy), p2 (upval), Items (copy), PromiseModule (upval), Flag1 (ref), Flag2 (ref), DelayResult (copy), handleSuccess (upval), UserIdResult (copy), SignalResult (copy), t3 (copy), onFailure (copy), onSuccess (copy)
			if NoCanMultiGet then
				p2.fetchData(Items):andThen(onSuccess):catch(onFailure)
				
				return
			end
			local List = {}
			
			for _, value in PopResult do
				table.insert(List, p2.fetchData(value, Items[value]))
			end
			PromiseModule.all(List):andThen(function(Result)
				-- upvalues: PopResult (upval), Flag1 (upval), Flag2 (upval), DelayResult (upval), handleSuccess (upval), UserIdResult (upval), SignalResult (upval), t3 (upval)
				local t = {}
				
				for i, value in PopResult do
					t[value] = Result[i]
				end
				if not Flag1 then
					Flag2 = true
					DelayResult()
					handleSuccess(t, PopResult, UserIdResult, SignalResult, t3)
					
					return
				end
			end):catch(onFailure)
		end)
		
		if not Success and not Flag1 then
			Flag2 = true
			DelayResult()
			handleFailure(Result, PopResult, UserIdResult, SignalResult, t3)
		end
		Callback()
	end
	
	Callback = function()
		-- upvalues: Flag (ref), RequestQueueModule (copy), Clock (copy), QueueProcessDelaySec (copy), processQueue (copy), Callback1 (ref)
		if Flag or RequestQueueModule.isEmpty() then return end
		Flag = true
		local DelayResult = Clock.delay(QueueProcessDelaySec, processQueue)
		
		if Flag then
			Callback1 = DelayResult
		end
	end
	
	local function getAndFetchItems(p11, p12, p13)
		-- upvalues: Cache (copy), RequestQueueModule (copy), t (ref), Callback (ref)
		local Items, Items2 = Cache.getItems(p11, p12, p13)
		local t4 = {}
		local List = {}
		
		for i, item in Items do
			t4[i] = item
			
			if Items2[i] and (not RequestQueueModule.hasItem(i) and t[i] == nil) then
				RequestQueueModule.push(i)
				table.insert(List, i)
			end
		end
		if #List > 0 then
			Cache.resetFailedItems(List)
		end
		Callback()
		
		return t4
	end
	
	local function queueAndSettle(Key, p14, p15, Callback1: () -> ())
		-- upvalues: RequestQueueModule (copy), t (ref), Cache (copy), Callback (ref), DataStatus (upval), Tbl1 (copy)
		if p15 and (not RequestQueueModule.hasItem(Key) and t[Key] == nil) then
			Cache.resetFailedItem(Key)
			RequestQueueModule.push(Key)
		end
		Callback()
		
		if Callback1 then
			if p14.status(false) ~= DataStatus.NotReady then
				Callback1()
				
				return p14, p15
			end
			local Entry = Tbl1[Key]
			
			if Entry == nil then
				Tbl1[Key] = { Callback1 }
				
				return p14, p15
			end
			table.insert(Entry, Callback1)
		end
		return p14, p15
	end
	
	local function getAndFetchItem(p14, p15, p16, p17)
		-- upvalues: Cache (copy), queueAndSettle (copy)
		local Item, Item2 = Cache.getItem(p14, p15, p16)
		
		return queueAndSettle(p14, Item, Item2, p17)
	end
	
	local function fenceResolverState()
		-- upvalues: Signal2 (copy), Signal (copy), Callback1 (ref), Flag (ref), t (ref), RequestQueueModule (copy), notifyAllFailed (copy), MutationLayerModule (copy), p2 (copy)
		Signal2(Signal(false) + 1)
		
		if Callback1 then
			Callback1()
		end
		Callback1 = nil
		Flag = false
		t = {}
		RequestQueueModule.clear()
		notifyAllFailed("cleared")
		
		if MutationLayerModule then
			MutationLayerModule.clearAll()
		end
		if p2.onBeforeClear then
			p2.onBeforeClear()
		end
	end
	
	local _ = function()
		-- upvalues: p2 (copy)
		if p2.onClear then
			p2.onClear()
		end
	end
	
	local ObserveIdentityResult = ObserveIdentityModule.observeIdentity(p1.identity, Identity, {
		fence = fenceResolverState,
		clear = Cache.clear,
		fenced = function()
			-- upvalues: p2 (copy), Signal2_1 (copy), Signal1 (copy)
			if p2.onClear then
				p2.onClear()
			end
			Signal2_1(Signal1(false) + 1)
		end
	})
	local config = {
		getAndFetchItems = getAndFetchItems,
		getAndFetchItem = getAndFetchItem,
		getAndFetchItemForFields = function(p14, p15, p16)
			-- upvalues: Cache (copy), queueAndSettle (copy)
			local ItemForFields, ItemForFields2 = Cache.getItemForFields(p14, p15)
			
			return queueAndSettle(p14, ItemForFields, ItemForFields2, p16)
		end,
		getCachedItem = function(p14)
			-- upvalues: Cache (copy)
			return Cache.getItem(p14)
		end,
		getCachedItems = function(p14)
			-- upvalues: Cache (copy)
			return Cache.getItems(p14)
		end,
		fetchItem = function(p14, p15)
			-- upvalues: getAndFetchItem (copy), FORCE_FETCH (upval)
			return getAndFetchItem(p14, p15 or FORCE_FETCH)
		end,
		fetchItems = function(p14, p15)
			-- upvalues: getAndFetchItems (copy), FORCE_FETCH (upval)
			return (getAndFetchItems(p14, p15 or FORCE_FETCH))
		end,
		refetchItem = function(Key)
			-- upvalues: t4 (copy), t (ref), Cache (copy), RequestQueueModule (copy), Callback (ref)
			t4[Key] = (t4[Key] or 0) + 1
			t[Key] = nil
			Cache.resetFailedItem(Key)
			RequestQueueModule.push(Key)
			Callback()
			
			return Cache.getItem(Key)
		end,
		refetchItemAsync = function(p14)
			-- upvalues: PromiseModule (upval), Tbl (copy), Cache (copy), t4 (copy), t (ref), RequestQueueModule (copy), Callback (ref)
			return PromiseModule.new(function(Callback1, Callback2)
				-- upvalues: Tbl (upval), p14 (copy), Cache (upval), t4 (upval), t (upval), RequestQueueModule (upval), Callback (upval)
				local Entry = Tbl[p14]
				
				if Entry == nil then
					Entry = {}
					Tbl[p14] = Entry
				end
				table.insert(Entry, function(p15, p16)
					-- upvalues: Callback1 (copy), Cache (upval), p14 (upval), Callback2 (copy)
					if p15 then
						Callback1(Cache.getItem(p14).data(false))
						
						return
					else
						Callback2(p16)
					end
				end)
				t4[p14] = (t4[p14] or 0) + 1
				t[p14] = nil
				Cache.resetFailedItem(p14)
				RequestQueueModule.push(p14)
				Callback()
				local _ = Cache.getItem(p14)
			end)
		end,
		isRequestInQueueOrInFlight = function(p14)
			-- upvalues: RequestQueueModule (copy), t (ref)
			return RequestQueueModule.hasItem(p14) or t[p14] ~= nil
		end,
		releaseItem = function(Key)
			-- upvalues: Tbl1 (copy), notifySettled (copy), RequestQueueModule (copy), t (ref), t4 (copy), Cache (copy)
			Tbl1[Key] = nil
			notifySettled(Key, false, "released")
			RequestQueueModule.remove(Key)
			
			if t[Key] then
				t[Key] = nil
				t4[Key] = (t4[Key] or 0) + 1
			end
			if Cache.removeItem then
				Cache.removeItem(Key)
			end
		end,
		dispose = function()
			-- upvalues: ObserveIdentityResult (ref), fenceResolverState (copy), Cache (copy), p2 (copy)
			if ObserveIdentityResult then
				ObserveIdentityResult()
				ObserveIdentityResult = nil
			end
			fenceResolverState()
			Cache.clear()
			
			if p2.onClear then
				p2.onClear()
			end
			Cache.dispose()
		end,
		clear = function()
			-- upvalues: fenceResolverState (copy), Cache (copy), p2 (copy)
			fenceResolverState()
			Cache.clear()
			
			if p2.onClear then
				p2.onClear()
			end
		end,
		getAccountGeneration = Signal,
		getAccountResetGeneration = Signal1,
		isCurrentRequest = function(p14, p15): boolean
			-- upvalues: Signal (copy), ObserveIdentityModule (upval), Identity (copy), currentUserId (copy)
			return p15 == Signal(false) and ObserveIdentityModule.identityTransition(Identity, p14, currentUserId()) == "none"
		end
	}
	
	if MutationLayerModule then
		function config.getOptimisticCachedItem(p14)
			-- upvalues: Cache (copy), MutationLayerModule (copy)
			local Item, Item2 = Cache.getItem(p14)
			
			return MutationLayerModule.getMergedResult(p14, Item), Item2
		end
		
		function config.getOptimisticCachedItems(p14)
			-- upvalues: Cache (copy), MutationLayerModule (copy)
			local Items, Items2 = Cache.getItems(p14)
			local MergedResults = {}
			
			for i, item in Items do
				MergedResults[i] = MutationLayerModule.getMergedResult(i, item)
			end
			return MergedResults, Items2
		end
		
		function config.getOptimisticAndFetchItem(p15, p16, p17)
			-- upvalues: Cache (copy), RequestQueueModule (copy), t (ref), Callback (ref), MutationLayerModule (copy)
			local Item, Item2 = Cache.getItem(p15, p16, p17)
			
			if Item2 and (not RequestQueueModule.hasItem(p15) and t[p15] == nil) then
				Cache.resetFailedItem(p15)
				RequestQueueModule.push(p15)
			end
			Callback()
			
			return MutationLayerModule.getMergedResult(p15, Item), Item2
		end
		
		function config.getOptimisticAndFetchItems(p15, p16, p17)
			-- upvalues: getAndFetchItems (copy), MutationLayerModule (copy)
			local MergedResults = {}
			
			for i, value in getAndFetchItems(p15, p16, p17) do
				MergedResults[i] = MutationLayerModule.getMergedResult(i, value)
			end
			return MergedResults
		end
		
		function config.setMutation(p18, p19)
			-- upvalues: MutationLayerModule (copy)
			MutationLayerModule.set(p18, p19)
		end
		
		function config.clearMutation(p18)
			-- upvalues: MutationLayerModule (copy)
			MutationLayerModule.clear(p18)
		end
		
		function config.commitMutation(p18)
			-- upvalues: RequestQueueModule (copy), t (ref), MutationLayerModule (copy), Cache (copy)
			if RequestQueueModule.hasItem(p18) or t[p18] ~= nil then
				MutationLayerModule.markCommitted(p18)
				
				return
			end
			local GetResult = MutationLayerModule.get(p18)
			
			if GetResult ~= nil then
				Cache.updateItem(p18, GetResult)
			end
			MutationLayerModule.clear(p18)
		end
	end
	return config
end