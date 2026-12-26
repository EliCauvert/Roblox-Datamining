-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CorePackages = game:GetService("CorePackages")
local RobloxAppEnumsModule = require(CorePackages.Workspace.Packages.RobloxAppEnums)
local AppCommonLibModule = require(CorePackages.Workspace.Packages.AppCommonLib)
local DeviceOrientationMode = RobloxAppEnumsModule.DeviceOrientationMode

return {
	getDeviceType = function()
		-- upvalues: AppCommonLibModule (copy), DeviceOrientationMode (copy)
		local ViewportSize = workspace.CurrentCamera.ViewportSize
		
		return AppCommonLibModule.getDeviceType(if ViewportSize.Y < ViewportSize.X then DeviceOrientationMode.Landscape else DeviceOrientationMode.Portrait)
	end,
	DeviceTypes = RobloxAppEnumsModule.DeviceType,
	getDeviceOrientation = function()
		-- upvalues: DeviceOrientationMode (copy)
		local ViewportSize = workspace.CurrentCamera.ViewportSize
		
		return if ViewportSize.Y < ViewportSize.X then DeviceOrientationMode.Landscape else DeviceOrientationMode.Portrait
	end,
	getViewportSize = function()
		return workspace.CurrentCamera.ViewportSize
	end
}