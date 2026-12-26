-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local CryoModule = require(Parent.Cryo)
local CreateProxyFunction = require(Parent.SignalsExperimental).createProxy
local Config = {
	oldestConversationIsFetched = false,
	isFetchingConversations = false,
	isFetchingNextPage = false,
	hasFetchedInitialPage = false,
	isExhausted = false,
	nextCursor = nil,
	error = nil
}
local List = {
	"oldestConversationIsFetched", "isFetchingConversations", "isFetchingNextPage",
	"hasFetchedInitialPage", "isExhausted", "nextCursor", "error"
}
local T = {}

for _, Value in List do
	T[Value] = true
end
local function normalizeConversation(p1)
	return if p1 == nil or p1.id == nil then nil else {
		id = tostring(p1.id),
		source = p1.source,
		type = p1.type,
		createdAt = p1.createdAt,
		clientId = p1.clientId,
		initiator = p1.initiator,
		participants = p1.participants,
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

local function mergePreservedLocalFields(p1, p2)
	-- upvalues: CryoModule (copy)
	if p1 == nil then
		return p2
	else
		return CryoModule.Dictionary.join(p2, {
			usersTyping = p1.usersTyping,
			isUserLeaving = p1.isUserLeaving,
			pinnedGame = p1.pinnedGame
		})
	end
end

local function copyListStatus(Callback, p1) --[[ Line: 146 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: List (copy)
	local T = {}
	local CallbackResult = Callback(p1)
	
	for _, Value in List do
		T[Value] = CallbackResult[Value]
	end
	return T
end

local function clearProxy(JoinResults) --[[ Line: 155 | Recovered 3 calls inlined by the compiler ]]
	for JoinResult in JoinResults do
		JoinResults[JoinResult] = nil
	end
end

return function()
	-- upvalues: CreateProxyFunction (copy), Config (copy), List (copy), normalizeConversation (copy), CryoModule (copy), T (copy), copyListStatus (copy), clearProxy (copy)
	local Proxy = CreateProxyFunction({})
	local Proxy1 = CreateProxyFunction({})
	local Proxy2 = CreateProxyFunction(table.clone(Config))
	local List1 = {}
	
	return {
		getConversation = function(p2, p3)
			-- upvalues: Proxy (copy)
			return Proxy(p3)[p2]
		end,
		getConversations = function(p2)
			-- upvalues: Proxy (copy)
			local List = {}
			
			for _, Value in Proxy(p2) do
				if Value ~= nil then
					table.insert(List, Value)
				end
			end
			return List
		end,
		getParticipantMetadata = function(p3, p4)
			-- upvalues: Proxy1 (copy)
			return Proxy1(p4)[p3]
		end,
		getListStatus = function(p3)
			-- upvalues: Proxy2 (copy), List (upval), copyListStatus (upval)
			return copyListStatus(Proxy2, p3)
		end,
		listStatus = Proxy2,
		addClearListener = function(p3)
			-- upvalues: List1 (copy)
			table.insert(List1, p3)
		end,
		upsertConversation = function(p3, Enabled)
			-- upvalues: normalizeConversation (upval), Proxy (copy), CryoModule (upval)
			local NormalizeConversationResult = normalizeConversation(p3)
			
			if NormalizeConversationResult == nil then return end
			local Id = NormalizeConversationResult.id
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
		removeConversation = function(Key)
			-- upvalues: Proxy (copy), Proxy1 (copy)
			Proxy[Key] = nil
			Proxy1[Key] = nil
		end,
		setParticipantMetadata = function(Key, p3)
			-- upvalues: Proxy1 (copy)
			Proxy1[Key] = p3
		end,
		setUsersTyping = function(Key, UsersTyping)
			-- upvalues: Proxy (copy), CryoModule (upval)
			local ProxyEntry = Proxy[Key]
			
			if ProxyEntry ~= nil then
				Proxy[Key] = CryoModule.Dictionary.join(ProxyEntry, { usersTyping = UsersTyping })
			end
		end,
		setListStatus = function(List)
			-- upvalues: T (upval), Proxy2 (copy), CryoModule (upval)
			for i, Value in List do
				if T[i] == true then
					Proxy2[i] = if Value == CryoModule.None then nil else Value
				end
			end
		end,
		clear = function()
			-- upvalues: Proxy (copy), Proxy1 (copy), Proxy2 (copy), Config (upval), T (upval), CryoModule (upval), List1 (copy), clearProxy (upval)
			clearProxy(Proxy)
			clearProxy(Proxy1)
			clearProxy(Proxy2)
			for i, Value in Config do
				if T[i] == true then
					Proxy2[i] = if Value == CryoModule.None then nil else Value
				end
			end
			for _, Value in List1 do
				Value()
			end
		end
	}
end