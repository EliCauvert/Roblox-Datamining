-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.2ms ]]

local _ = require(script.Parent.ErrorReport)
local _ = script:FindFirstAncestor("ErrorReporters").Parent
local SentryIncludeRolloutFlagsContext = game:DefineFastFlag("SentryIncludeRolloutFlagsContext", false)
local SentryIncludeIxpEnrolledExperimentsContext = game:DefineFastFlag("SentryIncludeIxpEnrolledExperimentsContext", false)

local function isJsonCompatible(p1): boolean
	local ValueType = typeof(p1)
	
	return p1 == nil or ValueType == "string" or ValueType == "boolean" or ValueType == "number" and (p1 == p1 and (p1 ~= math.huge and p1 ~= -math.huge))
end

local function toUnsignedInt(AvailRAM) --[[ Line: 194 | Recovered 6 calls inlined by the compiler ]]
	if AvailRAM == nil then
		return nil
	else
		local Number: number? = tonumber(AvailRAM)
		
		return if Number == nil then nil elseif Number < 0 then 0 else math.floor(Number)
	end
end

local function convertErrorStackToSentryFrame(p1)
	local Data = { lineno = tonumber(p1.line) or 0 }
	
	if p1.funcName then
		Data["function"] = p1.funcName
	end
	if p1.sourceCode then
		Data.filename = p1.sourceCode
		Data.abs_path = p1.sourceCode
	end
	if p1.column then
		Data.colno = tonumber(p1.column)
	end
	if p1.library then
		Data.module = p1.library
	end
	if p1.address then
		Data.instruction_addr = p1.address
	end
	if p1.guessed_frame == false then
		Data.in_app = true
	end
	return Data
end

local Module = {
	safeGet = function(Attributes, p1)
		local Success, Result = pcall(function()
			-- upvalues: Attributes (copy), p1 (copy)
			return Attributes[p1]
		end)
		
		if Success then
			local ValueType = typeof(Result)
			local NoResult: boolean = Result == nil or ValueType == "string" or ValueType == "boolean" or ValueType == "number" and Result == Result and (Result ~= math.huge and Result ~= -math.huge)
			
			return if NoResult then Result else "json_incompatible"
		else
			return "unparsable"
		end
	end,
	parseThreadsToSentry = function(List)
		-- upvalues: convertErrorStackToSentryFrame (copy)
		if not List then
			return nil
		end
		local Values = {}
		local Id = 1
		
		for i, Value in pairs(List) do
			local Data = { id = Id, name = Value.name or i }
			
			if i == "main" or Value.name == "main" then
				Data.main = true
			end
			if Value.fault == true then
				Data.crashed = true
			end
			if Value.stack and #Value.stack > 0 then
				local List1 = {}
				
				for _, Value1 in ipairs(Value.stack) do
					table.insert(List1, (convertErrorStackToSentryFrame(Value1)))
				end
				local Frames = {}
				
				for i1 = #List1, 1, -1 do
					table.insert(Frames, List1[i1])
				end
				Data.stacktrace = { frames = Frames }
			end
			table.insert(Values, Data)
			Id += 1
		end
		return if #Values == 0 then nil else { values = Values }
	end
}

local function parseAppContext(p1)
	-- upvalues: Module (copy), SentryIncludeRolloutFlagsContext (copy), SentryIncludeIxpEnrolledExperimentsContext (copy)
	local T = {}
	local Attributes = p1.attributes
	local AppVersion = Module.safeGet(Attributes, "appVersion")
	
	if AppVersion ~= nil then
		T.app_version = AppVersion
	end
	local AppInstallationId = Module.safeGet(Attributes, "AppInstallationId")
	
	if AppInstallationId ~= nil then
		T.device_app_hash = AppInstallationId
	end
	local CoreScriptVersion = Module.safeGet(Attributes, "CoreScriptVersion")
	
	if CoreScriptVersion ~= nil then
		T.core_script_version = CoreScriptVersion
	end
	local RobloxChannel = Module.safeGet(Attributes, "RobloxChannel")
	
	if RobloxChannel ~= nil then
		T.roblox_channel = RobloxChannel
	end
	local AppRunningTime = Module.safeGet(Attributes, "AppRunningTime")
	
	if AppRunningTime ~= nil then
		T.app_running_time = AppRunningTime
	end
	local UserAgent = Module.safeGet(Attributes, "UserAgent")
	
	if UserAgent ~= nil then
		T.user_agent = UserAgent
	end
	local BaseUrl = Module.safeGet(Attributes, "BaseUrl")
	
	if BaseUrl ~= nil then
		T.base_url = BaseUrl
	end
	local WindowsLaunchType = Module.safeGet(Attributes, "WindowsLaunchType")
	
	if WindowsLaunchType ~= nil then
		T.windows_launch_type = WindowsLaunchType
	end
	local CountryCode = Module.safeGet(Attributes, "CountryCode")
	
	if CountryCode ~= nil then
		T.country_code = CountryCode
	end
	if SentryIncludeRolloutFlagsContext then
		local RolloutFlagsInControl = Module.safeGet(Attributes, "RolloutFlagsInControl")
		
		if RolloutFlagsInControl ~= nil then
			T.rollout_flags_in_control = RolloutFlagsInControl
		end
		local RolloutFlagsInVariant = Module.safeGet(Attributes, "RolloutFlagsInVariant")
		
		if RolloutFlagsInVariant ~= nil then
			T.rollout_flags_in_variant = RolloutFlagsInVariant
		end
	end
	if SentryIncludeIxpEnrolledExperimentsContext then
		local IxpEnrolledExperiments = Module.safeGet(Attributes, "IxpEnrolledExperiments")
		
		if IxpEnrolledExperiments ~= nil then
			T.ixp_enrolled_experiments = IxpEnrolledExperiments
		end
	end
	return T
