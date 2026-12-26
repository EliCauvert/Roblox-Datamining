-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local SignalsModule = require(AppChat.Parent.Signals)
local _ = require(AppChat.Stores.GetConversationStore.createConversationStore)
local _ = require(AppChat.Stores.GetConversationViewModelStore.createConversationViewModelStore)
local GetConversationIdsModule = require(AppChat.Utils.getConversationIds)
local SearchIntroducedConversationIdsModule = require(AppChat.Stores.searchIntroducedConversationIds)
local FFlagAppChatAnyServerSideConversationSearchModule = require(AppChat.Flags.FFlagAppChatAnyServerSideConversationSearch)
local FFlagAppChatDerivedConversationLatestActivityModule = require(AppChat.Flags.FFlagAppChatDerivedConversationLatestActivity)

local function getLastUpdatedUnixTime(p1)
	local LastUpdated = p1.lastUpdated
	
	if LastUpdated == nil then
		return nil
	elseif typeof(LastUpdated) == "DateTime" then
		return LastUpdated.UnixTimestamp
	elseif type(LastUpdated) == "table" and LastUpdated.GetUnixTimestamp ~= nil then
		return LastUpdated:GetUnixTimestamp()
	else
		return nil
	end
end

local function compareConversations(p1, p2, UnixTimestamp, UnixTimestamp1): boolean --[[ Line: 44 | Recovered 2 calls inlined by the compiler ]]
	return if UnixTimestamp == nil or UnixTimestamp1 == nil then if UnixTimestamp == nil and UnixTimestamp1 == nil then string.lower(p1.title or "") < string.lower(p2.title or "") else UnixTimestamp ~= nil else UnixTimestamp1 < UnixTimestamp
end

local function compareByServerLastUpdated(A, B): boolean
	-- upvalues: compareConversations (copy)
	local LastUpdated = A.lastUpdated
	local UnixTimestamp = if LastUpdated == nil then nil elseif typeof(LastUpdated) == "DateTime" then LastUpdated.UnixTimestamp elseif type(LastUpdated) == "table" and LastUpdated.GetUnixTimestamp ~= nil then LastUpdated:GetUnixTimestamp() else nil
	local LastUpdated1 = B.lastUpdated
	local UnixTimestamp1 = if LastUpdated1 == nil then nil elseif typeof(LastUpdated1) == "DateTime" then LastUpdated1.UnixTimestamp elseif type(LastUpdated1) == "table" and LastUpdated1.GetUnixTimestamp ~= nil then LastUpdated1:GetUnixTimestamp() else nil
	
	return compareConversations(A, B, UnixTimestamp, UnixTimestamp1)
end

local function sortByLatestActivity(List, p1, p2)
	-- upvalues: compareConversations (copy)
	local T = {}
	
	for _, Value in List do
		T[Value.id] = p1.getUnixTime(Value.id)(p2)
	end
	table.sort(List, function(A, B): boolean
		-- upvalues: T (copy), compareConversations (upval)
		local Entry = T[A.id]
		local Entry1 = T[B.id]
		
		return compareConversations(A, B, Entry, Entry1)
	end)
end

local function containsAllFrozenConversations(List, List1): boolean
	for _, Value in List1 do
		if table.find(List, Value) == nil then
			return false
		end
	end
	return true
end

local function excludeSearchIntroduced(Conversations)
	-- upvalues: SearchIntroducedConversationIdsModule (copy)
	local List = {}
	
	for _, Conversation in Conversations do
		if not SearchIntroducedConversationIdsModule.has(Conversation.id) then
			table.insert(List, Conversation)
		end
	end
	return List
end

local function getSortedConversations(p3, p4, p5)
	-- upvalues: FFlagAppChatAnyServerSideConversationSearchModule (copy), excludeSearchIntroduced (copy), FFlagAppChatDerivedConversationLatestActivityModule (copy), sortByLatestActivity (copy), compareByServerLastUpdated (copy)
	local Conversations = p3.getConversations(p5)
	
	if FFlagAppChatAnyServerSideConversationSearchModule then
		Conversations = excludeSearchIntroduced(Conversations)
	end
	if FFlagAppChatDerivedConversationLatestActivityModule then
		sortByLatestActivity(Conversations, p4, p5)
		
		return Conversations
	else
		table.sort(Conversations, compareByServerLastUpdated)
		
		return Conversations
	end
end

return function(p3, p4)
	-- upvalues: SignalsModule (copy), FFlagAppChatAnyServerSideConversationSearchModule (copy), excludeSearchIntroduced (copy), FFlagAppChatDerivedConversationLatestActivityModule (copy), sortByLatestActivity (copy), compareByServerLastUpdated (copy), GetConversationIdsModule (copy), containsAllFrozenConversations (copy)
	local v1 = nil
	local Signal, Signal2 = SignalsModule.createSignal(false)
	p3.addClearListener(function()
		-- upvalues: v1 (ref), Signal2 (copy)
		v1 = nil
		Signal2(false)
	end)
	
	local function getOrderedConversationIds(p5)
		-- upvalues: p3 (copy), p4 (copy), FFlagAppChatAnyServerSideConversationSearchModule (upval), excludeSearchIntroduced (upval), FFlagAppChatDerivedConversationLatestActivityModule (upval), sortByLatestActivity (upval), compareByServerLastUpdated (upval), GetConversationIdsModule (upval), Signal (copy), v1 (ref), containsAllFrozenConversations (upval)
		local Conversations = p3.getConversations(p5)
		
		if FFlagAppChatAnyServerSideConversationSearchModule then
			Conversations = excludeSearchIntroduced(Conversations)
		end
		if FFlagAppChatDerivedConversationLatestActivityModule then
			sortByLatestActivity(Conversations, p4, p5)
		else
			table.sort(Conversations, compareByServerLastUpdated)
		end
		local ConversationIdsModule = GetConversationIdsModule(Conversations)
		
		if Signal(p5) ~= true or v1 == nil then
			v1 = ConversationIdsModule
			
			return ConversationIdsModule
		elseif #ConversationIdsModule == 0 then
			v1 = nil
			
			return {}
		elseif containsAllFrozenConversations(ConversationIdsModule, v1) then
			return v1
		else
			v1 = ConversationIdsModule
			
			return ConversationIdsModule
		end
	end
	
	return {
		getOrderedConversationIds = getOrderedConversationIds,
		getConversations = function(p5)
			-- upvalues: getOrderedConversationIds (copy), p3 (copy)
			local Conversations = {}
			
			for _, Value in getOrderedConversationIds(p5) do
				local Conversation = p3.getConversation(Value, p5)
				
				if Conversation ~= nil then
					table.insert(Conversations, Conversation)
				end
			end
			return Conversations
		end,
		getListStatus = function(p6)
			-- upvalues: p3 (copy)
			return p3.getListStatus(p6)
		end,
		setLatestMessagesFetching = function(p6)
			-- upvalues: Signal2 (copy)
			Signal2(p6)
		end
	}
end