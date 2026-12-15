local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local CreateProxyFunction = require(Parent.SignalsExperimental).createProxy
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local Nones = {
	oldestConversationIsFetched = false,
	isFetchingConversations = false,
	isFetchingNextPage = false,
	hasFetchedInitialPage = false,
	isExhausted = false,
	nextCursor = nil,
	error = nil
}
local list = {
	"oldestConversationIsFetched", "isFetchingConversations", "isFetchingNextPage",
	"hasFetchedInitialPage", "isExhausted", "nextCursor", "error"
}
local t = {}

for _, value in list do
	t[value] = true
end
local function normalizeConversation(p1)
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy)
	return if p1 == nil or p1.id == nil then nil else {
		id = tostring(p1.id),
		source = p1.source,
		type = p1.type,
		createdAt = p1.createdAt,
		clientId = p1.clientId,
		initiator = p1.initiator,
		participants = p1.participants,
		otherParticipants = if FFlagAppChatUseSignalsForConversationsModule then p1.otherParticipants else nil,
		conversationType = p1.conversationType,
		title = p1.title,
		titleForViewer = p1.titleForViewer,
		isDefaultTitle = p1.isDefaultTitle,
		lastUpdated = p1.lastUpdated,
		previewMessageId = p1.previewMessageId,
		previewContent = p1.previewContent,
		hasUnreadMessages = p1.hasUnreadMessages,
		hasGroupUp = p1.hasGroupUp,
		usersTyping = p1.usersTyping,
		isUserLeaving = p1.isUserLeaving,
		serverState = p1.serverState,
		pinnedGame = p1.pinnedGame,
		moderationType = p1.moderationType,
		userPendingStatus = p1.userPendingStatus,
		participantPendingStatus = p1.participantPendingStatus,
		callButtonEligibility = p1.callButtonEligibility,
		osaAcknowledgementStatus = p1.osaAcknowledgementStatus,
		userOptedIntoChatMessages = p1.userOptedIntoChatMessages,
		initialLoadingStatus = p1.initialLoadingStatus
	}
end

local function _(p1, p2)
	-- upvalues: CryoModule (copy)
	return if p1 == nil then p2 else CryoModule.Dictionary.join(p2, {
		usersTyping = p1.usersTyping,
		isUserLeaving = p1.isUserLeaving,
		pinnedGame = p1.pinnedGame
	})
end

local _ = function(Callback, p1)
	-- upvalues: list (copy)
	local t = {}
	local CallbackResult = Callback(p1)
	
	for _, value in list do
		t[value] = CallbackResult[value]
	end
	return t
end

local _ = function(List)
	for i in List do
		List[i] = nil
	end
end