end

local function parseNetworkContext(p1) --[[ Line: 534 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Module (copy)
	local T = {}
	local NetworkType = Module.safeGet(p1.attributes, "networkType")
	
	if NetworkType ~= nil then
		T.network_type = NetworkType
	end
	return T
end

local function parseOSContext(p1)
	-- upvalues: Module (copy)
	local T = {}
	local Attributes = p1.attributes
	local BaseOs = Module.safeGet(Attributes, "baseOs")
	
	if BaseOs ~= nil then
		T.name = BaseOs
	end
	local SystemVersion = Module.safeGet(Attributes, "systemVersion")
	
	if SystemVersion ~= nil then
		T.version = SystemVersion
	end
	return T
end

local function parseDeviceContext(p1)
	-- upvalues: Module (copy), toUnsignedInt (copy)
	local T = {}
	local Attributes = p1.attributes
	local DeviceName = Module.safeGet(Attributes, "deviceName")
	
	if DeviceName ~= nil then
		T.name = DeviceName
	end
	local BatteryLevel = Module.safeGet(Attributes, "batteryLevel")
	
	if BatteryLevel ~= nil then
		local Number: number? = tonumber(BatteryLevel)
		
		if Number ~= nil then
			T.battery_level = Number
		end
	end
	local Manufacturer = Module.safeGet(Attributes, "manufacturer")
	
	if Manufacturer ~= nil then
		T.manufacturer = Manufacturer
	end
	local MaxMemory = Module.safeGet(Attributes, "maxMemory")
	
	if MaxMemory ~= nil then
		local UnsignedInt = toUnsignedInt(MaxMemory)
		if UnsignedInt ~= nil then
			T.memory_size = UnsignedInt
		end
	end
	local AvailRAM = Module.safeGet(Attributes, "availRAM")
	
	if AvailRAM ~= nil then
		local UnsignedInt = toUnsignedInt(AvailRAM)
		if UnsignedInt ~= nil then
			T.free_memory = UnsignedInt
		end
	end
	local MaxResolution = Module.safeGet(Attributes, "maxResolution")
	
	if MaxResolution ~= nil then
		T.screen_resolution = MaxResolution
	end
	local ThermalStatus = Module.safeGet(Attributes, "thermalStatus")
	
	if ThermalStatus ~= nil then
		T.thermal_status = ThermalStatus
	end
	local CpuLogicalCount = Module.safeGet(Attributes, "cpuLogicalCount")
	
	if CpuLogicalCount ~= nil then
		local UnsignedInt = toUnsignedInt(CpuLogicalCount)
		if UnsignedInt ~= nil then
			T.processor_count = UnsignedInt
		end
	end
	local CpuCoreCount = Module.safeGet(Attributes, "cpuCoreCount")
	
	if CpuCoreCount ~= nil then
		local UnsignedInt = toUnsignedInt(CpuCoreCount)
		if UnsignedInt ~= nil then
			T.cpu_core_count = UnsignedInt
		end
	end
	local CpuMake = Module.safeGet(Attributes, "cpuMake")
	
	if CpuMake ~= nil then
		T.cpu_description = CpuMake
	end
	local CpuPhysCount = Module.safeGet(Attributes, "cpuPhysCount")
	
	if CpuPhysCount ~= nil then
		local UnsignedInt = toUnsignedInt(CpuPhysCount)
		if UnsignedInt ~= nil then
			T.cpu_physical_count = UnsignedInt
		end
	end
	local CpuSpeed = Module.safeGet(Attributes, "cpuSpeed")
	
	if CpuSpeed ~= nil then
		local UnsignedInt = toUnsignedInt(CpuSpeed)
		if UnsignedInt ~= nil then
			T.cpu_speed = UnsignedInt
		end
	end
	return T
end

local function parseCustomMetadataContexts(p1)
	local T = {}
	local CustomMetadata = p1.customMetadata
	
	if type(CustomMetadata) ~= "table" then
		return T
	end
	for i, Value in CustomMetadata do
		if type(Value) == "table" and next(Value) ~= nil then
			T[i] = Value
		end
	end
	return T
end

function Module.parseErrorToContext(p2)
	-- upvalues: parseAppContext (copy), Module (copy), parseOSContext (copy), parseDeviceContext (copy), parseCustomMetadataContexts (copy), parseNetworkContext (copy)
	local Data = { app = parseAppContext(p2) }
	Data.network = parseNetworkContext(p2)
	Data.os = parseOSContext(p2)
	Data.device = parseDeviceContext(p2)
	
	for i, Value in parseCustomMetadataContexts(p2) do
		Data[i] = Value
	end
	return Data
end

return Module