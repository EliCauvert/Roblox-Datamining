-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local SocialExperiments = script:FindFirstAncestor("SocialExperiments")
local SystemInfoProtocol = require(SocialExperiments.Parent.SystemInfoProtocol).SystemInfoProtocol
local _ = require(SocialExperiments.DeviceGateFeature)
local T = {}
local T1 = {}

return function(p1)
	-- upvalues: T (copy), T1 (copy), SystemInfoProtocol (copy)
	if T[p1.featureName] == nil then
		T[p1.featureName] = p1.enabled
	end
	if T[p1.featureName] then
		if T1[p1.featureName] == nil then
			local _, _ = pcall(function()
				-- upvalues: SystemInfoProtocol (upval), p1 (copy), T1 (upval)
				local SystemInfo = SystemInfoProtocol.default:getSystemInfo({
					SystemInfoProtocol.InfoNames.DEVICE_NAME,
					SystemInfoProtocol.InfoNames.SYSTEM_VERSION,
					SystemInfoProtocol.InfoNames.BASE_OS
				})
				local DeviceName = SystemInfo.deviceName or "UnknownDeviceName"
				
				if typeof(DeviceName) == "string" then
					for Text in p1.deviceNameBlackListString:gmatch("([^|]+)") do
						if DeviceName:lower():find(Text:lower()) then
							T1[p1.featureName] = true
							
							return T1[p1.featureName]
						end
					end
				end
				local BaseOs = SystemInfo.baseOs or "UnknownOS"
				local SystemVersion = SystemInfo.systemVersion or "UnknownVersion"
				
				if typeof(BaseOs) == "string" and typeof(SystemVersion) == "string" then
					local Text1 = BaseOs .. ":" .. SystemVersion
					
					for Text2 in p1.osVersionBlackListString:gmatch("([^|]+)") do
						if Text1:lower():find(Text2:lower()) then
							T1[p1.featureName] = true
							
							return T1[p1.featureName]
						end
					end
				end
				T1[p1.featureName] = false
				
				return T1[p1.featureName]
			end)
			
			if T1[p1.featureName] == nil then
				T1[p1.featureName] = false
			end
		end
	else
		T1[p1.featureName] = false
	end
	return T1[p1.featureName]
end