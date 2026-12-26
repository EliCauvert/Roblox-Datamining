-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local _DateTime = require(Parent.Time).DateTime
local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)

local function hasIteratorMember(Messages): boolean --[[ Line: 19 | Recovered 2 calls inlined by the compiler ]]
	return type(Messages) == "table" and Messages.CreateIterator ~= nil
end

local Module = {
	isFriendsPlaceholderConversationId = function(Text: string): boolean
		return type(Text) == "string" and string.sub(Text, 1, 8) == "friends:"
	end
}

function Module.isFriendsPlaceholderConversation(p1, p2)
	-- upvalues: ConversationChannelsModule (copy), Module (copy)
	if p2 == nil then
		return Module.isFriendsPlaceholderConversationId(p1)
	else
		return p2.source == ConversationChannelsModule.Source.Friends
	end
end

function Module.normalizeStoreConversationForRodux(p1)
	-- upvalues: _DateTime (copy), ConversationChannelsModule (copy), CryoModule (copy), hasIteratorMember (copy)
	local LastUpdated = p1.lastUpdated
	local FromUnixTimestampResult = if typeof(LastUpdated) == "DateTime" then _DateTime.fromUnixTimestamp(LastUpdated.UnixTimestamp) elseif type(LastUpdated) == "table" and typeof(LastUpdated.dateTime) == "DateTime" then _DateTime.fromUnixTimestamp(LastUpdated.dateTime.UnixTimestamp) else nil
	local Messages = p1.messages
	local HasIteratorMember: boolean = hasIteratorMember(Messages)
	local Messages1 = if HasIteratorMember then p1.messages else ConversationChannelsModule.getEmptyMessages()
	local SendingMessages = p1.sendingMessages
	local HasIteratorMember1: boolean = hasIteratorMember(SendingMessages)
	local SendingMessages1 = if HasIteratorMember1 then p1.sendingMessages else ConversationChannelsModule.getEmptySendingMessages()
	
	if FromUnixTimestampResult == nil and Messages1 == p1.messages and SendingMessages1 == p1.sendingMessages then
		return p1
	else
		return CryoModule.Dictionary.join(p1, {
			lastUpdated = FromUnixTimestampResult or LastUpdated,
			messages = Messages1,
			sendingMessages = SendingMessages1
		})
	end
end

return Module