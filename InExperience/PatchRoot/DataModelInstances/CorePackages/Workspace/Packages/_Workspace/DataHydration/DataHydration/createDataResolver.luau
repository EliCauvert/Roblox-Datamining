-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.6ms ]]

local Players = game:GetService("Players")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(DataHydration.DataHydrationTypes)
local DataHydrationUtilsModule = require(DataHydration.DataHydrationUtils)
local GetLocalPlayerUserIdFunction = DataHydrationUtilsModule.getLocalPlayerUserId
local ObserveLocalPlayerUserIdFunction = DataHydrationUtilsModule.observeLocalPlayerUserId
local CreateRequestQueueModule = require(DataHydration.createRequestQueue)
local CreateMutationLayerModule = require(DataHydration.createMutationLayer)
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset
local FFlagSduiReleaseSearchResultsPageState = require(Parent.SharedFlags).FFlagSduiReleaseSearchResultsPageState
local FFlagBuildExperienceMonetizationMultiKindModule = require(DataHydration.Flags.FFlagBuildExperienceMonetizationMultiKind)
local FFlagDataHydrationAccountResetGenerationModule = require(DataHydration.Flags.FFlagDataHydrationAccountResetGeneration)
local FFlagBuildExperienceMonetizationMultiKindModule1 = FFlagBuildExperienceMonetizationMultiKindModule or FFlagDataHydrationAccountResetGenerationModule
local LuaAppDataHydrationDefaultBatchSize = game:DefineFastInt("LuaAppDataHydrationDefaultBatchSize", 50)
local LuaAppDataHydrationQueueProcessDelaySec = game:DefineFastInt("LuaAppDataHydrationQueueProcessDelaySec", 1)
local LuaAppDataHydrationDefaultRequestTimeoutSec = game:DefineFastInt("LuaAppDataHydrationDefaultRequestTimeoutSec", 30)

