-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydrationModule = require(Parent.DataHydration)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local NewResult = require(AppChat.Logger):new(script.Name)
local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)
local IngestConversationListPageModule = require(AppChat.Stores.Ingestion.ingestConversationListPage)
local GetResponseBodyModule = require(AppChat.Stores.Ingestion.getResponseBody)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local SearchIntroducedConversationIdsModule = require(AppChat.Stores.searchIntroducedConversationIds)
local CreateDataCacheFunction = DataHydrationModule.createDataCache
local CreateDataResolverFunction = DataHydrationModule.createDataResolver

local function isEmptyQuery(Query): boolean --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
	return Query == nil or Query == ""
end

local function getPageId(Query, Cursor): string --[[ Line: 47 | Recovered 1 call inlined by the compiler ]]
	return `{Query}\0{if Cursor == nil or Cursor == "" then "__initial__" else Cursor}`
end

local function supersedesStoredFriendPlaceholder(p1, p2): boolean
	-- upvalues: ConversationChannelsModule (copy)
	return p2.source == ConversationChannelsModule.Source.Channels and p2.type == ConversationChannelsModule.Type.OneToOne and p2.participant_user_ids ~= nil and p1.getConversation(ConversationChannelsModule.getFriendConversationId(p2.participant_user_ids), false) ~= nil
end

local function collectSearchOnlyIds(p1, p2)
	-- upvalues: ConversationChannelsModule (copy), SearchIntroducedConversationIdsModule (copy)
	local ConversationIds = {}
	
	if p2 == nil or p2.conversations == nil then
		return ConversationIds
	end
	for _, Conversation in p2.conversations do
		if Conversation ~= nil and Conversation.status ~= "failed" then
			local ConversationId = ConversationChannelsModule.getConversationId(Conversation)
			
			if (Conversation.source ~= ConversationChannelsModule.Source.Channels or Conversation.type ~= ConversationChannelsModule.Type.OneToOne or Conversation.participant_user_ids == nil or p1.getConversation(ConversationChannelsModule.getFriendConversationId(Conversation.participant_user_ids), false) == nil) and (p1.getConversation(ConversationId, false) == nil or SearchIntroducedConversationIdsModule.has(ConversationId)) then
				table.insert(ConversationIds, ConversationId)
			end
		end
	end
	return ConversationIds
end

local function getOrderedMatchedIds(p3)
	-- upvalues: ConversationChannelsModule (copy)
	local ConversationIds = {}
	
	if p3 == nil or p3.conversations == nil then
		return ConversationIds
	end
	local T = {}
	
	for _, Conversation in p3.conversations do
		if Conversation ~= nil and Conversation.status ~= "failed" then
			local ConversationId = ConversationChannelsModule.getConversationId(Conversation)
			
			if not T[ConversationId] then
				T[ConversationId] = true
				table.insert(ConversationIds, ConversationId)
			end
		end
	end
	return ConversationIds
end

