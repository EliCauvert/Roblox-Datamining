-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Module = {}
Module.__index = Module

function Module.new(_browserTrackerLayerData, _userLayerData, p1, p2, p3)
	-- upvalues: Module (copy)
	local Data = {
		_browserTrackerLoadingStatus = Enum.IXPLoadingStatus.Initialized,
		_userLoadingStatus = p1 and Enum.IXPLoadingStatus.Initialized or Enum.IXPLoadingStatus.None,
		_userId = p3 or 0,
		_browserTrackerLayerData = _browserTrackerLayerData,
		_userLayerData = _userLayerData,
		_initializeDelay = p2 or 0.1,
		_exposureEventsFired = {},
		_browserTrackerBindableEvent = Instance.new("BindableEvent")
	}
	Data.OnBrowserTrackerLayerLoadingStatusChanged = Data._browserTrackerBindableEvent.Event
	Data._userBindableEvent = Instance.new("BindableEvent")
	Data.OnUserLayerLoadingStatusChanged = Data._userBindableEvent.Event
	setmetatable(Data, Module)
	
	return Data
end

function Module:_SetBrowserTrackerIXPLoadingStatus(_browserTrackerLoadingStatus)
	if self._browserTrackerLoadingStatus ~= _browserTrackerLoadingStatus then
		self._browserTrackerLoadingStatus = _browserTrackerLoadingStatus
		self._browserTrackerBindableEvent:Fire(_browserTrackerLoadingStatus)
	end
end

function Module:_SetUserIXPLoadingStatus(_userLoadingStatus, UserId)
	if self._userLoadingStatus ~= _userLoadingStatus or self._userId ~= UserId then
		self._userLoadingStatus = _userLoadingStatus
		self._userId = UserId
		self._userBindableEvent:Fire(self._userLoadingStatus, self._userId)
	end
end

function Module:RegisterUserLayers(_) end

function Module:InitializeUserLayers(UserId)
	if self._userLoadingStatus ~= Enum.IXPLoadingStatus.Initialized or self._userId ~= 0 and UserId ~= self._userId then
		self:_SetUserIXPLoadingStatus(Enum.IXPLoadingStatus.Pending, UserId)
		spawn(function()
			-- upvalues: self (copy), UserId (copy)
			wait(self._initializeDelay)
			self:_SetUserIXPLoadingStatus(Enum.IXPLoadingStatus.Initialized, UserId)
		end)
	end
end

function Module.GetBrowserTrackerLayerVariables(p1, p2)
	return if p1._browserTrackerLoadingStatus == Enum.IXPLoadingStatus.Initialized then p1._browserTrackerLayerData[p2] else {}
end

function Module.GetUserLayerVariables(p1, p2)
	return if p1._userLoadingStatus == Enum.IXPLoadingStatus.Initialized then p1._userLayerData[p2] else {}
end

function Module:ClearUserLayers()
	self._userLoadingStatus = Enum.IXPLoadingStatus.None
	self._userId = 0
	self._userBindableEvent:Fire(self._userLoadingStatus, self._userId)
end

function Module:GetBrowserTrackerLayerLoadingStatus()
	return self._browserTrackerLoadingStatus
end

function Module:GetUserLayerLoadingStatus()
	return self._userLoadingStatus
end

function Module:GetBrowserTrackerStatusForLayer(_)
	return self._browserTrackerLoadingStatus
end

function Module:GetUserStatusForLayer(_)
	return self._userLoadingStatus
end

function Module:LogUserLayerExposure(p1)
	table.insert(self._exposureEventsFired, p1)
end

function Module:LogBrowserTrackerLayerExposure(p1)
	table.insert(self._exposureEventsFired, p1)
end

return Module