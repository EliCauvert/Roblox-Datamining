local Parent = script:FindFirstAncestor("SduiBuilder").Parent
local HostScopeModule = require(Parent.Host.HostScope)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local config = {
	low = 1,
	Low = 1,
	medium = 2,
	Medium = 2,
	high = 3,
	High = 3
}
local config1 = {
	[Enum.DeviceLevel.Low] = 1,
	[Enum.DeviceLevel.Medium] = 2,
	[Enum.DeviceLevel.High] = 3
}
local SduiBuilderDeviceQuality = HostScopeModule.declare("SduiBuilder.deviceQuality", function()
	return { devicePerfLevel = nil, resolutionScale = nil }
end)

local function getDevicePerformanceValue()
	-- upvalues: SduiBuilderDeviceQuality (copy), HostFlagsModule (copy), config (copy), UserInputService (copy), config1 (copy)
	local GetResult = SduiBuilderDeviceQuality.get()
	
	if GetResult.devicePerfLevel == nil then
		if HostFlagsModule().FStringSduiForcePerfLevel == "" then
			GetResult.devicePerfLevel = config1[UserInputService:GetDeviceLevel()] or 3
		else
			GetResult.devicePerfLevel = config[HostFlagsModule().FStringSduiForcePerfLevel] or 3
		end
	end
	return GetResult.devicePerfLevel
end

local function getImageQualityValue()
	-- upvalues: HostFlagsModule (copy), config (copy), getDevicePerformanceValue (copy), SduiBuilderDeviceQuality (copy), GuiService (copy)
	if HostFlagsModule().FStringSduiForceImageQualityLevel ~= "" then
		return config[HostFlagsModule().FStringSduiForceImageQualityLevel] or 3
	end
	local DevicePerformanceValue = getDevicePerformanceValue()
	
	if DevicePerformanceValue == 1 then
		return 1
	elseif DevicePerformanceValue == 2 then
		return 2
	elseif DevicePerformanceValue == 3 then
		local GetResult = SduiBuilderDeviceQuality.get()
		local ResolutionScale = GetResult.resolutionScale or GuiService:GetResolutionScale()
		GetResult.resolutionScale = ResolutionScale
		
		return if ResolutionScale >= 2 then 3 else 2
	else
		return 3
	end
end

return {
	adaptThumbnailDimensions = function(p1, p2, p3: number, p4: number, p5)
		-- upvalues: getImageQualityValue (copy)
		local ImageQualityValue = getImageQualityValue()
		
		if ImageQualityValue == 3 then
			return p1, p2
		elseif ImageQualityValue == 1 then
			return p3, p4
		elseif ImageQualityValue == 2 then
			if p1 == 1320 and p2 == 440 then
				if p3 <= 660 and p4 <= 220 then
					return 660, 220
				end
			elseif p1 == 384 and p2 == 216 then
				if (p5 == "GameThumbnail" or p5 == "Asset") and p3 <= 256 and p4 <= 144 then
					return 256, 144
				end
			elseif p1 == 768 and p2 == 432 or p1 == 576 and p2 == 324 then
				if (p5 == "GameThumbnail" or p5 == "Asset") and p3 <= 384 and p4 <= 216 then
					return 384, 216
				end
			elseif p1 == 512 and p2 == 512 then
				if p5 == "GameIcon" and p3 <= 256 and p4 <= 256 then
					return 256, 256
				end
			elseif p1 == 700 and p2 == 700 and p5 == "Asset" and p3 <= 420 and p4 <= 420 then
				return 420, 420
			end
		end
		return p1, p2
	end
}