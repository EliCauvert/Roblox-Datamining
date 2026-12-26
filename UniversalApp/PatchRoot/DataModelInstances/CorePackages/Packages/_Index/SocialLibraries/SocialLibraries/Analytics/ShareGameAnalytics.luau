-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Module = {}
Module.__index = Module
Module.ButtonName = {
	LuaChatInputBar = "luaChatInputBar",
	LuaGameDetails = "luaGameDetails"
}
Module.EventName = {
	InviteSent = "inputShareGameInviteSent",
	EntryPoint = "inputShareGameEntryPoint"
}
Module.DiagCounters = {
	EntryPoint = {
		[Module.ButtonName.LuaChatInputBar] = game:DefineFastString("LuaShareGameLuaChatInputBarEntryCounter", "LuaShareGameLuaChatInputBarEntryCounter"),
		[Module.ButtonName.LuaGameDetails] = game:DefineFastString("LuaShareGameLuaGameDetailsEntryCounter", "LuaShareGameLuaGameDetailsEntryCounter")
	},
	InviteSent = {
		[Module.ButtonName.LuaChatInputBar] = game:DefineFastString("LuaShareGameLuaChatInputBarInviteCounter", "LuaShareGameLuaChatInputBarInviteCounter"),
		[Module.ButtonName.LuaGameDetails] = game:DefineFastString("LuaShareGameLuaGameDetailsInviteCounter", "LuaShareGameLuaGameDetailsInviteCounter")
	}
}

function Module.new(_eventStreamImpl, _diagImpl, _buttonName)
	-- upvalues: Module (copy)
	assert(_eventStreamImpl, "EventStream implementation not found.")
	assert(_diagImpl, "Diag implementation not found.")
	assert(_buttonName, "ButtonName not found.")
	
	return (setmetatable({
		_eventStreamImpl = _eventStreamImpl,
		_diagImpl = _diagImpl,
		_buttonName = _buttonName
	}, Module))
end

function Module:onActivatedInviteSent(p1, p2, SenderId, p3, List)
	-- upvalues: Module (copy)
	self:_getEventStream():setRBXEventStream("touch", Module.EventName.InviteSent, {
		btn = self:_getButtonName(),
		placeId = tostring(p1),
		gameId = tostring(p2),
		senderId = SenderId,
		conversationId = tostring(p3),
		participants = table.concat(List, ",")
	})
	local InviteSentEntry = Module.DiagCounters.InviteSent[self:_getButtonName()]
	
	if InviteSentEntry then
		self:_getDiag():reportCounter(InviteSentEntry, 1)
	end
end

function Module:inputShareGameEntryPoint(p1, p2)
	-- upvalues: Module (copy)
	self:_getEventStream():setRBXEventStream("touch", Module.EventName.EntryPoint, {
		btn = self:_getButtonName(),
		placeId = p1 and tostring(p1),
		gameId = p2 and tostring(p2)
	})
	local EntryPointEntry = Module.DiagCounters.EntryPoint[self:_getButtonName()]
	
	if EntryPointEntry then
		self:_getDiag():reportCounter(EntryPointEntry, 1)
	end
end

function Module:_getEventStream()
	return self._eventStreamImpl
end

function Module:_getDiag()
	return self._diagImpl
end

function Module:_getButtonName()
	return self._buttonName
end

return Module