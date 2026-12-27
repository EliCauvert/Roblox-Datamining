local _ = require(script.Parent.InputDebugUtils)
local InputDebugService = game:GetService("InputDebugService")

return {
	setMonitoringEnabled = function(p1)
		-- upvalues: InputDebugService (copy)
		InputDebugService:SetDeviceMonitoringEnabled(p1)
	end,
	getDevices = function()
		-- upvalues: InputDebugService (copy)
		return InputDebugService:GetDevices()
	end,
	getStates = function()
		-- upvalues: InputDebugService (copy)
		return InputDebugService:GetDeviceStates()
	end
}