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
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)

local function _()
	-- upvalues: ArraySetModule (copy)
	return { messageIds = ArraySetModule.new({}) }
end

local _ = function()
	return {
		nextPageCursor = nil,
		isLoading = false,
		fetchedOldest = false
	}
end

return function()
	-- upvalues: CreateProxyFunction (copy), FFlagAppChatRefreshHistoryOnPush (copy), SignalsModule (copy), SignalsExperimentalModule (copy), ArraySetModule (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (copy), FFlagAppChatIncrementalPaginationProjectionModule (copy), CryoModule (copy), FFlagAppChatUseSignalsForConversationsModule (copy), FFlagAppChatBatchMessageListPagePublicationModule (copy)
	local Proxy = CreateProxyFunction({})
	local Proxy1 = CreateProxyFunction({})
	local Proxy2 = CreateProxyFunction({})
	local Proxy3 = CreateProxyFunction({})
	local t = {}
	local t1 = {}
	local Revision = 0
	local Count = 0
	local Keys = {}
	local t2 = {}
	local T = if FFlagAppChatRefreshHistoryOnPush then {} else nil
	
	local function publishMutation(Key, Operation, Tbl, Tbl1, BoundaryMessageId)
		-- upvalues: Revision (ref), t (copy), SignalsModule (upval), t1 (copy), Count (ref), t2 (ref), Keys (ref)
		Revision += 1
		
		if t[Key] == nil then
			t[Key], t1[Key] = SignalsModule.createSignal(nil)
		end
		local config = {
			operation = Operation,
			messageIds = table.clone(Tbl),
			insertedIds = table.clone(Tbl1),
			boundaryMessageId = BoundaryMessageId,
			revision = Revision
		}
		
		if Count <= 0 then
			t1[Key](config)
			
			return
		end
		local Entry = t2[Key]
		
		if Entry == nil then
			Entry = {}
			t2[Key] = Entry
			table.insert(Keys, Key)
		end
		table.insert(Entry, config)
	end
	
	local function publishQueuedMutations()
		-- upvalues: Keys (ref), t2 (ref), t1 (copy)
		local Keys1 = Keys
		local t = t2
		Keys = {}
		t2 = {}
		
		for _, value in Keys1 do
			local Entry = t[value]
			
			if #Entry == 1 then
				t1[value](Entry[1])
			else
				t1[value]({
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
		return if type(Err) == "string" then debug.traceback(Err, 2) else Err
	end
	
	local function _(p1)
		-- upvalues: Proxy (copy), ArraySetModule (upval)
		local ProxyEntry = Proxy[p1]
		
		return if ProxyEntry == nil then { messageIds = ArraySetModule.new({}) } else ProxyEntry
	end
	
	local _ = function(p1)
		-- upvalues: Proxy1 (copy)
		local ProxyEntry = Proxy1[p1]
		
		return if ProxyEntry == nil then {
			nextPageCursor = nil,
			isLoading = false,
			fetchedOldest = false
		} else ProxyEntry
	end
	
	local _ = function(Text, Text1): string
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
	
	local _ = function(Text, List)
		-- upvalues: Proxy2 (copy), Proxy3 (copy)
		for _, value in List do
			local Text1 = Text .. "\0" .. value
			Proxy2[Text1] = nil
			Proxy3[Text1] = nil
		end
	end
	
	local _ = function(p2)
		-- upvalues: FFlagAppChatGroupedVariantNeighbourIdsModule (upval), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy)
		if not FFlagAppChatGroupedVariantNeighbourIdsModule then
			local v1: () -> () = p2
			v1()
			
			return
		end
		local v1 = nil
		local v2 = nil
		SignalsExperimentalModule.batch(function()
			-- upvalues: Count (upval), v1 (ref), v2 (ref), p2 (copy), addTraceback (upval), publishQueuedMutations (upval)
			Count += 1
			v1, v61 = xpcall(p2, addTraceback)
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
		-- upvalues: Proxy (copy), ArraySetModule (upval), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), writeNeighbourIds (copy)
		local ProxyEntry = Proxy[Key]
		local Config = if ProxyEntry == nil then { messageIds = ArraySetModule.new({}) } else ProxyEntry
		local SizeResult = Config.messageIds:size()
		local BoundaryMessageId = nil
		local List1 = {}
		
		if FFlagAppChatIncrementalPaginationProjectionModule then
			BoundaryMessageId = Config.messageIds:at(1)
			local t = {}
			
			for _, value in List do
				if not Config.messageIds:has(value) and not t[value] then
					t[value] = true
					table.insert(List1, value)
				end
			end
		end
		if Config.messageIds:prependAll(List) then
			Proxy[Key] = table.clone(Config)
			
			if FFlagAppChatGroupedVariantNeighbourIdsModule then
				writeNeighbourIds(Key, Config, 1, Config.messageIds:size() - SizeResult + 1)
			end
			if FFlagAppChatIncrementalPaginationProjectionModule then
				publishMutation(Key, "Prepend", List, List1, BoundaryMessageId)
			end
			return
		elseif FFlagAppChatIncrementalPaginationProjectionModule and #List > 0 then
			publishMutation(Key, "Prepend", List, {}, nil)
		end
	end
	
	local function appendMessagesInternal(Key, List)
		-- upvalues: Proxy (copy), ArraySetModule (upval), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), writeNeighbourIds (copy)
		local ProxyEntry = Proxy[Key]
		local Config = if ProxyEntry == nil then { messageIds = ArraySetModule.new({}) } else ProxyEntry
		local SizeResult = Config.messageIds:size()
		local v1 = Config.messageIds:at(SizeResult)
		local List1 = {}
		
		for _, value in List do
			if Config.messageIds:add(value) then
				table.insert(List1, value)
			end
		end
		if #List1 > 0 then
			Proxy[Key] = table.clone(Config)
		end
		if FFlagAppChatGroupedVariantNeighbourIdsModule and #List1 > 0 then
			writeNeighbourIds(Key, Config, SizeResult, Config.messageIds:size())
		end
		return List1, v1
	end
	
	local _ = function(p2, p3)
		-- upvalues: appendMessagesInternal (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy)
		local AppendMessagesInternalResult, AppendMessagesInternalResult2 = appendMessagesInternal(p2, p3)
		
		if FFlagAppChatIncrementalPaginationProjectionModule and #p3 > 0 then
			publishMutation(p2, "Append", p3, AppendMessagesInternalResult, AppendMessagesInternalResult2)
		end
	end
	
	local function removeMessageInternal(Key, p2)
		-- upvalues: Proxy (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), Proxy2 (copy), Proxy3 (copy), writeNeighbourIds (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy)
		local ProxyEntry = Proxy[Key]
		
		if ProxyEntry == nil then return end
		local IndexOfResult: number = ProxyEntry.messageIds:indexOf(p2)
		
		if IndexOfResult == nil or not ProxyEntry.messageIds:remove(p2) then return end
		Proxy[Key] = table.clone(ProxyEntry)
		
		if FFlagAppChatGroupedVariantNeighbourIdsModule then
			for _, value in { p2 } do
				local Text = Key .. "\0" .. value
				Proxy2[Text] = nil
				Proxy3[Text] = nil
			end
			writeNeighbourIds(Key, ProxyEntry, IndexOfResult - 1, IndexOfResult)
		end
		if FFlagAppChatIncrementalPaginationProjectionModule then
			publishMutation(Key, "Remove", { p2 }, {}, nil)
		end
	end
	
	local function updatePagination(Key, p3, p4)
		-- upvalues: Proxy1 (copy), CryoModule (upval), FFlagAppChatUseSignalsForConversationsModule (upval)
		local ProxyEntry = Proxy1[Key]
		local Config = if ProxyEntry == nil then {
			nextPageCursor = nil,
			isLoading = false,
			fetchedOldest = false
		} else ProxyEntry
		Proxy1[Key] = CryoModule.Dictionary.union(Config, {
			isLoading = false,
			nextPageCursor = if p3 and p3 ~= "" then p3 else Config.nextPageCursor,
			fetchedOldest = FFlagAppChatUseSignalsForConversationsModule and Config.fetchedOldest or p4
		})
	end
	
	local _ = function(p3, p4, p5)
		-- upvalues: appendMessagesInternal (copy), updatePagination (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy)
		local AppendMessagesInternalResult, AppendMessagesInternalResult2 = appendMessagesInternal(p3, p4)
		updatePagination(p3, p5, p5 == nil or p5 == "")
		
		if FFlagAppChatIncrementalPaginationProjectionModule then
			publishMutation(p3, "AppendAndAdvanceCursor", p4, AppendMessagesInternalResult, AppendMessagesInternalResult2)
		end
	end
	
	local function clearConversationInternal(Key)
		-- upvalues: T (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), Proxy (copy), Proxy2 (copy), Proxy3 (copy), Proxy1 (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy)
		if T then
			T[Key] = nil
		end
		if FFlagAppChatGroupedVariantNeighbourIdsModule then
			local ProxyEntry = Proxy[Key]
			
			if ProxyEntry ~= nil then
				for _, value in ProxyEntry.messageIds:values() do
					local Text = Key .. "\0" .. value
					Proxy2[Text] = nil
					Proxy3[Text] = nil
				end
			end
		end
		Proxy[Key] = nil
		Proxy1[Key] = nil
		
		if FFlagAppChatIncrementalPaginationProjectionModule then
			publishMutation(Key, "Reset", {}, {}, nil)
		end
	end
	
	local function clearInternal()
		-- upvalues: T (copy), Proxy (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), Proxy2 (copy), Proxy3 (copy), Proxy1 (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), t (copy), publishMutation (copy)
		if T then
			table.clear(T)
		end
		local List = {}
		local t3 = {}
		
		for i, value in Proxy do
			table.insert(List, i)
			t3[i] = true
			
			if FFlagAppChatGroupedVariantNeighbourIdsModule and value ~= nil then
				for _, value1 in value.messageIds:values() do
					local Text = i .. "\0" .. value1
					Proxy2[Text] = nil
					Proxy3[Text] = nil
				end
			end
			Proxy[i] = nil
		end
		for i1 in Proxy1 do
			Proxy1[i1] = nil
		end
		if FFlagAppChatIncrementalPaginationProjectionModule then
			for i2 in t do
				if not t3[i2] then
					table.insert(List, i2)
				end
			end
			for _, value2 in List do
				publishMutation(value2, "Reset", {}, {}, nil)
			end
		end
	end
	
	return {
		conversations = Proxy,
		metadata = Proxy1,
		getMutation = function(Key)
			-- upvalues: t (copy), SignalsModule (upval), t3 (copy)
			local Entry = t[Key]
			
			if Entry == nil then
				local Signal, Signal2 = SignalsModule.createSignal(nil)
				t[Key] = Signal
				t3[Key] = Signal2
				
				return Signal
			else
				return Entry
			end
		end,
		batchMutations = function(p3)
			-- upvalues: SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy)
			local v2 = nil
			local v3 = nil
			SignalsExperimentalModule.batch(function()
				-- upvalues: Count (upval), v2 (ref), v3 (ref), p3 (copy), addTraceback (upval), publishQueuedMutations (upval)
				Count += 1
				v2, v55 = xpcall(p3, addTraceback)
				Count -= 1
				
				if Count == 0 then
					publishQueuedMutations()
				end
			end)
			
			if not v2 then
				error(v3, 0)
			end
		end,
		prependMessages = function(p3, p4)
			-- upvalues: prependMessagesInternal (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy)
			local function v68()
				-- upvalues: prependMessagesInternal (upval), p3 (copy), p4 (copy)
				prependMessagesInternal(p3, p4)
			end
			
			if not FFlagAppChatGroupedVariantNeighbourIdsModule then
				local v2: (any, any) -> () = prependMessagesInternal
				local v3 = p3
				v2(v3, p4)
				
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
		appendMessages = function(p3, p4)
			-- upvalues: appendMessagesInternal (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy)
			local function v78()
				-- upvalues: p3 (copy), p4 (copy), appendMessagesInternal (upval), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (upval)
				local AppendMessagesInternalResult, AppendMessagesInternalResult2 = appendMessagesInternal(p3, p4)
				
				if FFlagAppChatIncrementalPaginationProjectionModule and #p4 > 0 then
					publishMutation(p3, "Append", p4, AppendMessagesInternalResult, AppendMessagesInternalResult2)
				end
			end
			
			if FFlagAppChatGroupedVariantNeighbourIdsModule then
				local v2 = nil
				local v3 = nil
				SignalsExperimentalModule.batch(function()
					-- upvalues: Count (upval), v2 (ref), v3 (ref), v78 (copy), addTraceback (upval), publishQueuedMutations (upval)
					Count += 1
					v2, v80 = xpcall(v78, addTraceback)
					Count -= 1
					
					if Count == 0 then
						publishQueuedMutations()
					end
				end)
				
				if not v2 then
					error(v3, 0)
				end
				return
			else
				local v2 = appendMessagesInternal
				local v3 = p3
				local CallbackResult, CallbackResult2 = v2(v3, p4)
				
				if FFlagAppChatIncrementalPaginationProjectionModule and #p4 > 0 then
					publishMutation(p3, "Append", p4, CallbackResult, CallbackResult2)
				end
			end
		end,
		reconcileHistory = function(p3, p4, Callback)
			-- upvalues: Proxy (copy), ArraySetModule (upval), CryoModule (upval), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), writeNeighbourIds (copy), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy)
			local ProxyEntry = Proxy[p3]
			local MessageIds = (if ProxyEntry == nil then { messageIds = ArraySetModule.new({}) } else ProxyEntry).messageIds
			local NewArraySet = ArraySetModule.new(p4)
			local Largest = 0
			
			for _, value in NewArraySet:values() do
				Largest = math.max(Largest, MessageIds:indexOf(value) or 0)
			end
			local NewArraySet1 = ArraySetModule.new({})
			local Count1 = 1
			
			for i, value1 in MessageIds:values() do
				local IndexOfResult = NewArraySet:indexOf(value1)
				
				if IndexOfResult then
					while Count1 <= IndexOfResult do
						NewArraySet1:add((NewArraySet:at(Count1)))
						Count1 += 1
					end
					continue
				end
				local v2 = NewArraySet:at(Count1)
				while v2 and not MessageIds:has(v2) do
					local CallbackResult = Callback(value1, v2)
					
					if CallbackResult or CallbackResult == nil and i < Largest then break end
					NewArraySet1:add(v2)
					Count1 += 1
					v2 = NewArraySet:at(Count1)
				end
				NewArraySet1:add(value1)
			end
			for i1 = Count1, NewArraySet:size() do
				NewArraySet1:add((NewArraySet:at(i1)))
			end
			if not CryoModule.List.equals(NewArraySet1:values(), MessageIds:values()) then
				local function v100()
					-- upvalues: NewArraySet1 (copy), Proxy (upval), p3 (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), writeNeighbourIds (upval), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (upval)
					local config = { messageIds = NewArraySet1 }
					Proxy[p3] = config
					
					if FFlagAppChatGroupedVariantNeighbourIdsModule then
						writeNeighbourIds(p3, config, 1, NewArraySet1:size())
					end
					if FFlagAppChatIncrementalPaginationProjectionModule then
						publishMutation(p3, "Reset", {}, {}, nil)
						publishMutation(p3, "Append", NewArraySet1:values(), NewArraySet1:values(), nil)
					end
				end
				
				local v3 = nil
				local v4 = nil
				SignalsExperimentalModule.batch(function()
					-- upvalues: Count (upval), v3 (ref), v4 (ref), v100 (copy), addTraceback (upval), publishQueuedMutations (upval)
					Count += 1
					v3, v102 = xpcall(v100, addTraceback)
					Count -= 1
					
					if Count == 0 then
						publishQueuedMutations()
					end
				end)
				
				if not v3 then
					error(v4, 0)
				end
				return
			elseif FFlagAppChatIncrementalPaginationProjectionModule then
				local ValuesResult = NewArraySet:values()
				
				if #ValuesResult > 0 then
					publishMutation(p3, "Update", ValuesResult, {}, nil)
				end
			end
		end,
		removeMessage = function(p5, p6)
			-- upvalues: removeMessageInternal (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy)
			local function v88()
				-- upvalues: removeMessageInternal (upval), p5 (copy), p6 (copy)
				removeMessageInternal(p5, p6)
			end
			
			if not FFlagAppChatGroupedVariantNeighbourIdsModule then
				local v5: (any, any) -> () = removeMessageInternal
				local v6 = p5
				v5(v6, p6)
				
				return
			end
			local v5 = nil
			local v6 = nil
			SignalsExperimentalModule.batch(function()
				-- upvalues: Count (upval), v5 (ref), v6 (ref), v88 (copy), addTraceback (upval), publishQueuedMutations (upval)
				Count += 1
				v5, v90 = xpcall(v88, addTraceback)
				Count -= 1
				
				if Count == 0 then
					publishQueuedMutations()
				end
			end)
			
			if not v5 then
				error(v6, 0)
			end
		end,
		publishMessageUpdates = function(p5, p6)
			-- upvalues: publishMutation (copy)
			if #p6 > 0 then
				publishMutation(p5, "Update", p6, {}, nil)
			end
		end,
		setLoading = function(Key, IsLoading)
			-- upvalues: Proxy1 (copy), CryoModule (upval)
			local ProxyEntry = Proxy1[Key]
			Proxy1[Key] = CryoModule.Dictionary.union(if ProxyEntry == nil then {
				nextPageCursor = nil,
				isLoading = false,
				fetchedOldest = false
			} else ProxyEntry, { isLoading = IsLoading })
		end,
		updatePagination = updatePagination,
		receivePage = function(p5, p6, p7)
			-- upvalues: FFlagAppChatGroupedVariantNeighbourIdsModule (upval), appendMessagesInternal (copy), updatePagination (copy), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (copy), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy), FFlagAppChatBatchMessageListPagePublicationModule (upval)
			if FFlagAppChatGroupedVariantNeighbourIdsModule then
				local function v110()
					-- upvalues: p5 (copy), p6 (copy), p7 (copy), appendMessagesInternal (upval), updatePagination (upval), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (upval)
					local AppendMessagesInternalResult, AppendMessagesInternalResult2 = appendMessagesInternal(p5, p6)
					updatePagination(p5, p7, p7 == nil or p7 == "")
					
					if FFlagAppChatIncrementalPaginationProjectionModule then
						publishMutation(p5, "AppendAndAdvanceCursor", p6, AppendMessagesInternalResult, AppendMessagesInternalResult2)
					end
				end
				
				local v5 = nil
				local v6 = nil
				SignalsExperimentalModule.batch(function()
					-- upvalues: Count (upval), v5 (ref), v6 (ref), v110 (copy), addTraceback (upval), publishQueuedMutations (upval)
					Count += 1
					v5, v112 = xpcall(v110, addTraceback)
					Count -= 1
					
					if Count == 0 then
						publishQueuedMutations()
					end
				end)
				
				if not v5 then
					error(v6, 0)
				end
				return
			elseif FFlagAppChatBatchMessageListPagePublicationModule then
				local function v5()
					-- upvalues: p5 (copy), p6 (copy), p7 (copy), appendMessagesInternal (upval), updatePagination (upval), FFlagAppChatIncrementalPaginationProjectionModule (upval), publishMutation (upval)
					local AppendMessagesInternalResult, AppendMessagesInternalResult2 = appendMessagesInternal(p5, p6)
					updatePagination(p5, p7, p7 == nil or p7 == "")
					
					if FFlagAppChatIncrementalPaginationProjectionModule then
						publishMutation(p5, "AppendAndAdvanceCursor", p6, AppendMessagesInternalResult, AppendMessagesInternalResult2)
					end
				end
				
				SignalsExperimentalModule.batch(v5)
				
				return
			else
				local v5 = p5
				local v6 = p6
				local AppendMessagesInternalResult, AppendMessagesInternalResult2 = appendMessagesInternal(v5, v6)
				v6 = updatePagination
				v6(p5, p7, p7 == nil or p7 == "")
				v6 = FFlagAppChatIncrementalPaginationProjectionModule
				
				if v6 then
					v6 = publishMutation
					v6(p5, "AppendAndAdvanceCursor", p6, AppendMessagesInternalResult, AppendMessagesInternalResult2)
				end
			end
		end,
		getPushHistory = function(Key)
			-- upvalues: T (copy)
			if not T then
				return nil
			end
			local Entry = T[Key]
			
			if not Entry then
				Entry = {}
				T[Key] = Entry
			end
			return Entry
		end,
		isCurrentPushHistory = function(p5, p6): boolean
			-- upvalues: T (copy)
			return T ~= nil and T[p5] == p6
		end,
		confirmHistoryPage = function(Key, p5, Entry, p6)
			-- upvalues: T (copy)
			if p5 and p5 ~= "" or #Entry == 0 then return end
			local v5 = nil
			if T then
				local Entry1 = T[Key]
				
				if not Entry1 then
					Entry1 = {}
					T[Key] = Entry1
				end
				v5 = Entry1
			else
				v5 = nil
			end
			if not v5 or v5.anchorId and not table.find(Entry, v5.anchorId) then return end
			if v5.backfill then
				v5.backfill.acceptHeadPage(p6, Entry)
				
				return
			else
				v5.anchorId = Entry[1]
			end
		end,
		resumePushHistory = function(p5)
			-- upvalues: T (copy)
			local Entry = if T then T[p5] else nil
			
			return if Entry and Entry.backfill then Entry.backfill.resume() else nil
		end,
		clearConversation = function(Key)
			-- upvalues: clearConversationInternal (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), SignalsExperimentalModule (upval), Count (ref), addTraceback (copy), publishQueuedMutations (copy)
			local function v121()
				-- upvalues: clearConversationInternal (upval), Key (copy)
				clearConversationInternal(Key)
			end
			
			if not FFlagAppChatGroupedVariantNeighbourIdsModule then
				local v5: (any) -> () = clearConversationInternal
				local v6 = Key
				v5(v6)
				
				return
			end
			local v5 = nil
			local v6 = nil
			SignalsExperimentalModule.batch(function()
				-- upvalues: Count (upval), v5 (ref), v6 (ref), v121 (copy), addTraceback (upval), publishQueuedMutations (upval)
				Count += 1
				v5, v123 = xpcall(v121, addTraceback)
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
				local v5: () -> () = clearInternal
				v5()
				
				return
			end
			local v5 = nil
			local v6 = nil
			SignalsExperimentalModule.batch(function()
				-- upvalues: Count (upval), v5 (ref), v6 (ref), clearInternal (copy), addTraceback (upval), publishQueuedMutations (upval)
				Count += 1
				v5, v128 = xpcall(clearInternal, addTraceback)
				Count -= 1
				
				if Count == 0 then
					publishQueuedMutations()
				end
			end)
			
			if not v5 then
				error(v6, 0)
			end
		end,
		getIndex = function(p5, p6, p7)
			-- upvalues: Proxy (copy)
			local ProxyResultEntry = Proxy(p7)[p5]
			
			return if ProxyResultEntry == nil then nil else ProxyResultEntry.messageIds:indexOf(p6)
		end,
		getOrderedIds = function(p5, p6)
			-- upvalues: Proxy (copy)
			local ProxyResultEntry = Proxy(p6)[p5]
			
			return if ProxyResultEntry == nil then {} else ProxyResultEntry.messageIds:values()
		end,
		getPrevId = function(p5, p6, p7)
			-- upvalues: Proxy (copy)
			local ProxyResultEntry = Proxy(p7)[p5]
			
			if ProxyResultEntry == nil then
				return nil
			else
				local IndexOfResult: number = ProxyResultEntry.messageIds:indexOf(p6)
				
				return if IndexOfResult == nil or IndexOfResult <= 1 then nil else ProxyResultEntry.messageIds:at(IndexOfResult - 1)
			end
		end,
		getNextId = function(p5, p6, p7)
			-- upvalues: Proxy (copy)
			local ProxyResultEntry = Proxy(p7)[p5]
			
			if ProxyResultEntry == nil then
				return nil
			else
				local IndexOfResult: number = ProxyResultEntry.messageIds:indexOf(p6)
				
				return if IndexOfResult == nil or ProxyResultEntry.messageIds:size() <= IndexOfResult then nil else ProxyResultEntry.messageIds:at(IndexOfResult + 1)
			end
		end,
		getNeighbourIds = function(Text, Text1, p5)
			-- upvalues: Proxy2 (copy), Proxy3 (copy)
			local Text2 = Text .. "\0" .. Text1
			
			return { prevId = Proxy2(p5)[Text2], nextId = Proxy3(p5)[Text2] }
		end,
		getMetadata = function(p5, p6)
			-- upvalues: Proxy1 (copy)
			return Proxy1(p6)[p5]
		end
	}
end