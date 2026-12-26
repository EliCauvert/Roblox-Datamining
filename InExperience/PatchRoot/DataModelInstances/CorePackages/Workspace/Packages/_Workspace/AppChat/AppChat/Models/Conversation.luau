-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local GenerateStringIdFunction = require(Parent.AppCommonLib).GenerateStringId
local OrderedMap = require(Parent.AppCommonLib).OrderedMap
local ConstantsModule = require(AppChat.Constants)
local _DateTime = require(Parent.Time).DateTime
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local Players = game:GetService("Players")

local function getMessageId(p1)
	return p1.id
end

local function messageSortPredicate(p1, p2): boolean
	return p1.sent:GetUnixTimestamp() < p2.sent:GetUnixTimestamp()
end

local function sendingMessageSortPredicate(p1, p2): boolean
	return p1.order < p2.order
end

local Module = {
	Type = {
		MULTI_USER_CONVERSATION = "MultiUserConversation",
		ONE_TO_ONE_CONVERSATION = "OneToOneConversation"
	},
	OsaAcknowledgementStatus = AppChatNetworkingModule.Constants.OsaAcknowledgementStatusResponse,
	UserOptedIntoChatMessagesStatus = AppChatNetworkingModule.Constants.UserOptedIntoChatMessagesStatusResponse
}

function Module.IdForFakeOneOnOne(List)
	-- upvalues: Module (copy)
	local OneToOneConversation = Module.Type.ONE_TO_ONE_CONVERSATION
	table.sort(List)
	
	for _, Value in ipairs(List) do
		OneToOneConversation ..= "-" .. tostring(Value)
	end
	return OneToOneConversation
end

function Module.new()
	return {}
end

function Module.fromUser(p1)
	-- upvalues: Module (copy), OrderedMap (copy), getMessageId (copy), messageSortPredicate (copy), sendingMessageSortPredicate (copy), GenerateStringIdFunction (copy), Players (copy), ConstantsModule (copy)
	local NewModule = Module.new()
	NewModule.messages = OrderedMap.new(getMessageId, messageSortPredicate)
	NewModule.sendingMessages = OrderedMap.new(getMessageId, sendingMessageSortPredicate)
	NewModule.clientId = GenerateStringIdFunction()
	NewModule.initiator = nil
	NewModule.hasUnreadMessages = false
	NewModule.conversationType = Module.Type.ONE_TO_ONE_CONVERSATION
	NewModule.participants = { tostring(Players.LocalPlayer.UserId), p1.id }
	NewModule.usersTyping = {}
	NewModule.isUserLeaving = false
	NewModule.fetchingOlderMessages = false
	NewModule.fetchedOldestMessage = false
	NewModule.serverState = ConstantsModule.ServerState.NONE
	NewModule.id = Module.IdForFakeOneOnOne(NewModule.participants)
	NewModule.lastUpdated = nil
	NewModule.isDefaultTitle = true
	NewModule.title = p1.displayName or p1.name
	
	return NewModule
end

function Module.empty(List)
	-- upvalues: Module (copy), OrderedMap (copy), getMessageId (copy), messageSortPredicate (copy), sendingMessageSortPredicate (copy), ConstantsModule (copy), _DateTime (copy)
	local NewModule = Module.new()
	NewModule.id = "-1"
	NewModule.messages = OrderedMap.new(getMessageId, messageSortPredicate)
	NewModule.sendingMessages = OrderedMap.new(getMessageId, sendingMessageSortPredicate)
	NewModule.title = ""
	NewModule.initiator = "0"
	NewModule.hasUnreadMessages = false
	NewModule.conversationType = Module.Type.MULTI_USER_CONVERSATION
	NewModule.participants = {}
	NewModule.usersTyping = {}
	NewModule.isUserLeaving = false
	NewModule.fetchingOlderMessages = false
	NewModule.serverState = ConstantsModule.ServerState.NONE
	NewModule.pinnedGame = {}
	NewModule.lastUpdated = _DateTime.now()
	NewModule.isDefaultTitle = true
	NewModule.osaAcknowledgementStatus = Module.OsaAcknowledgementStatus.NotApplicable
	NewModule.userOptedIntoChatMessages = Module.UserOptedIntoChatMessagesStatus.NotApplicable
	
	if List ~= nil then
		for i, Value in pairs(List) do
			NewModule[i] = Value
		end
	end
	return NewModule
end

function Module.fromWeb(p1, p2)
	-- upvalues: Module (copy), OrderedMap (copy), getMessageId (copy), messageSortPredicate (copy), sendingMessageSortPredicate (copy), GenerateStringIdFunction (copy), ConstantsModule (copy), _DateTime (copy)
	local NewModule = Module.new()
	NewModule.messages = OrderedMap.new(getMessageId, messageSortPredicate)
	NewModule.sendingMessages = OrderedMap.new(getMessageId, sendingMessageSortPredicate)
	NewModule.id = tostring(p1.id)
	NewModule.clientId = p2 or GenerateStringIdFunction()
	NewModule.title = p1.title
	NewModule.initiator = tostring(p1.initiator.targetId)
	NewModule.hasUnreadMessages = p1.hasUnreadMessages
	NewModule.conversationType = p1.conversationType
	NewModule.participants = {}
	NewModule.usersTyping = {}
	NewModule.isUserLeaving = false
	NewModule.fetchingOlderMessages = false
	NewModule.serverState = ConstantsModule.ServerState.CREATED
	NewModule.pinnedGame = {}
	
	if p1.conversationUniverse ~= nil then
		NewModule.pinnedGame.universeId = tostring(p1.conversationUniverse.universeId)
		NewModule.pinnedGame.rootPlaceId = tostring(p1.conversationUniverse.rootPlaceId)
	end
	NewModule.lastUpdated = _DateTime.fromIsoDate(p1.lastUpdated)
	NewModule.titleForViewer = p1.conversationTitle.titleForViewer
	NewModule.isDefaultTitle = p1.conversationTitle.isDefaultTitle
	
	for _, Participant in ipairs(p1.participants) do
		table.insert(NewModule.participants, (tostring(Participant.targetId)))
	end
	return NewModule
end

return Module