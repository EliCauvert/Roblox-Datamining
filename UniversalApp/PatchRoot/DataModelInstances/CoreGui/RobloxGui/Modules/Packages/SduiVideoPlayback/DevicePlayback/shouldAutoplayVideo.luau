local SduiVideoPlayback = script:FindFirstAncestor("SduiVideoPlayback")
local Parent = SduiVideoPlayback.Parent
local HostScopeModule = require(Parent.Host.HostScope)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SduiVideoPlaybackErrorsModule = require(SduiVideoPlayback.Generated.SduiVideoPlaybackErrors)
local VideoPlaybackDeviceSystemInfo = HostScopeModule.declare("VideoPlayback.deviceSystemInfo", function()
	return { value = nil }
end)

local function readSystemInfo(What)
	-- upvalues: GetRuntimeHostFunction (copy), SduiVideoPlaybackErrorsModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: GetRuntimeHostFunction (upval)
		return GetRuntimeHostFunction().device.systemInfo()
	end)
	
	if Success and typeof(Result) == "table" then
		return Result
	else
		SduiVideoPlaybackErrorsModule.report("systemInfoUnavailable", if Success then "system info is not a table" else tostring(Result), { what = What })
		
		return nil
	end
end

local function _(p1)
	return if typeof(p1) == "string" then p1 else nil
end

local _ = function(p1)
	local Text = if typeof(p1) == "string" then p1 else nil
	
	return if Text then tonumber(string.match(Text, "(%d+)")) else nil
end

local function getDeviceInfo()
	-- upvalues: VideoPlaybackDeviceSystemInfo (copy), readSystemInfo (copy)
	local GetResult = VideoPlaybackDeviceSystemInfo.get()
	local Value = GetResult.value
	
	if Value then
		return Value
	end
	local config = { manufacturer = nil, deviceName = nil, maxMemory = nil }
	local Device = readSystemInfo("device")
	
	if Device then
		local Manufacturer = Device.manufacturer
		config.manufacturer = if typeof(Manufacturer) == "string" then Manufacturer else nil
		local DeviceName = Device.deviceName
		config.deviceName = if typeof(DeviceName) == "string" then DeviceName else nil
		local MaxMemory = Device.maxMemory
		local Text = if typeof(MaxMemory) == "string" then MaxMemory else nil
		config.maxMemory = if Text then tonumber(string.match(Text, "(%d+)")) else nil
	end
	GetResult.value = config
	
	return config
end

local function isInPipeDenyList(Text: string, Text1: string): boolean
	if Text == nil or Text1 == nil or Text1 == "" then
		return false
	end
	local Lowered = string.lower(Text)
	
	for i in string.gmatch(Text1, "([^|]+)") do
		if string.lower(i) == Lowered then
			return true
		end
	end
	return false
end

return function(Callback: (any) -> ()): boolean
	-- upvalues: HostFlagsModule (copy), isInPipeDenyList (copy), getDeviceInfo (copy), readSystemInfo (copy)
	local HostFlagsModuleResult = HostFlagsModule()
	local config = {
		isBlockedByManufacturer = nil,
		isBlockedByDevice = nil,
		isBlockedByMaxMemory = nil,
		isBlockedByAvailableRam = nil,
		availableRam = nil
	}
	
	if HostFlagsModuleResult.FFlagLuaAppGameTileVideoManufacturerDeny then
		config.isBlockedByManufacturer = isInPipeDenyList(getDeviceInfo().manufacturer, HostFlagsModuleResult.FStringLuaAppGameTileVideoManufacturerPipeDenyList)
	end
	if HostFlagsModuleResult.FFlagLuaAppGameTileVideoDeviceDeny then
		config.isBlockedByDevice = isInPipeDenyList(getDeviceInfo().deviceName, HostFlagsModuleResult.FStringLuaAppGameTileVideoDevicePipeDenyList)
	end
	if HostFlagsModuleResult.FFlagLuaAppGameTileVideoMaxMemoryDeny then
		local FIntLuaAppGameTileVideoMaxMemoryThresholdMb: number = HostFlagsModuleResult.FIntLuaAppGameTileVideoMaxMemoryThresholdMb
		local MaxMemory = getDeviceInfo().maxMemory
		config.isBlockedByMaxMemory = FIntLuaAppGameTileVideoMaxMemoryThresholdMb > 0 and (MaxMemory ~= nil and MaxMemory < FIntLuaAppGameTileVideoMaxMemoryThresholdMb)
	end
	if HostFlagsModuleResult.FFlagLuaAppGameTileVideoAvailableRamDeny then
		local FIntLuaAppGameTileVideoAvailableRamThresholdMb: number = HostFlagsModuleResult.FIntLuaAppGameTileVideoAvailableRamThresholdMb
		local IsBlockedByAvailableRam = false
		
		if FIntLuaAppGameTileVideoAvailableRamThresholdMb > 0 then
			local AvailableRam = readSystemInfo("availableRam")
			local AvailRAM1 = nil
			
			if AvailableRam then
				local AvailRAM = AvailableRam.availRAM
				AvailRAM1 = if typeof(AvailRAM) == "string" then AvailRAM else nil
			else
				AvailRAM1 = nil
			end
			local Number = if AvailRAM1 then tonumber(AvailRAM1) else nil
			config.availableRam = Number
			IsBlockedByAvailableRam = Number ~= nil and Number < FIntLuaAppGameTileVideoAvailableRamThresholdMb
		end
		config.isBlockedByAvailableRam = IsBlockedByAvailableRam
	end
	if Callback then
		Callback(config)
	end
	return not (config.isBlockedByManufacturer == true or (config.isBlockedByDevice == true or (config.isBlockedByMaxMemory == true or config.isBlockedByAvailableRam == true)))
end