return function()
	-- upvalues: CreateProxyFunction (copy), Nones (copy), FFlagAppChatUseSignalsForConversationsModule (copy), list (copy), normalizeConversation (copy), CryoModule (copy), t (copy)
	local Proxy = CreateProxyFunction({})
	local Proxy1 = CreateProxyFunction({})
	local Proxy2 = CreateProxyFunction(table.clone(Nones))
	local List = {}
	local T = if FFlagAppChatUseSignalsForConversationsModule then {} else nil
	
	return {
		getConversation = function(p2, p3)
			-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), Proxy (copy)
			return if FFlagAppChatUseSignalsForConversationsModule and p2 == nil then nil else Proxy(p3)[p2]
		end,
		getConversations = function(p2)
			-- upvalues: Proxy (copy)
			local List = {}
			
			for _, value in Proxy(p2) do
				if value ~= nil then
					table.insert(List, value)
				end
			end
			return List
		end,
		getParticipantMetadata = function(p3, p4)
			-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), Proxy1 (copy)
			return if FFlagAppChatUseSignalsForConversationsModule and p3 == nil then nil else Proxy1(p4)[p3]
		end,
		getListStatus = function(p3)
			-- upvalues: Proxy2 (copy), list (upval)
			local t = {}
			local ProxyResult = Proxy2(p3)
			
			for _, value in list do
				t[value] = ProxyResult[value]
			end
			return t
		end,
		listStatus = Proxy2,
		addClearListener = function(p4)
			-- upvalues: List (copy)
			table.insert(List, p4)
		end,
		upsertConversation = function(p4, Enabled)
			-- upvalues: normalizeConversation (upval), T (copy), Proxy (copy), CryoModule (upval)
			local NormalizeConversationResult = normalizeConversation(p4)
			
			if NormalizeConversationResult == nil then return end
			local Id = NormalizeConversationResult.id
			
			if T then
				T[Id] = nil
			end
			local JoinResult = nil
			if Enabled == false then
				JoinResult = NormalizeConversationResult
			else
				local ProxyEntry = Proxy[Id]
				JoinResult = if ProxyEntry == nil then NormalizeConversationResult else CryoModule.Dictionary.join(NormalizeConversationResult, {
					usersTyping = ProxyEntry.usersTyping,
					isUserLeaving = ProxyEntry.isUserLeaving,
					pinnedGame = ProxyEntry.pinnedGame
				})
			end
			Proxy[Id] = JoinResult
		end,
		removeConversation = function(Key, p4)
			-- upvalues: T (copy), Proxy (copy), Proxy1 (copy)
			if T and p4 then
				T[Key] = true
			end
			Proxy[Key] = nil
			Proxy1[Key] = nil
		end,
		isConversationRemoved = function(p4): boolean
			-- upvalues: T (copy)
			return T ~= nil and T[p4] == true
		end,
		clearConversations = function(p4)
			-- upvalues: T (copy), Proxy (copy), List (copy)
			if T then
				if p4 then
					for i, value in Proxy do
						if value ~= nil then
							T[i] = true
						end
					end
				else
					table.clear(T)
				end
			end
			for i1 in Proxy do
				Proxy[i1] = nil
			end
			for _, value1 in List do
				value1()
			end
		end,
		setParticipantMetadata = function(Key, p5)
			-- upvalues: Proxy1 (copy)
			Proxy1[Key] = p5
		end,
		clearParticipantMetadata = function()
			-- upvalues: Proxy1 (copy)
			for i in Proxy1 do
				Proxy1[i] = nil
			end
		end,
		setUsersTyping = function(Key, UsersTyping)
			-- upvalues: Proxy (copy), CryoModule (upval)
			local ProxyEntry = Proxy[Key]
			
			if ProxyEntry ~= nil then
				Proxy[Key] = CryoModule.Dictionary.join(ProxyEntry, { usersTyping = UsersTyping })
				
				return
			end
		end,
		setListStatus = function(List)
			-- upvalues: t (upval), Proxy2 (copy), CryoModule (upval)
			for i, value in List do
				if t[i] == true then
					Proxy2[i] = if value == CryoModule.None then nil else value
				end
			end
		end,
		resetListStatus = function()
			-- upvalues: Proxy2 (copy), Nones (upval), t (upval), CryoModule (upval)
			for i in Proxy2 do
				Proxy2[i] = nil
			end
			for i1, none in Nones do
				if t[i1] == true then
					Proxy2[i1] = if none == CryoModule.None then nil else none
				end
			end
		end,
		clear = function()
			-- upvalues: T (copy), Proxy (copy), Proxy1 (copy), Proxy2 (copy), Nones (upval), t (upval), CryoModule (upval), List (copy)
			if T then
				table.clear(T)
			end
			for i in Proxy do
				Proxy[i] = nil
			end
			for i1 in Proxy1 do
				Proxy1[i1] = nil
			end
			for i2 in Proxy2 do
				Proxy2[i2] = nil
			end
			for i3, none in Nones do
				if t[i3] == true then
					Proxy2[i3] = if none == CryoModule.None then nil else none
				end
			end
			for _, value in List do
				value()
			end
		end
	}
end