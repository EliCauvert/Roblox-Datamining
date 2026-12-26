-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local TModule = require(Parent.t)
local _ = require(script.Parent.SystemInfoProtocolTypes)
local Module = {
	GET_SYSTEM_INFO_DESCRIPTOR = {
		fid = MessageBus.getMessageId("SystemInfo", "getSystemInfo"),
		validateParams = TModule.table
	},
	InfoNames = {
		MANUFACTURER = "manufacturer",
		DEVICE_NAME = "deviceName",
		MAX_MEMORY = "maxMemory",
		MAX_RESOLUTION = "maxResolution",
		BASE_OS = "baseOs",
		SYSTEM_VERSION = "systemVersion",
		APP_VERSION = "appVersion",
		CPU_MAKE = "cpuMake",
		IS_64BIT = "is64bit",
		CPU_LOGICAL_COUNT = "cpuLogicalCount",
		CPU_CORE_COUNT = "cpuCoreCount",
		CPU_PHYS_COUNT = "cpuPhysCount",
		CPU_SPEED = "cpuSpeed",
		GPU = "GPU",
		AVAIL_RAM = "availRAM",
		NETWORK_TYPE = "networkType",
		BATTERY_LEVEL = "batteryLevel",
		THERMAL_STATUS = "thermalStatus"
	}
}
Module.ALL_INFO_NAMES = {
	Module.InfoNames.MANUFACTURER, Module.InfoNames.DEVICE_NAME,
	Module.InfoNames.MAX_MEMORY, Module.InfoNames.MAX_RESOLUTION,
	Module.InfoNames.BASE_OS, Module.InfoNames.SYSTEM_VERSION,
	Module.InfoNames.APP_VERSION, Module.InfoNames.CPU_MAKE,
	Module.InfoNames.IS_64BIT, Module.InfoNames.CPU_LOGICAL_COUNT,
	Module.InfoNames.CPU_CORE_COUNT, Module.InfoNames.CPU_PHYS_COUNT,
	Module.InfoNames.CPU_SPEED, Module.InfoNames.GPU, Module.InfoNames.AVAIL_RAM,
	Module.InfoNames.NETWORK_TYPE
}

if game:GetEngineFeature("NewSystemInfoFeaturesEnabled") then
	table.insert(Module.ALL_INFO_NAMES, Module.InfoNames.BATTERY_LEVEL)
	table.insert(Module.ALL_INFO_NAMES, Module.InfoNames.THERMAL_STATUS)
end
Module.__index = Module

function Module.new(p1)
	-- upvalues: MessageBus (copy), Module (copy)
	return (setmetatable({ messageBus = p1 or MessageBus }, Module))
end

function Module:getSystemInfo(p1)
	return self.messageBus.call(self.GET_SYSTEM_INFO_DESCRIPTOR, p1)
end

Module.default = Module.new()

return Module