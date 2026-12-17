local AppChat = script:FindFirstAncestor("AppChat")
local SignalsModule = require(AppChat.Parent.Signals)
local _ = require(AppChat.MessageData.Types)
local EnumsModule = require(AppChat.MessageData.Enums)
local ParseIsoDateUnixMillisModule = require(AppChat.Utils.parseIsoDateUnixMillis)
local _ = require(script.Parent.Parent.GetConversationMessageStore.createConversationMessageStore)
local _ = require(script.Parent.Parent.GetConversationMessageListStore.createConversationMessageListStore)
local GroupedMessageVariant = EnumsModule.GroupedMessageVariant
local MessageStatus = EnumsModule.MessageStatus
local MessageType = EnumsModule.MessageType
local MessageVisibility = EnumsModule.MessageVisibility

local function _(p1): boolean
	-- upvalues: MessageType (copy)
	return p1 ~= nil and p1.type == MessageType.User
end

local _ = function(p1)
	-- upvalues: ParseIsoDateUnixMillisModule (copy)
	local CreatedAtUnixMillis = p1.createdAtUnixMillis
	
	if CreatedAtUnixMillis == nil then
		CreatedAtUnixMillis = ParseIsoDateUnixMillisModule(p1.created_at)
	end
	return if CreatedAtUnixMillis == nil then nil else math.floor(CreatedAtUnixMillis / 1000)
end

local _ = function(p1, p2): boolean
	-- upvalues: ParseIsoDateUnixMillisModule (copy)
	if p1 == nil or p2 == nil then
		return false
	end
	local CreatedAtUnixMillis = p1.createdAtUnixMillis
	
	if CreatedAtUnixMillis == nil then
		CreatedAtUnixMillis = ParseIsoDateUnixMillisModule(p1.created_at)
	end
	local Floored = if CreatedAtUnixMillis == nil then nil else math.floor(CreatedAtUnixMillis / 1000)
	local CreatedAtUnixMillis1 = p2.createdAtUnixMillis
	
	if CreatedAtUnixMillis1 == nil then
		CreatedAtUnixMillis1 = ParseIsoDateUnixMillisModule(p2.created_at)
	end
	local Floored1 = if CreatedAtUnixMillis1 == nil then nil else math.floor(CreatedAtUnixMillis1 / 1000)
	
	return Floored ~= nil and Floored1 ~= nil and math.abs(Floored - Floored1) > 300
end

local _ = function(p1): boolean
	-- upvalues: MessageStatus (copy)
	return p1 ~= nil and p1.status == MessageStatus.Moderated
end

local _ = function(p1): boolean
	-- upvalues: MessageVisibility (copy)
	return p1 ~= nil and p1.visibility == MessageVisibility.Hidden
end

local _ = function(p1): boolean
	return p1 ~= nil and p1.replies_to ~= nil
end

local function canGroupWithAdjacent(p1, p2): boolean
	-- upvalues: MessageType (copy), MessageVisibility (copy), MessageStatus (copy), ParseIsoDateUnixMillisModule (copy)
	local Inverted = false
	
	if p2 ~= nil then
		Inverted = p2 ~= nil and p2.type == MessageType.User
		
		if Inverted then
			Inverted = false
			
			if p2.sender_user_id == p1.sender_user_id then
				Inverted = not (p1 ~= nil and p1.visibility == MessageVisibility.Hidden)
				
				if Inverted then
					Inverted = not (p2 ~= nil and p2.visibility == MessageVisibility.Hidden)
					
					if Inverted then
						Inverted = not (p1 ~= nil and p1.status == MessageStatus.Moderated)
						
						if Inverted then
							Inverted = not (p2 ~= nil and p2.status == MessageStatus.Moderated)
							
							if Inverted then
								local IsMagnitudeAbove = nil
								if p2 == nil or p1 == nil then
									IsMagnitudeAbove = false
								else
									local CreatedAtUnixMillis = p2.createdAtUnixMillis
									
									if CreatedAtUnixMillis == nil then
										CreatedAtUnixMillis = ParseIsoDateUnixMillisModule(p2.created_at)
									end
									local Floored = if CreatedAtUnixMillis == nil then nil else math.floor(CreatedAtUnixMillis / 1000)
									local CreatedAtUnixMillis1 = p1.createdAtUnixMillis
									
									if CreatedAtUnixMillis1 == nil then
										CreatedAtUnixMillis1 = ParseIsoDateUnixMillisModule(p1.created_at)
									end
									local Floored1 = if CreatedAtUnixMillis1 == nil then nil else math.floor(CreatedAtUnixMillis1 / 1000)
									IsMagnitudeAbove = Floored ~= nil and Floored1 ~= nil and math.abs(Floored - Floored1) > 300
								end
								Inverted = not IsMagnitudeAbove
							end
						end
					end
				end
			end
		end
	end
	return Inverted
end

local function computeGroupedVariant(p1, p2, p3)
	-- upvalues: MessageType (copy), canGroupWithAdjacent (copy), GroupedMessageVariant (copy)
	if p1 ~= nil and p1.type == MessageType.User then
		local Inverted: boolean = canGroupWithAdjacent(p1, p2) and not (p2 ~= nil and p2.replies_to ~= nil)
		local Inverted1: boolean = canGroupWithAdjacent(p1, p3) and not (p1 ~= nil and p1.replies_to ~= nil)
		
		return if Inverted or Inverted1 then if Inverted or not Inverted1 then if Inverted and not Inverted1 then GroupedMessageVariant.First else GroupedMessageVariant.Middle else GroupedMessageVariant.Last else GroupedMessageVariant.Single
	else
		return nil
	end
end

return function(ConversationMessageStore, ConversationMessageListStore)
	-- upvalues: SignalsModule (copy), MessageType (copy), computeGroupedVariant (copy)
	local Tbl = {}
	
	return {
		conversationMessageStore = ConversationMessageStore,
		conversationMessageListStore = ConversationMessageListStore,
		getGroupedVariant = function(Key, Key1)
			-- upvalues: Tbl (copy), SignalsModule (upval), ConversationMessageStore (copy), MessageType (upval), ConversationMessageListStore (copy), computeGroupedVariant (upval)
			local Entry = Tbl[Key1]
			
			if Entry then
				local Entry1 = Entry[Key]
				
				if Entry1 ~= nil then
					return Entry1
				end
			else
				Entry = {}
				Tbl[Key1] = Entry
			end
			local Computed = SignalsModule.createComputed(function(p1)
				-- upvalues: ConversationMessageStore (upval), Key (copy), MessageType (upval), ConversationMessageListStore (upval), Key1 (copy), computeGroupedVariant (upval)
				local MessagesResult = ConversationMessageStore.messages(p1)
				local MessagesResultEntry = MessagesResult[Key]
				
				if MessagesResultEntry == nil then
					return nil
				elseif MessagesResultEntry ~= nil and MessagesResultEntry.type == MessageType.User then
					local NeighbourIds = ConversationMessageListStore.getNeighbourIds(Key1, Key, p1)
					
					return (computeGroupedVariant(MessagesResultEntry, if NeighbourIds.prevId == nil then nil else MessagesResult[NeighbourIds.prevId], if NeighbourIds.nextId == nil then nil else MessagesResult[NeighbourIds.nextId]))
				else
					return nil
				end
			end)
			Entry[Key] = Computed
			
			return Computed
		end,
		evictConversation = function(Key)
			-- upvalues: Tbl (copy)
			Tbl[Key] = nil
		end,
		evictAll = function()
			-- upvalues: Tbl (copy)
			table.clear(Tbl)
		end
	}
end