return function(p1)
	-- upvalues: LuaAppDataHydrationDefaultBatchSize (copy), LuaAppDataHydrationQueueProcessDelaySec (copy), LuaAppDataHydrationDefaultRequestTimeoutSec (copy), CreateRequestQueueModule (copy), GetLocalPlayerUserIdFunction (copy), FFlagDataHydrationAccountReset (copy), SignalsModule (copy), FFlagBuildExperienceMonetizationMultiKindModule1 (copy), CreateMutationLayerModule (copy), PromiseModule (copy), ObserveLocalPlayerUserIdFunction (copy), Players (copy), FFlagSduiReleaseSearchResultsPageState (copy)
	local NoSupportsMultiGet = p1.supportsMultiGet == nil or p1.supportsMultiGet
	local RequestBatchSize = if p1.requestBatchSize then if NoSupportsMultiGet or p1.requestBatchSize then p1.requestBatchSize else 1 elseif NoSupportsMultiGet or p1.requestBatchSize then LuaAppDataHydrationDefaultBatchSize else 1
	local QueueProcessDelaySec = if p1.queueProcessDelaySec then if NoSupportsMultiGet or p1.queueProcessDelaySec then p1.queueProcessDelaySec else 0 elseif NoSupportsMultiGet or p1.queueProcessDelaySec then LuaAppDataHydrationQueueProcessDelaySec else 0
	local RequestTimeoutSec = p1.requestTimeoutSec or LuaAppDataHydrationDefaultRequestTimeoutSec
	local Cache = p1.cache
	local RequestQueueModule = CreateRequestQueueModule()
	local T = {}
	local T1 = {}
	local DelayedThread = nil
	local LocalPlayerUserId = GetLocalPlayerUserIdFunction()
	local Callback1 = nil
	local Callback2 = nil
	local Callback = nil
	local Callback3 = nil
	
	if FFlagDataHydrationAccountReset then
		Callback1, Callback2 = SignalsModule.createSignal(0)
	end
	if FFlagBuildExperienceMonetizationMultiKindModule1 then
		Callback, Callback3 = SignalsModule.createSignal(0)
	end
	local MutationLayerModule = if p1.supportsMutations then CreateMutationLayerModule() else nil
	
	local function FORCE_FETCH(): boolean
		return true
	end
	
	local function logError(p2) --[[ Line: 91 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: p1 (copy)
		if p1.logError then
			p1.logError(p2)
		end
	end
	
	local function isCurrentRequest(p2, p3): boolean
		-- upvalues: Callback1 (ref), GetLocalPlayerUserIdFunction (upval)
		return p3 == Callback1(false) and p2 == GetLocalPlayerUserIdFunction()
	end
	
	local function snapshotEpochs(List)
		-- upvalues: T1 (copy)
		local T = {}
		
		for _, Value in List do
			T[Value] = T1[Value] or 0
		end
		return T
	end
	
	local function filterCurrentIds(List, p2)
		-- upvalues: T1 (copy)
		local List1 = {}
		
		for _, Value in List do
			if p2[Value] == (T1[Value] or 0) then
				table.insert(List1, Value)
			end
		end
		return List1
	end
	
	local function handleFailure(Message, PopResult, p3, p4, p5)
		-- upvalues: FFlagDataHydrationAccountReset (upval), Callback1 (ref), GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (ref), filterCurrentIds (copy), p1 (copy), T (ref), Cache (copy), MutationLayerModule (ref), logError (copy)
		if FFlagDataHydrationAccountReset then
			if p4 ~= Callback1(false) or p3 ~= GetLocalPlayerUserIdFunction() then return end
		elseif p3 ~= LocalPlayerUserId then
			return
		end
		local FilterCurrentIdsResult = filterCurrentIds(PopResult, p5)
		
		if #FilterCurrentIdsResult == 0 then return end
		logError(Message)
		for _, Value in FilterCurrentIdsResult do
			T[Value] = nil
		end
		Cache.markItemsAsFailed(FilterCurrentIdsResult)
		
		if MutationLayerModule then
			MutationLayerModule.drainCommitted(FilterCurrentIdsResult, Cache.updateItem)
		end
	end
	
	local function handleSuccess(List, PopResult, p6, p7, p8)
		-- upvalues: FFlagDataHydrationAccountReset (upval), Callback1 (ref), GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (ref), filterCurrentIds (copy), T1 (copy), T (ref), p1 (copy), Cache (copy), MutationLayerModule (ref), handleFailure (copy)
		if FFlagDataHydrationAccountReset then
			if p7 ~= Callback1(false) or p6 ~= GetLocalPlayerUserIdFunction() then return end
		elseif p6 ~= LocalPlayerUserId then
			return
		end
		local FilterCurrentIdsResult = filterCurrentIds(PopResult, p8)
		local T2 = {}
		
		for i, Value in List do
			if p8[i] == nil or p8[i] == (T1[i] or 0) then
				T2[i] = Value
			end
		end
		for i, _ in T2 do
			T[i] = nil
		end
		if p1.replaceItems then
			Cache.replaceItems(T2)
		else
			Cache.updateItems(T2)
		end
		local List1 = {}
		
		for _, Value in FilterCurrentIdsResult do
			if T2[Value] == nil then
				if MutationLayerModule and MutationLayerModule.isCommitted(Value) then
					T[Value] = nil
				else
					table.insert(List1, Value)
				end
			end
		end
		if MutationLayerModule then
			MutationLayerModule.drainCommitted(FilterCurrentIdsResult, Cache.updateItem)
		end
		if #List1 > 0 then
			handleFailure("Items missing in response", List1, p6, p7, p8)
		end
	end
	
	local function scheduleFetch() --[[ Line: 217 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: DelayedThread (ref), RequestQueueModule (copy), QueueProcessDelaySec (ref), LocalPlayerUserId (ref), FFlagDataHydrationAccountReset (upval), Callback1 (ref), RequestBatchSize (ref), T (ref), T1 (copy), Cache (copy), RequestTimeoutSec (copy), p1 (copy), handleFailure (copy), NoSupportsMultiGet (copy), PromiseModule (upval), handleSuccess (copy), scheduleFetch (copy)
		if DelayedThread == nil and not RequestQueueModule.isEmpty() then
			DelayedThread = task.delay(QueueProcessDelaySec, function()
				-- upvalues: LocalPlayerUserId (upval), FFlagDataHydrationAccountReset (upval), Callback1 (upval), DelayedThread (upval), RequestQueueModule (upval), RequestBatchSize (upval), T (upval), T1 (upval), Cache (upval), RequestTimeoutSec (upval), p1 (upval), handleFailure (upval), NoSupportsMultiGet (upval), PromiseModule (upval), handleSuccess (upval), scheduleFetch (upval)
				local v1 = LocalPlayerUserId
				local v2 = if FFlagDataHydrationAccountReset then Callback1(false) else nil
				DelayedThread = nil
				
				if RequestQueueModule.isEmpty() then return end
				local PopResult = RequestQueueModule.pop(RequestBatchSize)
				
				for _, Value in PopResult do
					T[Value] = true
				end
				local T2 = {}
				
				for _, Value1 in PopResult do
					T2[Value1] = T1[Value1] or 0
				end
				local Items = Cache.getItems(PopResult)
				local Flag = false
				local DelayedThread1 = task.delay(RequestTimeoutSec, function()
					-- upvalues: p1 (upval), Flag (ref), handleFailure (upval), RequestTimeoutSec (upval), PopResult (copy), v1 (copy), v2 (copy), T2 (copy)
					if p1.ignoreResponsesAfterTimeout then
						Flag = true
					end
					handleFailure(`No fetch response after {RequestTimeoutSec} sec`, PopResult, v1, v2, T2)
				end)
				local Success, Result = pcall(function()
					-- upvalues: NoSupportsMultiGet (upval), PopResult (copy), Items (copy), p1 (upval), PromiseModule (upval), Flag (ref), handleSuccess (upval), v1 (copy), v2 (copy), T2 (copy), DelayedThread1 (copy), handleFailure (upval)
					if NoSupportsMultiGet then
						p1.fetchFn(Items):andThen(function(Result)
							-- upvalues: Flag (upval), handleSuccess (upval), PopResult (upval), v1 (upval), v2 (upval), T2 (upval), DelayedThread1 (upval)
							if not Flag then
								handleSuccess(Result, PopResult, v1, v2, T2)
								task.cancel(DelayedThread1)
							end
						end):catch(function(Err)
							-- upvalues: Flag (upval), handleFailure (upval), PopResult (upval), v1 (upval), v2 (upval), T2 (upval), DelayedThread1 (upval)
							if not Flag then
								handleFailure(Err, PopResult, v1, v2, T2)
								task.cancel(DelayedThread1)
							end
						end)
						
						return
					end
					local Fns = {}
					
					for _, Value in PopResult do
						table.insert(Fns, p1.fetchFn(Value, Items[Value]))
					end
					PromiseModule.all(Fns):andThen(function(Result)
						-- upvalues: Flag (upval), PopResult (upval), handleSuccess (upval), v1 (upval), v2 (upval), T2 (upval), DelayedThread1 (upval)
						if Flag then return end
						local T1 = {}
						
						for i, Value in PopResult do
							T1[Value] = Result[i]
						end
						handleSuccess(T1, PopResult, v1, v2, T2)
						task.cancel(DelayedThread1)
					end):catch(function(Err)
						-- upvalues: Flag (upval), handleFailure (upval), PopResult (upval), v1 (upval), v2 (upval), T2 (upval), DelayedThread1 (upval)
						if not Flag then
							handleFailure(Err, PopResult, v1, v2, T2)
							task.cancel(DelayedThread1)
						end
					end)
				end)
				
				if not Success then
					handleFailure(Result, PopResult, v1, v2, T2)
					task.cancel(DelayedThread1)
				end
				scheduleFetch()
			end)
		end
	end
	
	local function isRequestInQueueOrInFlight(p9): boolean --[[ Line: 311 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: RequestQueueModule (copy), T (ref)
		return if RequestQueueModule.hasItem(p9) then true else T[p9] ~= nil
	end
	
	local function getAndFetchItems(p9, p10, p11)
		-- upvalues: Cache (copy), RequestQueueModule (copy), T (ref), DelayedThread (ref), QueueProcessDelaySec (ref), LocalPlayerUserId (ref), FFlagDataHydrationAccountReset (upval), Callback1 (ref), RequestBatchSize (ref), T1 (copy), RequestTimeoutSec (copy), p1 (copy), handleFailure (copy), NoSupportsMultiGet (copy), PromiseModule (upval), handleSuccess (copy), scheduleFetch (copy), isRequestInQueueOrInFlight (copy)
		local Items, Items2 = Cache.getItems(p9, p10, p11)
		local T2 = {}
		local List = {}
		
		for i, Item in Items do
			T2[i] = Item
			
			if Items2[i] and not isRequestInQueueOrInFlight(i) then
				RequestQueueModule.push(i)
				table.insert(List, i)
			end
		end
		if #List > 0 then
			Cache.resetFailedItems(List)
		end
		if not RequestQueueModule.isEmpty() and DelayedThread == nil then
			if RequestQueueModule.isEmpty() then
				return T2
			end
			DelayedThread = task.delay(QueueProcessDelaySec, function()
				-- upvalues: LocalPlayerUserId (upval), FFlagDataHydrationAccountReset (upval), Callback1 (upval), DelayedThread (upval), RequestQueueModule (upval), RequestBatchSize (upval), T (upval), T1 (upval), Cache (upval), RequestTimeoutSec (upval), p1 (upval), handleFailure (upval), NoSupportsMultiGet (upval), PromiseModule (upval), handleSuccess (upval), scheduleFetch (upval)
				local v3 = LocalPlayerUserId
				local v4 = if FFlagDataHydrationAccountReset then Callback1(false) else nil
				DelayedThread = nil
				
				if RequestQueueModule.isEmpty() then return end
				local PopResult = RequestQueueModule.pop(RequestBatchSize)
				
				for _, Value in PopResult do
					T[Value] = true
				end
				local T2 = {}
				
				for _, Value1 in PopResult do
					T2[Value1] = T1[Value1] or 0
				end
				local Items = Cache.getItems(PopResult)
				local Flag = false
				local DelayedThread1 = task.delay(RequestTimeoutSec, function()
					-- upvalues: p1 (upval), Flag (ref), handleFailure (upval), RequestTimeoutSec (upval), PopResult (copy), v3 (copy), v4 (copy), T2 (copy)
					if p1.ignoreResponsesAfterTimeout then
						Flag = true
					end
					handleFailure(`No fetch response after {RequestTimeoutSec} sec`, PopResult, v3, v4, T2)
				end)
				local Success, Result = pcall(function()
					-- upvalues: NoSupportsMultiGet (upval), PopResult (copy), Items (copy), p1 (upval), PromiseModule (upval), Flag (ref), handleSuccess (upval), v3 (copy), v4 (copy), T2 (copy), DelayedThread1 (copy), handleFailure (upval)
					if NoSupportsMultiGet then
						p1.fetchFn(Items):andThen(function(Result)
							-- upvalues: Flag (upval), handleSuccess (upval), PopResult (upval), v3 (upval), v4 (upval), T2 (upval), DelayedThread1 (upval)
							if not Flag then
								handleSuccess(Result, PopResult, v3, v4, T2)
								task.cancel(DelayedThread1)
							end
						end):catch(function(Err)
							-- upvalues: Flag (upval), handleFailure (upval), PopResult (upval), v3 (upval), v4 (upval), T2 (upval), DelayedThread1 (upval)
							if not Flag then
								handleFailure(Err, PopResult, v3, v4, T2)
								task.cancel(DelayedThread1)
							end
						end)
						
						return
					end
					local Fns = {}
					
					for _, Value in PopResult do
						table.insert(Fns, p1.fetchFn(Value, Items[Value]))
					end
					PromiseModule.all(Fns):andThen(function(Result)
						-- upvalues: Flag (upval), PopResult (upval), handleSuccess (upval), v3 (upval), v4 (upval), T2 (upval), DelayedThread1 (upval)
						if Flag then return end
						local T1 = {}
						
						for i, Value in PopResult do
							T1[Value] = Result[i]
						end
						handleSuccess(T1, PopResult, v3, v4, T2)
						task.cancel(DelayedThread1)
					end):catch(function(Err)
						-- upvalues: Flag (upval), handleFailure (upval), PopResult (upval), v3 (upval), v4 (upval), T2 (upval), DelayedThread1 (upval)
						if not Flag then
							handleFailure(Err, PopResult, v3, v4, T2)
							task.cancel(DelayedThread1)
						end
					end)
				end)
				
				if not Success then
					handleFailure(Result, PopResult, v3, v4, T2)
					task.cancel(DelayedThread1)
				end
				scheduleFetch()
			end)
		end
		return T2
	end
	
	local function getAndFetchItem(p12, p13, p14)
		-- upvalues: Cache (copy), RequestQueueModule (copy), T (ref), DelayedThread (ref), QueueProcessDelaySec (ref), LocalPlayerUserId (ref), FFlagDataHydrationAccountReset (upval), Callback1 (ref), RequestBatchSize (ref), T1 (copy), RequestTimeoutSec (copy), p1 (copy), handleFailure (copy), NoSupportsMultiGet (copy), PromiseModule (upval), handleSuccess (copy), scheduleFetch (copy), isRequestInQueueOrInFlight (copy)
		local Item, Item2 = Cache.getItem(p12, p13, p14)
		
		if Item2 and not isRequestInQueueOrInFlight(p12) then
			Cache.resetFailedItem(p12)
			RequestQueueModule.push(p12)
		end
		if not RequestQueueModule.isEmpty() and DelayedThread == nil then
			if RequestQueueModule.isEmpty() then
				return Item, Item2
			end
			DelayedThread = task.delay(QueueProcessDelaySec, function()
				-- upvalues: LocalPlayerUserId (upval), FFlagDataHydrationAccountReset (upval), Callback1 (upval), DelayedThread (upval), RequestQueueModule (upval), RequestBatchSize (upval), T (upval), T1 (upval), Cache (upval), RequestTimeoutSec (upval), p1 (upval), handleFailure (upval), NoSupportsMultiGet (upval), PromiseModule (upval), handleSuccess (upval), scheduleFetch (upval)
				local v5 = LocalPlayerUserId
				local v6 = if FFlagDataHydrationAccountReset then Callback1(false) else nil
				DelayedThread = nil
				
				if RequestQueueModule.isEmpty() then return end
				local PopResult = RequestQueueModule.pop(RequestBatchSize)
				
				for _, Value in PopResult do
					T[Value] = true
				end
				local T2 = {}
				
				for _, Value1 in PopResult do
					T2[Value1] = T1[Value1] or 0
				end
				local Items = Cache.getItems(PopResult)
				local Flag = false
				local DelayedThread1 = task.delay(RequestTimeoutSec, function()
					-- upvalues: p1 (upval), Flag (ref), handleFailure (upval), RequestTimeoutSec (upval), PopResult (copy), v5 (copy), v6 (copy), T2 (copy)
					if p1.ignoreResponsesAfterTimeout then
						Flag = true
					end
					handleFailure(`No fetch response after {RequestTimeoutSec} sec`, PopResult, v5, v6, T2)
				end)
				local Success, Result = pcall(function()
					-- upvalues: NoSupportsMultiGet (upval), PopResult (copy), Items (copy), p1 (upval), PromiseModule (upval), Flag (ref), handleSuccess (upval), v5 (copy), v6 (copy), T2 (copy), DelayedThread1 (copy), handleFailure (upval)
					if NoSupportsMultiGet then
						p1.fetchFn(Items):andThen(function(Result)
							-- upvalues: Flag (upval), handleSuccess (upval), PopResult (upval), v5 (upval), v6 (upval), T2 (upval), DelayedThread1 (upval)
							if not Flag then
								handleSuccess(Result, PopResult, v5, v6, T2)
								task.cancel(DelayedThread1)
							end
						end):catch(function(Err)
							-- upvalues: Flag (upval), handleFailure (upval), PopResult (upval), v5 (upval), v6 (upval), T2 (upval), DelayedThread1 (upval)
							if not Flag then
								handleFailure(Err, PopResult, v5, v6, T2)
								task.cancel(DelayedThread1)
							end
						end)
						
						return
					end
					local Fns = {}
					
					for _, Value in PopResult do
						table.insert(Fns, p1.fetchFn(Value, Items[Value]))
					end
					PromiseModule.all(Fns):andThen(function(Result)
						-- upvalues: Flag (upval), PopResult (upval), handleSuccess (upval), v5 (upval), v6 (upval), T2 (upval), DelayedThread1 (upval)
						if Flag then return end
						local T1 = {}
						
						for i, Value in PopResult do
							T1[Value] = Result[i]
						end
						handleSuccess(T1, PopResult, v5, v6, T2)
						task.cancel(DelayedThread1)
					end):catch(function(Err)
						-- upvalues: Flag (upval), handleFailure (upval), PopResult (upval), v5 (upval), v6 (upval), T2 (upval), DelayedThread1 (upval)
						if not Flag then
							handleFailure(Err, PopResult, v5, v6, T2)
							task.cancel(DelayedThread1)
						end
					end)
				end)
				
				if not Success then
					handleFailure(Result, PopResult, v5, v6, T2)
					task.cancel(DelayedThread1)
				end
				scheduleFetch()
			end)
		end
		return Item, Item2
	end
	
	local function getCachedItem(p15)
		-- upvalues: Cache (copy)
		return Cache.getItem(p15)
	end
	
	local function getCachedItems(p15)
		-- upvalues: Cache (copy)
		return Cache.getItems(p15)
	end
	
	local function fetchItem(p15, p16)
		-- upvalues: getAndFetchItem (copy), FORCE_FETCH (copy)
		return getAndFetchItem(p15, p16 or FORCE_FETCH)
	end
	
	local function fetchItems(p15, p16)
		-- upvalues: getAndFetchItems (copy), FORCE_FETCH (copy)
		return (getAndFetchItems(p15, p16 or FORCE_FETCH))
	end
	
	local function refetchItem(Key)
		-- upvalues: T1 (copy), T (ref), Cache (copy), RequestQueueModule (copy), DelayedThread (ref), QueueProcessDelaySec (ref), LocalPlayerUserId (ref), FFlagDataHydrationAccountReset (upval), Callback1 (ref), RequestBatchSize (ref), RequestTimeoutSec (copy), p1 (copy), handleFailure (copy), NoSupportsMultiGet (copy), PromiseModule (upval), handleSuccess (copy), scheduleFetch (copy)
		T1[Key] = (T1[Key] or 0) + 1
		T[Key] = nil
		Cache.resetFailedItem(Key)
		
		if not RequestQueueModule.hasItem(Key) then
			RequestQueueModule.push(Key)
		end
		scheduleFetch()
		return Cache.getItem(Key)
	end
	
	local function releaseItem(Key)
		-- upvalues: RequestQueueModule (copy), T (ref), T1 (copy), Cache (copy)
		RequestQueueModule.remove(Key)
		
		if T[Key] then
			T[Key] = nil
			T1[Key] = (T1[Key] or 0) + 1
		end
		if Cache.removeItem then
			Cache.removeItem(Key)
		end
	end
	
	local function clearResolverState(IsKeepCacheOnAccountReset)
		-- upvalues: FFlagDataHydrationAccountReset (upval), Callback2 (ref), Callback1 (ref), DelayedThread (ref), T (ref), RequestQueueModule (copy), MutationLayerModule (ref), p1 (copy), Cache (copy)
		if FFlagDataHydrationAccountReset then
			Callback2(Callback1(false) + 1)
		end
		if DelayedThread then
			task.cancel(DelayedThread)
			DelayedThread = nil
		end
		T = {}
		
		if FFlagDataHydrationAccountReset then
			RequestQueueModule.clear()
			
			if MutationLayerModule then
				MutationLayerModule.clearAll()
			end
			if p1.onBeforeClear then
				p1.onBeforeClear()
			end
			if not IsKeepCacheOnAccountReset then
				Cache.clear()
			end
			if p1.onClear then
				p1.onClear()
			end
		else
			Cache.clear()
			RequestQueueModule.clear()
			
			if MutationLayerModule then
				MutationLayerModule.clearAll()
			end
			if p1.onClear then
				p1.onClear()
			end
		end
	end
	
	local function clear() --[[ Line: 435 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: clearResolverState (copy)
		clearResolverState(false)
	end
	
	local Connection = nil
	local Callback4 = nil
	
	if FFlagDataHydrationAccountReset then
		Callback4 = ObserveLocalPlayerUserIdFunction(function(p15)
			-- upvalues: LocalPlayerUserId (ref), clearResolverState (copy), p1 (copy), FFlagBuildExperienceMonetizationMultiKindModule1 (upval), Callback3 (ref), Callback (ref)
			LocalPlayerUserId = p15
			clearResolverState(p1.keepCacheOnAccountReset == true)
			
			if FFlagBuildExperienceMonetizationMultiKindModule1 then
				Callback3(Callback(false) + 1)
			end
		end)
	else
		Connection = Players:GetPropertyChangedSignal("LocalPlayer"):Connect(function()
			-- upvalues: GetLocalPlayerUserIdFunction (upval), LocalPlayerUserId (ref), clearResolverState (copy), FFlagBuildExperienceMonetizationMultiKindModule1 (upval), Callback3 (ref), Callback (ref), clear (copy)
			local LocalPlayerUserId1 = GetLocalPlayerUserIdFunction()
			
			if LocalPlayerUserId1 ~= LocalPlayerUserId then
				LocalPlayerUserId = LocalPlayerUserId1
				clear()
				
				if FFlagBuildExperienceMonetizationMultiKindModule1 then
					Callback3(Callback(false) + 1)
				end
			end
		end)
	end
	local Data = {
		getAndFetchItems = getAndFetchItems,
		getAndFetchItem = getAndFetchItem,
		getCachedItem = getCachedItem,
		getCachedItems = getCachedItems,
		fetchItem = fetchItem,
		fetchItems = fetchItems,
		refetchItem = refetchItem,
		isRequestInQueueOrInFlight = isRequestInQueueOrInFlight,
		releaseItem = if FFlagSduiReleaseSearchResultsPageState then releaseItem else nil,
		dispose = function()
			-- upvalues: Callback4 (ref), Connection (ref), FFlagDataHydrationAccountReset (upval), clearResolverState (copy), Cache (copy), clear (copy)
			if Callback4 then
				Callback4()
				Callback4 = nil
			end
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
			if FFlagDataHydrationAccountReset then
				clear()
			end
			Cache.dispose()
		end,
		clear = clear,
		getAccountGeneration = if FFlagDataHydrationAccountReset then Callback1 else nil,
		getAccountResetGeneration = if FFlagBuildExperienceMonetizationMultiKindModule1 then Callback else nil,
		isCurrentRequest = if FFlagDataHydrationAccountReset then isCurrentRequest else nil
	}
	
	if MutationLayerModule then
		function Data.getOptimisticCachedItem(p15)
			-- upvalues: Cache (copy), MutationLayerModule (ref)
			local Item, Item2 = Cache.getItem(p15)
			
			return MutationLayerModule.getMergedResult(p15, Item), Item2
		end
		
		function Data.getOptimisticCachedItems(p15)
			-- upvalues: Cache (copy), MutationLayerModule (ref)
			local Items, Items2 = Cache.getItems(p15)
			local MergedResults = {}
			
			for i, Item in Items do
				MergedResults[i] = MutationLayerModule.getMergedResult(i, Item)
			end
			return MergedResults, Items2
		end
		
		function Data.getOptimisticAndFetchItem(p16, p17, p18)
			-- upvalues: getAndFetchItem (copy), MutationLayerModule (ref)
			local AndFetchItem, AndFetchItem2 = getAndFetchItem(p16, p17, p18)
			
			return MutationLayerModule.getMergedResult(p16, AndFetchItem), AndFetchItem2
		end
		
		function Data.getOptimisticAndFetchItems(p16, p17, p18)
			-- upvalues: getAndFetchItems (copy), MutationLayerModule (ref)
			local MergedResults = {}
			
			for i, Value in getAndFetchItems(p16, p17, p18) do
				MergedResults[i] = MutationLayerModule.getMergedResult(i, Value)
			end
			return MergedResults
		end
		
		function Data.setMutation(p19, p20)
			-- upvalues: MutationLayerModule (ref)
			MutationLayerModule.set(p19, p20)
		end
		
		function Data.clearMutation(p19)
			-- upvalues: MutationLayerModule (ref)
			MutationLayerModule.clear(p19)
		end
		
		function Data.commitMutation(p19)
			-- upvalues: RequestQueueModule (copy), T (ref), MutationLayerModule (ref), Cache (copy), isRequestInQueueOrInFlight (copy)
			if isRequestInQueueOrInFlight(p19) then
				MutationLayerModule.markCommitted(p19)
				
				return
			end
			local GetResult = MutationLayerModule.get(p19)
			
			if GetResult ~= nil then
				Cache.updateItem(p19, GetResult)
			end
			MutationLayerModule.clear(p19)
		end
	end
	return Data
end