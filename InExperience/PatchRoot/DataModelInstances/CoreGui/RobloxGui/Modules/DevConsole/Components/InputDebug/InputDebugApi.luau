-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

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