return SignalsModule.createComputed(function()
	-- upvalues: CreateDataCacheFunction (copy), GetConversationStoreModule (copy), SignalsModule (copy), CreateDataResolverFunction (copy), NewResult (copy), AppChatNetworkingModule (copy), GetResponseBodyModule (copy), collectSearchOnlyIds (copy), SignalsExperimentalModule (copy), IngestConversationListPageModule (copy), SearchIntroducedConversationIdsModule (copy), getOrderedMatchedIds (copy), isEmptyQuery (copy), getPageId (copy)
	local DataCache = CreateDataCacheFunction(30)
	local ConversationStoreModule = GetConversationStoreModule(false)
	local T = {}
	local Count = 0
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local T1 = {}
	local Callback = nil
	local DataResolver = CreateDataResolverFunction({
		supportsMultiGet = false,
		queueProcessDelaySec = 0,
		replaceItems = true,
		cache = DataCache,
		logError = function(p4)
			-- upvalues: NewResult (upval)
			NewResult:warning(`Failed to fetch AppChat conversation search page: {tostring(p4)}`)
		end,
		fetchFn = function(Key)
			-- upvalues: T (ref), Count (ref), T1 (ref), Signal (copy), AppChatNetworkingModule (upval), GetResponseBodyModule (upval), collectSearchOnlyIds (upval), ConversationStoreModule (copy), SignalsExperimentalModule (upval), IngestConversationListPageModule (upval), SearchIntroducedConversationIdsModule (upval), getOrderedMatchedIds (upval), Callback (ref)
			local Entry = T[Key]
			local Query = if Entry == nil then "" else Entry.query
			local Cursor = if Entry == nil then nil else Entry.cursor
			local Placement = if Entry == nil then nil else Entry.placement
			local Count1 = Count
			T1[Key] = Signal(false)
			
			return AppChatNetworkingModule.http.SearchConversations(nil, Query, Cursor, nil, Placement):andThen(function(Result)
				-- upvalues: Count1 (copy), Count (upval), GetResponseBodyModule (upval), collectSearchOnlyIds (upval), ConversationStoreModule (upval), SignalsExperimentalModule (upval), IngestConversationListPageModule (upval), SearchIntroducedConversationIdsModule (upval), getOrderedMatchedIds (upval), T1 (upval), Key (copy), Signal (upval), Callback (upval), Query (copy), Cursor (copy), Placement (copy)
				if Count1 ~= Count then
					return { nextCursor = nil, matchedConversationIds = {} }
				end
				local ResponseBodyModule = GetResponseBodyModule(Result)
				local CollectSearchOnlyIdsResult = collectSearchOnlyIds(ConversationStoreModule, ResponseBodyModule)
				SignalsExperimentalModule.batch(function()
					-- upvalues: IngestConversationListPageModule (upval), ConversationStoreModule (upval), ResponseBodyModule (copy), CollectSearchOnlyIdsResult (copy), SearchIntroducedConversationIdsModule (upval)
					IngestConversationListPageModule.ingestConversationResponses(ConversationStoreModule, ResponseBodyModule)
					
					for _, Value in CollectSearchOnlyIdsResult do
						SearchIntroducedConversationIdsModule.add(Value)
					end
				end)
				local OrderedMatchedIds = getOrderedMatchedIds(ResponseBodyModule)
				local NextCursor = if ResponseBodyModule == nil then nil else ResponseBodyModule.next_cursor
				
				if T1[Key] ~= Signal(false) then
					task.defer(function()
						-- upvalues: Count1 (upval), Count (upval), Callback (upval), Query (upval), Cursor (upval), Placement (upval)
						if Count1 == Count then
							Callback(Query, Cursor, Placement)
						end
					end)
				end
				return {
					matchedConversationIds = OrderedMatchedIds,
					nextCursor = if NextCursor == nil or NextCursor == "" then nil else NextCursor
				}
			end)
		end
	})
	
	Callback = function(Query, Cursor, Placement)
		-- upvalues: T (ref), DataResolver (copy), T1 (ref), Signal (copy), isEmptyQuery (upval), getPageId (upval)
		if isEmptyQuery(Query) then
			return nil
		else
			local PageId: string = getPageId(Query, Cursor)
			T[PageId] = { query = Query, cursor = Cursor, placement = Placement }
			
			return DataResolver.getAndFetchItem(PageId, function(): boolean
				-- upvalues: T1 (upval), PageId (copy), Signal (upval)
				return T1[PageId] ~= Signal(false)
			end)
		end
	end
	
	local function invalidate()
		-- upvalues: Signal2 (copy), Signal (copy)
		Signal2(Signal(false) + 1)
	end
	
	ConversationStoreModule.addClearListener(function()
		-- upvalues: Count (ref), T (ref), T1 (ref), SearchIntroducedConversationIdsModule (upval), DataResolver (copy)
		Count += 1
		T = {}
		T1 = {}
		SearchIntroducedConversationIdsModule.clear()
		DataResolver.clear()
	end)
	
	return {
		fetchPage = Callback,
		getInvalidationGeneration = Signal,
		invalidate = invalidate
	}
end)