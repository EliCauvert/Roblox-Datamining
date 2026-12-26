-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ConstantsModule = require(script.Parent.Parent.Resources.Constants)
local Module = {}
Module.__index = Module

function Module.new(_eventStreamImpl, p1)
	-- upvalues: Module (copy)
	local Data = {
		_target = "EventIngest",
		_eventStreamImpl = _eventStreamImpl,
		_context = p1 or "SettingsHub"
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:onToggleMuteAll(p1)
	if p1 then
		self:onMuteAll()
	else
		self:onUnmuteAll()
	end
end

function Module:onToggleMuteSelf(p1)
	if p1 then
		self:onMuteSelf()
	else
		self:onUnmuteSelf()
	end
end

function Module:onToggleMutePlayer(MutedUserId, p1)
	if p1 then
		self:onMutePlayer(MutedUserId)
	else
		self:onUnmutePlayer(MutedUserId)
	end
end

function Module:onMuteSelf()
	-- upvalues: ConstantsModule (copy)
	self._eventStreamImpl:setRBXEventStream(self._target, self._context, ConstantsModule.VoiceAnalytics.MuteSelf, {})
end

function Module:onUnmuteSelf()
	-- upvalues: ConstantsModule (copy)
	self._eventStreamImpl:setRBXEventStream(self._target, self._context, ConstantsModule.VoiceAnalytics.UnmuteSelf, {})
end

function Module:onMuteAll()
	-- upvalues: ConstantsModule (copy)
	self._eventStreamImpl:setRBXEventStream(self._target, self._context, ConstantsModule.VoiceAnalytics.MuteAll, {})
end

function Module:onUnmuteAll()
	-- upvalues: ConstantsModule (copy)
	self._eventStreamImpl:setRBXEventStream(self._target, self._context, ConstantsModule.VoiceAnalytics.UnmuteAll, {})
end

function Module:onMutePlayer(MutedUserId)
	-- upvalues: ConstantsModule (copy)
	self._eventStreamImpl:setRBXEventStream(self._target, self._context, ConstantsModule.VoiceAnalytics.MutePlayer, { mutedUserId = MutedUserId })
end

function Module:onUnmutePlayer(MutedUserId)
	-- upvalues: ConstantsModule (copy)
	self._eventStreamImpl:setRBXEventStream(self._target, self._context, ConstantsModule.VoiceAnalytics.UnmutePlayer, { mutedUserId = MutedUserId })
end

return Module