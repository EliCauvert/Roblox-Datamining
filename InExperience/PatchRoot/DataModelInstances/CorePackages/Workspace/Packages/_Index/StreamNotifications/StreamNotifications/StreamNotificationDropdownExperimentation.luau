-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local StreamNotifications = script:FindFirstAncestor("StreamNotifications")
local Parent = StreamNotifications.Parent
local FFlagStreamNotificationUXDropdown = require(Parent.SharedFlags).FFlagStreamNotificationUXDropdown
local IxpHelper = require(Parent.NotificationsCommon).ixpHelper
local ConstantsModule = require(StreamNotifications.constants)
local StreamNotificationUXExposureLayer = game:DefineFastString("StreamNotificationUXExposureLayer", "Notifications.StreamNotificationUXExposure")
local StreamNotificationUXDropdownVariant = game:DefineFastString("StreamNotificationUXDropdownVariant", "enableStreamDropdown")

local function getIsLargeScreen(): boolean --[[ Line: 20 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ConstantsModule (copy)
	local CurrentCamera = workspace.CurrentCamera
	
	return CurrentCamera ~= nil and ConstantsModule.Modal.WidthLimit <= CurrentCamera.ViewportSize.X
end

local function getIsUserInTreatment(): boolean
	-- upvalues: IxpHelper (copy), StreamNotificationUXExposureLayer (copy), StreamNotificationUXDropdownVariant (copy)
	local IxpLayerData = IxpHelper.getIxpLayerData(StreamNotificationUXExposureLayer)
	
	return if IxpLayerData and IxpLayerData[StreamNotificationUXDropdownVariant] ~= nil then IxpLayerData[StreamNotificationUXDropdownVariant] == true else false
end

return {
	getDropdownEnabled = function(): boolean
		-- upvalues: FFlagStreamNotificationUXDropdown (copy), ConstantsModule (copy), IxpHelper (copy), StreamNotificationUXExposureLayer (copy), StreamNotificationUXDropdownVariant (copy), getIsLargeScreen (copy)
		local FFlagStreamNotificationUXDropdown1: boolean = FFlagStreamNotificationUXDropdown
		
		if FFlagStreamNotificationUXDropdown1 then
			FFlagStreamNotificationUXDropdown1 = getIsLargeScreen()
			
			if FFlagStreamNotificationUXDropdown1 then
				local IxpLayerData = IxpHelper.getIxpLayerData(StreamNotificationUXExposureLayer)
				
				if IxpLayerData and IxpLayerData[StreamNotificationUXDropdownVariant] ~= nil then
					return IxpLayerData[StreamNotificationUXDropdownVariant] == true
				end
				FFlagStreamNotificationUXDropdown1 = false
			end
		end
		return FFlagStreamNotificationUXDropdown1
	end,
	logExposure = function()
		-- upvalues: FFlagStreamNotificationUXDropdown (copy), ConstantsModule (copy), IxpHelper (copy), StreamNotificationUXExposureLayer (copy), StreamNotificationUXDropdownVariant (copy), getIsLargeScreen (copy)
		if FFlagStreamNotificationUXDropdown then
			if getIsLargeScreen() then
				local IxpLayerData = IxpHelper.getIxpLayerData(StreamNotificationUXExposureLayer)
				
				if IxpLayerData and IxpLayerData[StreamNotificationUXDropdownVariant] ~= nil then
					IxpHelper.logUserLayerExposure(StreamNotificationUXExposureLayer)
				end
			end
		end
	end
}