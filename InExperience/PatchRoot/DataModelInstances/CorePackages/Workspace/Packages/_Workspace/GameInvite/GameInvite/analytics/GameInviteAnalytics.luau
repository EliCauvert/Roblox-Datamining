-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local CryoModule = require(script:FindFirstAncestor("GameInvite").Parent.Cryo)
game:DefineFastFlag("GameInviteModalIncludeLinkIdInShareButton", false)
local Module = {}
Module.__index = Module
Module.ButtonName = {
	SettingsHub = "settingsHub",
	ModalPrompt = "modalPrompt",
	GameDetailsMoreMenu = "uaGameDetailsMoreMenu",
	GameDetailsPlayWithFriendsMenu = "uaGameDetailsPlayWithFriendsMenu"
}
Module.EventName = {
	InviteSent = "inputShareGameInviteSent",
	EntryPoint = "inputShareGameEntryPoint",
	LinkGenerated = "linkGenerated",
	ShareButtonClick = "buttonClick",
	InviteSearchFocused = "inviteSearchFocused",
	GameInviteModal = "gameInviteModal"
}
Module.ActionType = {
	ModalOpen = "modalOpen",
	InviteTriggered = "inviteTriggered",
	ModalClose = "modalClose",
	InviteFailure = "inviteFailure"
}
Module.DiagCounters = {
	EntryPoint = {
		[Module.ButtonName.SettingsHub] = settings():GetFVariable("LuaShareGameSettingsHubEntryCounter"),
		[Module.ButtonName.ModalPrompt] = settings():GetFVariable("LuaShareGameModalPromptEntryCounter")
	},
	InviteSent = {
		[Module.ButtonName.SettingsHub] = settings():GetFVariable("LuaShareGameSettingsHubInviteCounter"),
		[Module.ButtonName.ModalPrompt] = settings():GetFVariable("LuaShareGameModalPromptInviteCounter")
	}
}

function Module.new()
	-- upvalues: Module (copy)
	local Config = {
		_eventStreamImpl = nil,
		_diagImpl = nil,
		_buttonName = nil
	}
	setmetatable(Config, Module)
	
	return Config
end

function Module:withEventStream(_eventStreamImpl)
	self._eventStreamImpl = _eventStreamImpl
	
	return self
end

function Module:withDiag(_diagImpl)
	self._diagImpl = _diagImpl
	
	return self
end

function Module:withButtonName(_buttonName)
	self._buttonName = _buttonName
	
	return self
end

function Module:onActivatedInviteSent(_, p1, List, p2, p3)
	-- upvalues: Module (copy)
	local ButtonName = self:_getButtonName()
	local InApp: string = if self:_getIsUniversalApp() then "inApp" else "inGame"
	local InviteSent = Module.EventName.InviteSent
	local Joined = table.concat(List, ",")
	local Text = nil
	local Text1 = nil
	
	if self:_getIsUniversalApp() then
		Text = tostring(p2)
		Text1 = tostring(p3)
	else
		Text = tostring(game.PlaceId)
		Text1 = tostring(game.GameId)
	end
	self:_getEventStream():setRBXEventStream(InApp, InviteSent, {
		btn = ButtonName,
		placeId = Text,
		gameId = Text1,
		conversationId = tostring(p1),
		participants = Joined
	})
	local InviteSentEntry = Module.DiagCounters.InviteSent[self:_getButtonName()]
	
	if InviteSentEntry then
		self:_getDiag():reportCounter(InviteSentEntry, 1)
	end
end

function Module:inputShareGameEntryPoint(p1, p2)
	-- upvalues: Module (copy)
	local ButtonName = self:_getButtonName()
	local InApp: string = if self:_getIsUniversalApp() then "inApp" else "inGame"
	local EntryPoint = Module.EventName.EntryPoint
	local Text = nil
	local Text1 = nil
	
	if self:_getIsUniversalApp() then
		Text = tostring(p1)
		Text1 = tostring(p2)
	else
		Text = tostring(game.PlaceId)
		Text1 = tostring(game.GameId)
	end
	self:_getEventStream():setRBXEventStream(InApp, EntryPoint, { btn = ButtonName, placeId = Text, gameId = Text1 })
	local EntryPointEntry = Module.DiagCounters.EntryPoint[self:_getButtonName()]
	
	if EntryPointEntry then
		self:_getDiag():reportCounter(EntryPointEntry, 1)
	end
end

function Module:linkGenerated(p1)
	-- upvalues: Module (copy)
	self:_getEventStream():setRBXEventStream("shareLinks", Module.EventName.LinkGenerated, {
		page = "inGameMenu",
		subpage = "inviteFriendsPage",
		linkType = p1.linkType,
		linkId = p1.linkId
	})
end

function Module:onShareButtonClick(p1)
	-- upvalues: Module (copy)
	self:_getEventStream():setRBXEventStream("shareLinks", Module.EventName.ShareButtonClick, {
		btn = "shareServerInviteLink",
		page = "inGameMenu",
		subpage = "inviteFriendsPage",
		isShortUrlEnabled = true,
		linkId = if game:GetFastFlag("GameInviteModalIncludeLinkIdInShareButton") then p1 else nil
	})
end

function Module:onSearchFocused()
	-- upvalues: Module (copy)
	local InviteSearchFocused = Module.EventName.InviteSearchFocused
	local Str = "inGame"
	local Data = {
		page = "inGameMenu",
		subpage = "inviteFriendsPage",
		btn = self:_getButtonName()
	}
	
	if self:_getIsUniversalApp() then
		Str = "inApp"
		Data.page = "inAppGameDetails"
	end
	self:_getEventStream():setRBXEventStream(Str, InviteSearchFocused, Data)
end

function Module:sendEvent(p1, p2, p3)
	-- upvalues: CryoModule (copy)
	local JoinResult = CryoModule.Dictionary.join(p2.Args, {
		placeId = if self:_getIsUniversalApp() and p3 and p3.place_id then p3.place_id else game.PlaceId
	})
	
	if p3 then
		JoinResult = CryoModule.Dictionary.join(JoinResult, p3)
	end
	self:_getEventStream():setRBXEventStream(p1, p2.Type, JoinResult)
end

function Module:sendGameInviteModalEvent(p1, p2)
	-- upvalues: CryoModule (copy), Module (copy)
	local JoinResult = {
		place_id = if self:_getIsUniversalApp() and p2 and p2.place_id then p2.place_id else game.PlaceId
	}
	
	if p2 then
		JoinResult = CryoModule.Dictionary.join(JoinResult, p2)
	end
	self:_getEventStream():setRBXEventStream(p1, Module.EventName.GameInviteModal, JoinResult)
end

function Module:_getEventStream()
	assert(self._eventStreamImpl, "EventStream implementation not found. Did you forget to construct withEventStream?")
	
	return self._eventStreamImpl
end

function Module:_getDiag()
	assert(self._diagImpl, "Diag implementation not found. Did you forget to construct withDiag?")
	
	return self._diagImpl
end

function Module:_getButtonName()
	assert(self._buttonName, "ButtonName not found. Did you forget to construct withButtonName?")
	
	return self._buttonName
end

function Module:_getIsUniversalApp(): boolean
	-- upvalues: Module (copy)
	assert(self._buttonName, "ButtonName not found. Did you forget to construct withButtonName?")
	
	return self._buttonName == Module.ButtonName.GameDetailsMoreMenu or self._buttonName == Module.ButtonName.GameDetailsPlayWithFriendsMenu
end

return Module