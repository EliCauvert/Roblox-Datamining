-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("RobloxAppHooks").Parent
local ReactModule = require(Parent.React)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local DeviceType = RobloxAppEnumsModule.DeviceType
local UiMode = RobloxAppEnumsModule.UiMode
local UseDeviceTypeModule = require(script.Parent.useDeviceType)
local Map = {
	[DeviceType.Desktop] = UiMode.Unknown,
	[DeviceType.Tablet] = UiMode.Unknown,
	[DeviceType.Phone] = UiMode.Unknown,
	[DeviceType.Console] = UiMode.TenFoot,
	[DeviceType.VR] = UiMode.VR
}

return function()
	-- upvalues: UseDeviceTypeModule (copy), Map (copy), UiMode (copy), ReactModule (copy)
	local UseDeviceTypeModuleResult = UseDeviceTypeModule()
	local Entry = Map[UseDeviceTypeModuleResult] or UiMode.Unknown
	
	return (ReactModule.useMemo(function()
		-- upvalues: UseDeviceTypeModuleResult (copy), Entry (copy)
		return { deviceType = UseDeviceTypeModuleResult, uiMode = Entry }
	end, { UseDeviceTypeModuleResult, Entry }))
end