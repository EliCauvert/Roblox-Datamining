-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local SignalsModule = require(AppChat.Parent.Signals)
local _ = require(AppChat.MessageData.Types)
local EnumsModule = require(AppChat.MessageData.Enums)
local FFlagAppChatParseMessageTimestampsOnceModule = require(AppChat.Flags.FFlagAppChatParseMessageTimestampsOnce)
local FFlagAppChatGroupedVariantNeighbourIdsModule = require(AppChat.Flags.FFlagAppChatGroupedVariantNeighbourIds)
local ParseIsoDateUnixMillisModule = require(AppChat.Utils.parseIsoDateUnixMillis)
local _ = require(script.Parent.Parent.GetConversationMessageStore.createConversationMessageStore)
local _ = require(script.Parent.Parent.GetConversationMessageListStore.createConversationMessageListStore)
local GroupedMessageVariant = EnumsModule.GroupedMessageVariant
local MessageStatus = EnumsModule.MessageStatus
local MessageType = EnumsModule.MessageType
local MessageVisibility = EnumsModule.MessageVisibility

local function isChatMessage(p1): boolean --[[ Line: 46 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: MessageType (copy)
	return p1 ~= nil and p1.type == MessageType.User
end

local function parseTimestamp(CreatedAt) --[[ Line: 53 | Recovered 2 calls inlined by the compiler ]]
	if CreatedAt == nil then
		return nil
	else
		local _DateTime = DateTime.fromIsoDate(CreatedAt)
		
		return if _DateTime then _DateTime.UnixTimestamp else nil
	end
end

local function getCreatedAtUnixTimestamp(p1) --[[ Line: 64 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ParseIsoDateUnixMillisModule (copy)
	local CreatedAtUnixMillis = p1.createdAtUnixMillis
	
	if CreatedAtUnixMillis == nil then
		CreatedAtUnixMillis = ParseIsoDateUnixMillisModule(p1.created_at)
	end
	return if CreatedAtUnixMillis == nil then nil else math.floor(CreatedAtUnixMillis / 1000)
end

local function timeDiffExceedsThreshold(p1, p2): boolean
	-- upvalues: FFlagAppChatParseMessageTimestampsOnceModule (copy), ParseIsoDateUnixMillisModule (copy), parseTimestamp (copy), getCreatedAtUnixTimestamp (copy)
	if p1 == nil or p2 == nil then
		return false
	end
	local CreatedAtUnixTimestamp = nil
	if FFlagAppChatParseMessageTimestampsOnceModule then
		CreatedAtUnixTimestamp = getCreatedAtUnixTimestamp(p1)
	else
		local CreatedAt = p1.created_at
		CreatedAtUnixTimestamp = parseTimestamp(CreatedAt)
	end
	local CreatedAtUnixTimestamp1 = nil
	if FFlagAppChatParseMessageTimestampsOnceModule then
		CreatedAtUnixTimestamp1 = getCreatedAtUnixTimestamp(p2)
	else
		local CreatedAt = p2.created_at
		CreatedAtUnixTimestamp1 = parseTimestamp(CreatedAt)
	end
	return CreatedAtUnixTimestamp ~= nil and CreatedAtUnixTimestamp1 ~= nil and math.abs(CreatedAtUnixTimestamp - CreatedAtUnixTimestamp1) > 300
end

local function isModeratedMessage(p1): boolean --[[ Line: 91 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: MessageStatus (copy)
	return p1 ~= nil and p1.status == MessageStatus.Moderated
end

local function isHiddenMessage(p1): boolean --[[ Line: 95 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: MessageVisibility (copy)
	return p1 ~= nil and p1.visibility == MessageVisibility.Hidden
end

local function isReplyMessage(p1): boolean --[[ Line: 99 | Recovered 2 calls inlined by the compiler ]]
	return p1 ~= nil and p1.replies_to ~= nil
end

local function canGroupWithAdjacent(p1, p2): boolean
	-- upvalues: MessageType (copy), MessageVisibility (copy), MessageStatus (copy), timeDiffExceedsThreshold (copy), isChatMessage (copy), isHiddenMessage (copy), isModeratedMessage (copy)
	return p2 ~= nil and (isChatMessage(p2) and (p2.sender_user_id == p1.sender_user_id and (not isHiddenMessage(p1) and (not isHiddenMessage(p2) and (not isModeratedMessage(p1) and (not isModeratedMessage(p2) and not timeDiffExceedsThreshold(p2, p1)))))))
end

local function computeGroupedVariant(p1, p2, p3)
	-- upvalues: MessageType (copy), canGroupWithAdjacent (copy), GroupedMessageVariant (copy), isChatMessage (copy), isReplyMessage (copy)
	if isChatMessage(p1) then
		local Inverted: boolean = canGroupWithAdjacent(p1, p2) and not isReplyMessage(p2)
		local Inverted1: boolean = canGroupWithAdjacent(p1, p3) and not isReplyMessage(p1)
		
		return if Inverted or Inverted1 then if Inverted or not Inverted1 then if Inverted and not Inverted1 then GroupedMessageVariant.First else GroupedMessageVariant.Middle else GroupedMessageVariant.Last else GroupedMessageVariant.Single
	else
		return nil
	end
end

return function(ConversationMessageStore, ConversationMessageListStore)
	-- upvalues: SignalsModule (copy), MessageType (copy), FFlagAppChatGroupedVariantNeighbourIdsModule (copy), computeGroupedVariant (copy), GroupedMessageVariant (copy)
	local T = {}
	
	return {
		conversationMessageStore = ConversationMessageStore,
		conversationMessageListStore = ConversationMessageListStore,
		getGroupedVariant = function(Key, Key1)
			-- upvalues: T (copy), SignalsModule (upval), ConversationMessageStore (copy), MessageType (upval), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), ConversationMessageListStore (copy), computeGroupedVariant (upval), GroupedMessageVariant (upval)
			local Entry = T[Key1]
			
			if Entry then
				local Entry1 = Entry[Key]
				
				if Entry1 ~= nil then
					return Entry1
				end
			else
				Entry = {}
				T[Key1] = Entry
			end
			local Computed = SignalsModule.createComputed(function(p1)
				-- upvalues: ConversationMessageStore (upval), Key (copy), MessageType (upval), FFlagAppChatGroupedVariantNeighbourIdsModule (upval), ConversationMessageListStore (upval), Key1 (copy), computeGroupedVariant (upval), GroupedMessageVariant (upval)
				local MessagesResult = ConversationMessageStore.messages(p1)
				local MessagesResultEntry = MessagesResult[Key]
				
				if MessagesResultEntry == nil then
					return nil
				elseif MessagesResultEntry == nil or MessagesResultEntry.type ~= MessageType.User then
					return nil
				elseif FFlagAppChatGroupedVariantNeighbourIdsModule then
					local NeighbourIds = ConversationMessageListStore.getNeighbourIds(Key1, Key, p1)
					
					return (computeGroupedVariant(MessagesResultEntry, if NeighbourIds.prevId == nil then nil else MessagesResult[NeighbourIds.prevId], if NeighbourIds.nextId == nil then nil else MessagesResult[NeighbourIds.nextId]))
				elseif ConversationMessageListStore.getIndex(Key1, Key, p1) == nil then
					return GroupedMessageVariant.Single
				else
					local PrevId = ConversationMessageListStore.getPrevId(Key1, Key, p1)
					local NextId = ConversationMessageListStore.getNextId(Key1, Key, p1)
					
					return (computeGroupedVariant(MessagesResultEntry, if PrevId == nil then nil else MessagesResult[PrevId], if NextId == nil then nil else MessagesResult[NextId]))
				end
			end)
			Entry[Key] = Computed
			
			return Computed
		end,
		evictConversation = function(Key)
			-- upvalues: T (copy)
			T[Key] = nil
		end
	}
end