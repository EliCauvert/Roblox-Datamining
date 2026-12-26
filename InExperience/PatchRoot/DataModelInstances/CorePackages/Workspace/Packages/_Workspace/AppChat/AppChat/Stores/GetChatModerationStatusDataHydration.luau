-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Players = game:GetService("Players")
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local DataHydrationModule = require(Parent.DataHydration)
local _ = require(Parent.LuauPolyfill)
local PromiseModule = require(Parent.Promise)
local NewResult = require(AppChat.Logger):new(script.Name)
local GetResponseBodyModule = require(AppChat.Stores.Ingestion.getResponseBody)
local SerializeChatTimeoutRangeModule = require(AppChat.Utils.serializeChatTimeoutRange)
local FFlagAppChatReactiveFeatureRestrictions = require(Parent.SharedFlags).FFlagAppChatReactiveFeatureRestrictions
local Config = { status = "none" }

local function getLocalPlayerUserId() --[[ Line: 52 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Players (copy)
	local UserId = if Players.LocalPlayer then Players.LocalPlayer.UserId else nil
	
	return if UserId == nil or not (UserId > 0) then nil else UserId
end

local function toTimeoutStatus(TimeoutRange) --[[ Line: 57 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: SerializeChatTimeoutRangeModule (copy)
	local SerializeChatTimeoutRangeModuleResult = SerializeChatTimeoutRangeModule(TimeoutRange)
	
	return {
		status = "active",
		endTimestamp = SerializeChatTimeoutRangeModuleResult.endTimestamp,
		decisionEventId = TimeoutRange.decision_event_id,
		duration = SerializeChatTimeoutRangeModuleResult.duration or 0,
		requiresAcknowledgement = SerializeChatTimeoutRangeModuleResult.requiresAcknowledgement
	}
end

local function mapResponseToStatuses(p1, p2)
	-- upvalues: GetResponseBodyModule (copy), SerializeChatTimeoutRangeModule (copy), Config (copy), toTimeoutStatus (copy)
	local ResponseBodyModule = GetResponseBodyModule(p1)
	local v1 = nil
	
	if p2.includeUser then
		if ResponseBodyModule and ResponseBodyModule.user_timeout_range then
			local UserTimeoutRange = ResponseBodyModule.user_timeout_range
			v1 = toTimeoutStatus(UserTimeoutRange)
		else
			v1 = Config
		end
	else
		v1 = nil
	end
	local T = {}
	local T1 = {}
	
	for _, ConversationId in p2.conversationIds do
		T1[ConversationId] = true
		T[ConversationId] = Config
	end
	if ResponseBodyModule and ResponseBodyModule.conversation_timeout_ranges then
		for _, ConversationTimeoutRange in ResponseBodyModule.conversation_timeout_ranges do
			if T1[ConversationTimeoutRange.id] then
				local Id = ConversationTimeoutRange.id
				local TimeoutRange = ConversationTimeoutRange.timeout_range
				T[Id] = toTimeoutStatus(TimeoutRange)
			end
		end
	end
	return v1, T
end

local function createChatModerationStatusDataHydrationStore()
	-- upvalues: DataHydrationModule (copy), NewResult (copy), AppChatNetworkingModule (copy), mapResponseToStatuses (copy), Players (copy), PromiseModule (copy), Config (copy), FFlagAppChatReactiveFeatureRestrictions (copy), getLocalPlayerUserId (copy)
	local DataCache = DataHydrationModule.createDataCache()
	local DataCache1 = DataHydrationModule.createDataCache()
	local Count = 0
	local Count1 = nil
	local Tbl = {}
	local DataResolver = DataHydrationModule.createDataResolver({
		supportsMultiGet = false,
		queueProcessDelaySec = 0,
		replaceItems = true,
		cache = DataCache,
		logError = function(p3)
			-- upvalues: NewResult (upval)
			NewResult:warning(`Failed to fetch local-user chat moderation status: {tostring(p3)}`)
		end,
		fetchFn = function()
			-- upvalues: AppChatNetworkingModule (upval), mapResponseToStatuses (upval)
			return AppChatNetworkingModule.http.GetChatModerationStatuses(nil, nil):andThen(function(Result)
				-- upvalues: mapResponseToStatuses (upval)
				return (mapResponseToStatuses(Result, { includeUser = true, conversationIds = {} }))
			end)
		end
	})
	local DataResolver1 = DataHydrationModule.createDataResolver({
		queueProcessDelaySec = 0,
		replaceItems = true,
		cache = DataCache1,
		logError = function(p3)
			-- upvalues: NewResult (upval)
			NewResult:warning(`Failed to fetch conversation chat moderation status: {tostring(p3)}`)
		end,
		fetchFn = function(List)
			-- upvalues: AppChatNetworkingModule (upval), mapResponseToStatuses (upval)
			local ConversationIds = {}
			
			for i in List do
				table.insert(ConversationIds, i)
			end
			return AppChatNetworkingModule.http.GetChatModerationStatuses(nil, ConversationIds):andThen(function(Result)
				-- upvalues: mapResponseToStatuses (upval), ConversationIds (copy)
				local _, MapResponseToStatusesResult2 = mapResponseToStatuses(Result, { includeUser = false, conversationIds = ConversationIds })
				
				return MapResponseToStatusesResult2
			end)
		end
	})
	
	local function releaseRefreshOwnership(Count, List) --[[ Line: 158 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Count1 (ref), Tbl (copy)
		if Count1 == Count then
			Count1 = nil
		end
		for _, Value in List do
			if Tbl[Value] == Count then
				Tbl[Value] = nil
			end
		end
	end
	
	return {
		getUserStatus = function()
			-- upvalues: DataResolver (copy)
			return DataResolver.getAndFetchItem("__local_user__")
		end,
		getCachedUserStatus = function()
			-- upvalues: DataCache (copy)
			return DataCache.getItem("__local_user__")
		end,
		getConversationStatus = function(p3)
			-- upvalues: DataResolver1 (copy)
			return DataResolver1.getAndFetchItem(p3)
		end,
		getCachedConversationStatus = function(p3)
			-- upvalues: DataCache1 (copy)
			return DataCache1.getItem(p3)
		end,
		ingestResponse = function(p3, p4)
			-- upvalues: mapResponseToStatuses (upval), DataCache (copy), DataCache1 (copy)
			local MapResponseToStatusesResult, MapResponseToStatusesResult2 = mapResponseToStatuses(p3, p4)
			
			if MapResponseToStatusesResult then
				DataCache.replaceItem("__local_user__", MapResponseToStatusesResult)
			end
			if next(MapResponseToStatusesResult2) then
				DataCache1.replaceItems(MapResponseToStatusesResult2)
			end
		end,
		refreshStatuses = function(Tbl1)
			-- upvalues: Count (ref), Count1 (ref), Players (upval), Tbl (copy), AppChatNetworkingModule (upval), mapResponseToStatuses (upval), DataCache (copy), DataCache1 (copy), PromiseModule (upval), releaseRefreshOwnership (copy), getLocalPlayerUserId (upval)
			Count += 1
			Count1 = Count
			local Count2: number = Count
			local LocalPlayerUserId = getLocalPlayerUserId()
			local Copy = if Tbl1 then table.clone(Tbl1) else {}
			
			for _, Value in Copy do
				Tbl[Value] = Count2
			end
			return AppChatNetworkingModule.http.GetChatModerationStatuses(nil, Tbl1):andThen(function(Result)
				-- upvalues: LocalPlayerUserId (copy), Players (upval), Copy (copy), Tbl (upval), Count2 (copy), Count1 (upval), mapResponseToStatuses (upval), DataCache (upval), DataCache1 (upval), getLocalPlayerUserId (upval)
				if LocalPlayerUserId == getLocalPlayerUserId() then
					local ConversationIds = {}
					
					for _, Value in Copy do
						if Tbl[Value] == Count2 then
							table.insert(ConversationIds, Value)
						end
					end
					local MapResponseToStatusesResult, MapResponseToStatusesResult2 = mapResponseToStatuses(Result, {
						includeUser = Count1 == Count2,
						conversationIds = ConversationIds
					})
					
					if MapResponseToStatusesResult then
						DataCache.replaceItem("__local_user__", MapResponseToStatusesResult)
					end
					if next(MapResponseToStatusesResult2) then
						DataCache1.replaceItems(MapResponseToStatusesResult2)
					end
				end
				return Result
			end):andThen(function(Result)
				-- upvalues: Count2 (copy), Copy (copy), Count1 (upval), Tbl (upval), releaseRefreshOwnership (upval)
				releaseRefreshOwnership(Count2, Copy)
				return Result
			end, function(p3)
				-- upvalues: Count2 (copy), Copy (copy), Count1 (upval), Tbl (upval), PromiseModule (upval), releaseRefreshOwnership (upval)
				releaseRefreshOwnership(Count2, Copy)
				return PromiseModule.reject(p3)
			end)
		end,
		setConversationStatusNone = function(p3)
			-- upvalues: DataCache1 (copy), Config (upval)
			DataCache1.replaceItem(p3, Config)
		end,
		clear = function()
			-- upvalues: FFlagAppChatReactiveFeatureRestrictions (upval), Count1 (ref), Tbl (copy), DataResolver (copy), DataResolver1 (copy)
			if FFlagAppChatReactiveFeatureRestrictions then
				Count1 = nil
				table.clear(Tbl)
			end
			DataResolver.clear()
			DataResolver1.clear()
		end
	}
end

local v2 = nil

return function(_)
	-- upvalues: v2 (ref), createChatModerationStatusDataHydrationStore (copy)
	local v3 = v2
	
	if v3 == nil then
		local ChatModerationStatusDataHydrationStore = createChatModerationStatusDataHydrationStore()
		v2 = ChatModerationStatusDataHydrationStore
		
		return ChatModerationStatusDataHydrationStore
	else
		return v3
	end
end