-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydrationModule = require(Parent.DataHydration)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local NewResult = require(AppChat.Logger):new(script.Name)
local IngestConversationListPageModule = require(AppChat.Stores.Ingestion.ingestConversationListPage)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local CreateDataCacheFunction = DataHydrationModule.createDataCache
local CreateDataResolverFunction = DataHydrationModule.createDataResolver

local function getPageId(p1) --[[ Line: 28 | Recovered 1 call inlined by the compiler ]]
	return if p1 == nil or p1 == "" then "__initial__" else p1
end

local function getCursorFromPageId(p1) --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
	return if p1 == "__initial__" then nil else p1
end

local function isInitialCursor(p1): boolean --[[ Line: 36 | Recovered 1 call inlined by the compiler ]]
	return p1 == nil or p1 == ""
end

local function createConversationPageDataHydrationStore()
	-- upvalues: CreateDataCacheFunction (copy), GetConversationStoreModule (copy), CreateDataResolverFunction (copy), NewResult (copy), IngestConversationListPageModule (copy), AppChatNetworkingModule (copy), getCursorFromPageId (copy), getPageId (copy), isInitialCursor (copy)
	local DataCache = CreateDataCacheFunction(60)
	local ConversationStoreModule = GetConversationStoreModule(false)
	local DataResolver = CreateDataResolverFunction({
		supportsMultiGet = false,
		queueProcessDelaySec = 0,
		replaceItems = true,
		cache = DataCache,
		logError = function(p1)
			-- upvalues: NewResult (upval), IngestConversationListPageModule (upval), ConversationStoreModule (copy)
			NewResult:warning(`Failed to fetch AppChat conversation list page: {tostring(p1)}`)
			IngestConversationListPageModule.ingestFailure(ConversationStoreModule, p1)
		end,
		fetchFn = function(p1)
			-- upvalues: AppChatNetworkingModule (upval), IngestConversationListPageModule (upval), ConversationStoreModule (copy), getCursorFromPageId (upval)
			local CursorFromPageId = getCursorFromPageId(p1)
			
			return AppChatNetworkingModule.http.GetUserConversations(nil, CursorFromPageId):andThen(function(Result)
				-- upvalues: IngestConversationListPageModule (upval), ConversationStoreModule (upval), CursorFromPageId (copy)
				local IngestSuccessResult = IngestConversationListPageModule.ingestSuccess(ConversationStoreModule, CursorFromPageId, Result)
				
				return {
					cursor = CursorFromPageId,
					nextCursor = IngestSuccessResult.nextCursor,
					conversationCount = IngestSuccessResult.conversationCount
				}
			end)
		end
	})
	
	local function fetchPage(p1)
		-- upvalues: ConversationStoreModule (copy), DataResolver (copy), IngestConversationListPageModule (upval), getPageId (upval), isInitialCursor (upval)
		local PageId = getPageId(p1)
		local ListStatus = ConversationStoreModule.getListStatus(false)
		
		if ListStatus.isFetchingConversations == true then
			return DataResolver.getCachedItem(PageId)
		elseif isInitialCursor(p1) or ListStatus.isExhausted ~= true then
			IngestConversationListPageModule.beginFetch(ConversationStoreModule, p1)
			
			return DataResolver.fetchItem(PageId)
		else
			return DataResolver.getCachedItem(PageId)
		end
	end
	
	ConversationStoreModule.addClearListener(function()
		-- upvalues: DataResolver (copy)
		DataResolver.clear()
	end)
	
	return {
		fetchPage = fetchPage,
		clear = function()
			-- upvalues: DataResolver (copy)
			DataResolver.clear()
		end
	}
end

return (createConversationPageDataHydrationStore())