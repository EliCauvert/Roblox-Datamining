-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local CryoModule = require(script:FindFirstAncestor("AppChat").Parent.Cryo)
local Module = {}
Module.__index = Module
Module.DiagCounters = {
	FetchedOlderConversation = game:DefineFastString("RoactChatFetchedOlderConversationCounter", "RoactChatFetchedOlderConversation"),
	UserLoadedChat = game:DefineFastString("RoactChatUserLoadedCounter", "RoactChatUserLoaded")
}
Module.DiagCounters.ChatDetailsProfile = game:DefineFastString("RoactChatNavigationChatDetailsProfileCounter", "RoactChatNavigationChatDetailsProfile")
Module.DiagCounters.ChatConversationProfile = game:DefineFastString("RoactChatNavigationChatConversationProfileCounter", "RoactChatNavigationChatConversationProfile")
Module.NavigationEvents = {
	ChatDetailsProfile = "ChatDetailsProfile",
	ChatConversationProfile = "ChatConversationProfile"
}
local Map = {
	[Module.NavigationEvents.ChatConversationProfile] = {
		subpage = "peekView",
		page = "playerProfile",
		btn = "chatIcon"
	},
	[Module.NavigationEvents.ChatDetailsProfile] = {
		subpage = "peekView",
		page = "playerProfile",
		btn = "chatDetailsMenu"
	}
}

function Module.new(p1, LocalUserId)
	-- upvalues: Module (copy)
	assert(LocalUserId, "RoactChatAnalytics must be passed the ID of the local user")
	local Data = {
		hasAlreadyFetchedOlderConversations = false,
		_diagImpl = p1.Diag,
		_eventStreamImpl = p1.EventStream,
		localUserId = LocalUserId
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:userFetchedOlderConversations()
	-- upvalues: Module (copy)
	if not self.hasAlreadyFetchedOlderConversations then
		self.hasAlreadyFetchedOlderConversations = true
		self._eventStreamImpl:setRBXEventStream("roactChat", "userFetchedOlderConversations", { uid = self.localUserId })
		self._diagImpl:reportCounter(Module.DiagCounters.FetchedOlderConversation, 1)
	end
end

function Module:loadGameLinkCardInChat(p1, p2)
	self._eventStreamImpl:setRBXEventStream("roactChat", "loadGameLinkCardInChat", {
		uid = self.localUserId,
		cid = tostring(p1),
		pid = tostring(p2)
	})
end

function Module:userLoadedChat()
	-- upvalues: Module (copy)
	self._eventStreamImpl:setRBXEventStream("roactChat", "userLoadedChat", { uid = self.localUserId })
	self._diagImpl:reportCounter(Module.DiagCounters.UserLoadedChat, 1)
end

function Module:navigate(p1)
	-- upvalues: Map (copy), Module (copy), CryoModule (copy)
	assert(Map[p1], "Invalid navigation option given")
	self._diagImpl:reportCounter(Module.DiagCounters[p1], 1)
	self._eventStreamImpl:setRBXEventStream("chat", "buttonClick", CryoModule.Dictionary.join({ uid = self.localUserId }, Map[p1]))
end

return Module