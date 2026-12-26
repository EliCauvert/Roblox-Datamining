-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 16.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local CreateProxyFunction = SignalsExperimentalModule.createProxy
local ArraySetModule = require(AppChat.DataStructures.ArraySet)
local FFlagAppChatBatchMessageListPagePublicationModule = require(AppChat.Flags.FFlagAppChatBatchMessageListPagePublication)
local FFlagAppChatIncrementalPaginationProjectionModule = require(AppChat.Flags.FFlagAppChatIncrementalPaginationProjection)
local FFlagAppChatGroupedVariantNeighbourIdsModule = require(AppChat.Flags.FFlagAppChatGroupedVariantNeighbourIds)
local FFlagAppChatRefreshHistoryOnPush = require(Parent.SharedFlags).FFlagAppChatRefreshHistoryOnPush

local function newConversationOrdering()
	-- upvalues: ArraySetModule (copy)
	return { messageIds = ArraySetModule.new({}) }
end

local function newMessagePaginationMetadata()
	return {
		nextPageCursor = nil,
		isLoading = false,
		fetchedOldest = false
	}
end

return function()
	-- upvalues: CreateProxyFunction (copy), FFlagAppChatRefreshHistoryOnPush (copy), SignalsModule (copy), SignalsExperimentalModule (copy), ArraySetModule (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (copy), FFlagAppChatIncrementalPaginationProjectionModule (copy), CryoModule (copy), FFlagAppChatBatchMessageListPagePublicationModule (copy)
	local Proxy = CreateProxyFunction({})
	local Proxy1 = CreateProxyFunction({})
	local Proxy2 = CreateProxyFunction({})
	local Proxy3 = CreateProxyFunction({})
	local T = {}
	local T1 = {}
	local Revision = 0
	local Count = 0
	local Keys = {}
	local T2 = {}
	local T3 = if FFlagAppChatRefreshHistoryOnPush then {} else nil
	
	local function publishMutation(Key, Operation, Tbl, Tbl1, BoundaryMessageId)
		-- upvalues: Revision (ref), T (copy), SignalsModule (upval), T1 (copy), Count (ref), T2 (ref), Keys (ref)
		Revision += 1
		
		if T[Key] == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			T[Key] = Signal
			T1[Key] = Signal2
		end
		local Data = {
			operation = Operation,
			messageIds = table.clone(Tbl),
			insertedIds = table.clone(Tbl1),
			boundaryMessageId = BoundaryMessageId,
			revision = Revision
		}
		
		if Count > 0 then
			local Entry = T2[Key]
			
			if Entry == nil then
				Entry = {}
				T2[Key] = Entry
				table.insert(Keys, Key)
			end
			table.insert(Entry, Data)
		else
			T1[Key](Data)
		end
	end
	
	local function publishQueuedMutations()
		-- upvalues: Keys (ref), T2 (ref), T1 (copy)
		local Keys1 = Keys
		local T = T2
		Keys = {}
		T2 = {}
		
		for _, Value in Keys1 do
			local Entry = T[Value]
			
			if #Entry == 1 then
				T1[Value](Entry[1])
			else
				T1[Value]({
					operation = "Batch",
					boundaryMessageId = nil,
					messageIds = {},
					insertedIds = {},
					revision = Entry[#Entry].revision,
					mutations = Entry
				})
			end
		end
	end
	
	local function addTraceback(Err)
		if type(Err) == "string" then
			return debug.traceback(Err, 2)
		else
			return Err
		end
	end
	
	local function getOrDefaultOrdering(Key) --[[ Line: 325 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Proxy (copy), ArraySetModule (upval)
		local ProxyEntry = Proxy[Key]
		
		return if ProxyEntry == nil then { messageIds = ArraySetModule.new({}) } else ProxyEntry
	end
	
	local function getOrDefaultMetadata(Key) --[[ Line: 333 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Proxy1 (copy)
		local ProxyEntry = Proxy1[Key]
		
		return if ProxyEntry == nil then {
			nextPageCursor = nil,
			isLoading = false,
			fetchedOldest = false
		} else ProxyEntry
	end
	
	local function getNeighbourKey(Text, Text1): string
		return Text .. "\0" .. Text1
	end
	
	local function writeNeighbourIds(Key, p1, SizeResult: number, SizeResult1: number)
		-- upvalues: Proxy2 (copy), Proxy3 (copy)
		for i = math.max(SizeResult, 1), math.min(SizeResult1, p1.messageIds:size()) do
			local Text = Key .. "\0" .. p1.messageIds:at(i)
			Proxy2[Text] = p1.messageIds:at(i - 1)
			Proxy3[Text] = p1.messageIds:at(i + 1)
		end
	end
	
	local function clearNeighbourIds(Key, ValuesResult) --[[ Line: 353 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Proxy2 (copy), Proxy3 (copy)
		for _, Value in ValuesResult do
			local Text = Key .. "\0" .. Value
			Proxy2[Text] = nil
			Proxy3[Text] = nil
		end
	end
	
	local function runOrderingWrite(Callback: () -> ())
		-- upvalues: FFlagAppChatGroupedVariantNeighbourIdsModule (upval), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy)
		if not FFlagAppChatGroupedVariantNeighbourIdsModule then
			Callback()
			
			return
		end
		local v1 = nil
		local v2 = nil
		SignalsExperimentalModule.batch(function()
			-- upvalues: Count (upval), v1 (ref), v2 (ref), Callback (copy), addTraceback (upval), publishQueuedMutations (upval)
			Count += 1
			v1, v62 = xpcall(Callback, addTraceback)
			Count -= 1
			
			if Count == 0 then
				publishQueuedMutations()
			end
		end)
		
		if not v1 then
			error(v2, 0)
		end
	end
	
	local function prependMessagesInternal(Key, List)
		-- upvalues: Proxy (copy), ArraySetModule (upval), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), writeNeighbourIds (copy), getOrDefaultOrdering (copy)
		local OrDefaultOrdering = getOrDefaultOrdering(Key)
		local SizeResult = OrDefaultOrdering.messageIds:size()
		local BoundaryMessageId = nil
		local List1 = {}
		
		if FFlagAppChatIncrementalPaginationProjectionModule then
			BoundaryMessageId = OrDefaultOrdering.messageIds:at(1)
			local T = {}
			
			for _, Value in List do
				if not OrDefaultOrdering.messageIds:has(Value) and not T[Value] then
					T[Value] = true
					table.insert(List1, Value)
				end
			end
		end
		if OrDefaultOrdering.messageIds:prependAll(List) then
			Proxy[Key] = table.clone(OrDefaultOrdering)
			
			if FFlagAppChatGroupedVariantNeighbourIdsModule then
				writeNeighbourIds(Key, OrDefaultOrdering, 1, OrDefaultOrdering.messageIds:size() - SizeResult + 1)
			end
			if FFlagAppChatIncrementalPaginationProjectionModule then
				publishMutation(Key, "Prepend", List, List1, BoundaryMessageId)
			end
		elseif FFlagAppChatIncrementalPaginationProjectionModule and #List > 0 then
			publishMutation(Key, "Prepend", List, {}, nil)
		end
	end
	
	local function appendMessagesInternal(Key, List)
		-- upvalues: Proxy (copy), ArraySetModule (upval), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), writeNeighbourIds (copy), getOrDefaultOrdering (copy)
		local OrDefaultOrdering = getOrDefaultOrdering(Key)
		local SizeResult = OrDefaultOrdering.messageIds:size()
		local v1 = OrDefaultOrdering.messageIds:at(SizeResult)
		local List1 = {}
		
		for _, Value in List do
			if OrDefaultOrdering.messageIds:add(Value) then
				table.insert(List1, Value)
			end
		end
		if #List1 > 0 then
			Proxy[Key] = table.clone(OrDefaultOrdering)
		end
		if FFlagAppChatGroupedVariantNeighbourIdsModule and #List1 > 0 then
			writeNeighbourIds(Key, OrDefaultOrdering, SizeResult, OrDefaultOrdering.messageIds:size())
		end
		return List1, v1
	end
	
	local function appendMessagesAndPublish(Key, p2) --[[ Line: 437 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: appendMessagesInternal (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy)
		local AppendMessagesInternalResult, AppendMessagesInternalResult2 = appendMessagesInternal(Key, p2)
		
		if FFlagAppChatIncrementalPaginationProjectionModule and #p2 > 0 then
			publishMutation(Key, "Append", p2, AppendMessagesInternalResult, AppendMessagesInternalResult2)
		end
	end
	
	local function removeMessageInternal(Key, p2)
		-- upvalues: Proxy (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), Proxy2 (copy), Proxy3 (copy), writeNeighbourIds (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy), clearNeighbourIds (copy)
		local ProxyEntry = Proxy[Key]
		
		if ProxyEntry == nil then return end
		local IndexOfResult: number = ProxyEntry.messageIds:indexOf(p2)
		
		if IndexOfResult == nil or not ProxyEntry.messageIds:remove(p2) then return end
		Proxy[Key] = table.clone(ProxyEntry)
		
		if FFlagAppChatGroupedVariantNeighbourIdsModule then
			clearNeighbourIds(Key, { p2 })
			writeNeighbourIds(Key, ProxyEntry, IndexOfResult - 1, IndexOfResult)
		end
		if FFlagAppChatIncrementalPaginationProjectionModule then
			publishMutation(Key, "Remove", { p2 }, {}, nil)
		end
	end
	
	local function updatePagination(Key, p2, FetchedOldest)
		-- upvalues: Proxy1 (copy), CryoModule (upval), getOrDefaultMetadata (copy)
		local OrDefaultMetadata = getOrDefaultMetadata(Key)
		Proxy1[Key] = CryoModule.Dictionary.union(OrDefaultMetadata, {
			isLoading = false,
			nextPageCursor = if p2 and p2 ~= "" then p2 else OrDefaultMetadata.nextPageCursor,
			fetchedOldest = FetchedOldest
		})
	end
	
	local function receivePageInternal(Key, p2, p3) --[[ Line: 562 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: appendMessagesInternal (copy), updatePagination (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy)
		local AppendMessagesInternalResult, AppendMessagesInternalResult2 = appendMessagesInternal(Key, p2)
		updatePagination(Key, p3, p3 == nil or p3 == "")
		
		if FFlagAppChatIncrementalPaginationProjectionModule then
			publishMutation(Key, "AppendAndAdvanceCursor", p2, AppendMessagesInternalResult, AppendMessagesInternalResult2)
		end
	end
	
	local function clearConversationInternal(Key)
		-- upvalues: T3 (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), Proxy (copy), Proxy2 (copy), Proxy3 (copy), Proxy1 (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy), clearNeighbourIds (copy)
		if T3 then
			T3[Key] = nil
		end
		if FFlagAppChatGroupedVariantNeighbourIdsModule then
			local ProxyEntry = Proxy[Key]
			
			if ProxyEntry ~= nil then
				clearNeighbourIds(Key, ProxyEntry.messageIds:values())
			end
		end
		Proxy[Key] = nil
		Proxy1[Key] = nil
		
		if FFlagAppChatIncrementalPaginationProjectionModule then
			publishMutation(Key, "Reset", {}, {}, nil)
		end
	end
	
	local function clearInternal()
		-- upvalues: T3 (copy), Proxy (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), Proxy2 (copy), Proxy3 (copy), Proxy1 (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), T (copy), publishMutation (copy), clearNeighbourIds (copy)
		if T3 then
			table.clear(T3)
		end
		local List = {}
		local T1 = {}
		
		for i, Value in Proxy do
			table.insert(List, i)
			T1[i] = true
			
			if FFlagAppChatGroupedVariantNeighbourIdsModule and Value ~= nil then
				clearNeighbourIds(i, Value.messageIds:values())
			end
			Proxy[i] = nil
		end
		for i in Proxy1 do
			Proxy1[i] = nil
		end
		if FFlagAppChatIncrementalPaginationProjectionModule then
			for i1 in T do
				if not T1[i1] then
					table.insert(List, i1)
				end
			end
			for _, Value in List do
				publishMutation(Value, "Reset", {}, {}, nil)
			end
		end
	end
	
	return {
		conversations = Proxy,
		metadata = Proxy1,
		getMutation = function(Key)
			-- upvalues: T (copy), SignalsModule (upval), T1 (copy)
			local Entry = T[Key]
			
			if Entry == nil then
				local Signal, Signal2 = SignalsModule.createSignal(nil)
				T[Key] = Signal
				T1[Key] = Signal2
				
				return Signal
			else
				return Entry
			end
		end,
		batchMutations = function(p2)
			-- upvalues: SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy)
			local v2 = nil
			local v3 = nil
			SignalsExperimentalModule.batch(function()
				-- upvalues: Count (upval), v2 (ref), v3 (ref), p2 (copy), addTraceback (upval), publishQueuedMutations (upval)
				Count += 1
				v2, v56 = xpcall(p2, addTraceback)
				Count -= 1
				
				if Count == 0 then
					publishQueuedMutations()
				end
			end)
			
			if not v2 then
				error(v3, 0)
			end
		end,
		prependMessages = function(Key, p2)
			-- upvalues: prependMessagesInternal (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy)
			local function v68() --[[ Line: 406 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: prependMessagesInternal (upval), Key (copy), p2 (copy)
				prependMessagesInternal(Key, p2)
			end
			
			if not FFlagAppChatGroupedVariantNeighbourIdsModule then
				v68()
				
				return
			end
			local v2 = nil
			local v3 = nil
			SignalsExperimentalModule.batch(function()
				-- upvalues: Count (upval), v2 (ref), v3 (ref), v68 (copy), addTraceback (upval), publishQueuedMutations (upval)
				Count += 1
				v2, v70 = xpcall(v68, addTraceback)
				Count -= 1
				
				if Count == 0 then
					publishQueuedMutations()
				end
			end)
			
			if not v2 then
				error(v3, 0)
			end
		end,
		appendMessages = function(p2, p3)
			-- upvalues: appendMessagesInternal (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy), appendMessagesAndPublish (copy)
			local function v77() --[[ Line: 445 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: p2 (copy), p3 (copy), appendMessagesInternal (upval), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (upval), appendMessagesAndPublish (upval)
				appendMessagesAndPublish(p2, p3)
			end
			
			if FFlagAppChatGroupedVariantNeighbourIdsModule then
				local v2 = nil
				local v3 = nil
				SignalsExperimentalModule.batch(function()
					-- upvalues: Count (upval), v2 (ref), v3 (ref), v77 (copy), addTraceback (upval), publishQueuedMutations (upval)
					Count += 1
					v2, v79 = xpcall(v77, addTraceback)
					Count -= 1
					
					if Count == 0 then
						publishQueuedMutations()
					end
				end)
				
				if not v2 then
					error(v3, 0)
				end
			else
				v77()
			end
		end,
		reconcileHistory = function(Key, p2, Callback)
			-- upvalues: Proxy (copy), ArraySetModule (upval), CryoModule (upval), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), writeNeighbourIds (copy), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy), getOrDefaultOrdering (copy)
			local MessageIds = getOrDefaultOrdering(Key).messageIds
			local NewArraySet = ArraySetModule.new(p2)
			local Largest = 0
			
			for _, Value in NewArraySet:values() do
				Largest = math.max(Largest, MessageIds:indexOf(Value) or 0)
			end
			local NewArraySet1 = ArraySetModule.new({})
			local Count1 = 1
			
			for i, Value1 in MessageIds:values() do
				local IndexOfResult = NewArraySet:indexOf(Value1)
				
				if IndexOfResult then
					while Count1 <= IndexOfResult do
						NewArraySet1:add((NewArraySet:at(Count1)))
						Count1 += 1
					end
					continue
				end
				local v2 = NewArraySet:at(Count1)
				while v2 and not MessageIds:has(v2) do
					local CallbackResult = Callback(Value1, v2)
					
					if CallbackResult or CallbackResult == nil and i < Largest then break end
					NewArraySet1:add(v2)
					Count1 += 1
					v2 = NewArraySet:at(Count1)
				end
				NewArraySet1:add(Value1)
			end
			for i = Count1, NewArraySet:size() do
				NewArraySet1:add((NewArraySet:at(i)))
			end
			if not CryoModule.List.equals(NewArraySet1:values(), MessageIds:values()) then
				local function v93()
					-- upvalues: NewArraySet1 (copy), Proxy (upval), Key (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), writeNeighbourIds (upval), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (upval)
					local Data = { messageIds = NewArraySet1 }
					Proxy[Key] = Data
					
					if FFlagAppChatGroupedVariantNeighbourIdsModule then
						writeNeighbourIds(Key, Data, 1, NewArraySet1:size())
					end
					if FFlagAppChatIncrementalPaginationProjectionModule then
						publishMutation(Key, "Reset", {}, {}, nil)
						publishMutation(Key, "Append", NewArraySet1:values(), NewArraySet1:values(), nil)
					end
				end
				
				local v3 = nil
				local v4 = nil
				SignalsExperimentalModule.batch(function()
					-- upvalues: Count (upval), v3 (ref), v4 (ref), v93 (copy), addTraceback (upval), publishQueuedMutations (upval)
					Count += 1
					v3, v95 = xpcall(v93, addTraceback)
					Count -= 1
					
					if Count == 0 then
						publishQueuedMutations()
					end
				end)
				
				if not v3 then
					error(v4, 0)
				end
			elseif FFlagAppChatIncrementalPaginationProjectionModule then
				local ValuesResult = NewArraySet:values()
				
				if #ValuesResult > 0 then
					publishMutation(Key, "Update", ValuesResult, {}, nil)
				end
			end
		end,
		removeMessage = function(Key, p3)
			-- upvalues: removeMessageInternal (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy)
			local function v82() --[[ Line: 472 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: removeMessageInternal (upval), Key (copy), p3 (copy)
				removeMessageInternal(Key, p3)
			end
			
			if not FFlagAppChatGroupedVariantNeighbourIdsModule then
				v82()
				
				return
			end
			local v5 = nil
			local v6 = nil
			SignalsExperimentalModule.batch(function()
				-- upvalues: Count (upval), v5 (ref), v6 (ref), v82 (copy), addTraceback (upval), publishQueuedMutations (upval)
				Count += 1
				v5, v84 = xpcall(v82, addTraceback)
				Count -= 1
				
				if Count == 0 then
					publishQueuedMutations()
				end
			end)
			
			if not v5 then
				error(v6, 0)
			end
		end,
		publishMessageUpdates = function(Key, p3)
			-- upvalues: publishMutation (copy)
			if #p3 > 0 then
				publishMutation(Key, "Update", p3, {}, nil)
			end
		end,
		setLoading = function(Key, IsLoading)
			-- upvalues: Proxy1 (copy), CryoModule (upval), getOrDefaultMetadata (copy)
			Proxy1[Key] = CryoModule.Dictionary.union(getOrDefaultMetadata(Key), { isLoading = IsLoading })
		end,
		updatePagination = updatePagination,
		receivePage = function(p3, p4, p5)
			-- upvalues: FFlagAppChatGroupedVariantNeighbourIdsModule (upval), appendMessagesInternal (copy), updatePagination (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy), FFlagAppChatBatchMessageListPagePublicationModule (upval), receivePageInternal (copy)
			if FFlagAppChatGroupedVariantNeighbourIdsModule then
				local function v101()
					-- upvalues: p3 (copy), p4 (copy), p5 (copy), appendMessagesInternal (upval), updatePagination (upval), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (upval), receivePageInternal (upval)
					receivePageInternal(p3, p4, p5)
				end
				
				local v5 = nil
				local v6 = nil
				SignalsExperimentalModule.batch(function()
					-- upvalues: Count (upval), v5 (ref), v6 (ref), v101 (copy), addTraceback (upval), publishQueuedMutations (upval)
					Count += 1
					v5, v103 = xpcall(v101, addTraceback)
					Count -= 1
					
					if Count == 0 then
						publishQueuedMutations()
					end
				end)
				
				if not v5 then
					error(v6, 0)
				end
			elseif FFlagAppChatBatchMessageListPagePublicationModule then
				SignalsExperimentalModule.batch(function()
					-- upvalues: p3 (copy), p4 (copy), p5 (copy), appendMessagesInternal (upval), updatePagination (upval), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (upval), receivePageInternal (upval)
					receivePageInternal(p3, p4, p5)
				end)
			else
				receivePageInternal(p3, p4, p5)
			end
		end,
		getPushHistory = function(Key)
			-- upvalues: T3 (copy)
			if not T3 then
				return nil
			end
			local Entry = T3[Key]
			
			if not Entry then
				Entry = {}
				T3[Key] = Entry
			end
			return Entry
		end,
		isCurrentPushHistory = function(p3, p4): boolean
			-- upvalues: T3 (copy)
			return T3 ~= nil and T3[p3] == p4
		end,
		confirmHistoryPage = function(Key, p3, Entry, p4)
			-- upvalues: T3 (copy)
			if p3 and p3 ~= "" or #Entry == 0 then return end
			local v5 = nil
			if T3 then
				local Entry1 = T3[Key]
				
				if not Entry1 then
					Entry1 = {}
					T3[Key] = Entry1
				end
				v5 = Entry1
			else
				v5 = nil
			end
			if not v5 or v5.anchorId and not table.find(Entry, v5.anchorId) then return end
			if v5.backfill then
				v5.backfill.acceptHeadPage(p4, Entry)
			else
				v5.anchorId = Entry[1]
			end
		end,
		resumePushHistory = function(p3)
			-- upvalues: T3 (copy)
			local Entry = if T3 then T3[p3] else nil
			
			return if Entry and Entry.backfill then Entry.backfill.resume() else nil
		end,
		clearConversation = function(Key)
			-- upvalues: clearConversationInternal (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy)
			local function v105() --[[ Line: 603 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: clearConversationInternal (upval), Key (copy)
				clearConversationInternal(Key)
			end
			
			if not FFlagAppChatGroupedVariantNeighbourIdsModule then
				v105()
				
				return
			end
			local v5 = nil
			local v6 = nil
			SignalsExperimentalModule.batch(function()
				-- upvalues: Count (upval), v5 (ref), v6 (ref), v105 (copy), addTraceback (upval), publishQueuedMutations (upval)
				Count += 1
				v5, v107 = xpcall(v105, addTraceback)
				Count -= 1
				
				if Count == 0 then
					publishQueuedMutations()
				end
			end)
			
			if not v5 then
				error(v6, 0)
			end
		end,
		clear = function()
			-- upvalues: clearInternal (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy)
			if not FFlagAppChatGroupedVariantNeighbourIdsModule then
				clearInternal()
				
				return
			end
			local v5 = nil
			local v6 = nil
			SignalsExperimentalModule.batch(function()
				-- upvalues: Count (upval), v5 (ref), v6 (ref), clearInternal (copy), addTraceback (upval), publishQueuedMutations (upval)
				Count += 1
				v5, v111 = xpcall(clearInternal, addTraceback)
				Count -= 1
				
				if Count == 0 then
					publishQueuedMutations()
				end
			end)
			
			if not v5 then
				error(v6, 0)
			end
		end,
		getIndex = function(p3, p4, p5)
			-- upvalues: Proxy (copy)
			local ProxyResultEntry = Proxy(p5)[p3]
			
			if ProxyResultEntry == nil then
				return nil
			else
				return ProxyResultEntry.messageIds:indexOf(p4)
			end
		end,
		getOrderedIds = function(p3, p4)
			-- upvalues: Proxy (copy)
			local ProxyResultEntry = Proxy(p4)[p3]
			
			if ProxyResultEntry == nil then
				return {}
			else
				return ProxyResultEntry.messageIds:values()
			end
		end,
		getPrevId = function(p3, p4, p5)
			-- upvalues: Proxy (copy)
			local ProxyResultEntry = Proxy(p5)[p3]
			
			if ProxyResultEntry == nil then
				return nil
			end
			local IndexOfResult: number = ProxyResultEntry.messageIds:indexOf(p4)
			
			if IndexOfResult == nil or IndexOfResult <= 1 then
				return nil
			else
				return ProxyResultEntry.messageIds:at(IndexOfResult - 1)
			end
		end,
		getNextId = function(p3, p4, p5)
			-- upvalues: Proxy (copy)
			local ProxyResultEntry = Proxy(p5)[p3]
			
			if ProxyResultEntry == nil then
				return nil
			end
			local IndexOfResult: number = ProxyResultEntry.messageIds:indexOf(p4)
			
			if IndexOfResult == nil or ProxyResultEntry.messageIds:size() <= IndexOfResult then
				return nil
			else
				return ProxyResultEntry.messageIds:at(IndexOfResult + 1)
			end
		end,
		getNeighbourIds = function(Text, Text1, p3)
			-- upvalues: Proxy2 (copy), Proxy3 (copy)
			local Text2 = Text .. "\0" .. Text1
			
			return { prevId = Proxy2(p3)[Text2], nextId = Proxy3(p3)[Text2] }
		end,
		getMetadata = function(p3, p4)
			-- upvalues: Proxy1 (copy)
			return Proxy1(p4)[p3]
		end
	}
end