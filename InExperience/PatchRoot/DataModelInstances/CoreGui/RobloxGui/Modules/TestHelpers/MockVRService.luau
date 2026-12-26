-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Module = {}
Module.__index = Module

function Module:GetPropertyChangedSignal(p1)
	if p1 == "VRDeviceAvailable" then
		return self._vrDeviceAvailableChanged.Event
	else
		error(("%s is not a valid property name"):format((tostring(p1))))
	end
end

function Module:toggleHeadsetConnectionState()
	local NoVRDeviceAvailable = not self.VRDeviceAvailable
	self.VRDeviceAvailable = NoVRDeviceAvailable
	self._vrDeviceAvailableChanged:Fire(NoVRDeviceAvailable)
end

function Module.new()
	-- upvalues: Module (copy)
	local Config = {
		VRDeviceAvailable = true,
		_vrDeviceAvailableChanged = Instance.new("BindableEvent")
	}
	setmetatable(Config, { __index = Module })
	
	return Config
end

return Module