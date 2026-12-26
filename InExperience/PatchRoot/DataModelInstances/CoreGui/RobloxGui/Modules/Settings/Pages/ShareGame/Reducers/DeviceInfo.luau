-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local CorePackages = game:GetService("CorePackages")
local ShareGame = game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame
local Immutable = require(CorePackages.Workspace.Packages.AppCommonLib).Immutable
local ConstantsModule = require(ShareGame.Constants)
local SetDeviceLayoutModule = require(ShareGame.Actions.SetDeviceLayout)
local SetDeviceOrientation = require(CorePackages.Workspace.Packages.DeviceOrientationRodux).Actions.SetDeviceOrientation
local SetIsSmallTouchScreenModule = require(ShareGame.Actions.SetIsSmallTouchScreen)

return function(p1, p2)
	-- upvalues: ConstantsModule (copy), SetDeviceOrientation (copy), Immutable (copy), SetDeviceLayoutModule (copy), SetIsSmallTouchScreenModule (copy)
	local p3 = p1 or {
		IsSmallTouchScreen = false,
		DeviceLayout = ConstantsModule.DeviceLayout.DESKTOP,
		DeviceOrientation = ConstantsModule.DeviceOrientation.INVALID
	}
	
	if p2.type == SetDeviceOrientation.name then
		p3 = Immutable.Set(p3, "DeviceOrientation", p2.deviceOrientation)
		
		return p3
	end
	if p2.type == SetDeviceLayoutModule.name then
		p3 = Immutable.Set(p3, "DeviceLayout", p2.deviceLayout)
		
		return p3
	end
	if p2.type == SetIsSmallTouchScreenModule.name then
		p3 = Immutable.Set(p3, "IsSmallTouchScreen", p2.isSmallTouchScreen)
	end
	return p3
end