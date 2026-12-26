-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local TelemetryService = require(Parent1.MockableProxyServices).TelemetryService
local _ = require(Parent.Enum.Placement)
local DeviceTier = require(Parent1.Devices).DeviceTier
local AppNavDeviceTier = game:DefineFastFlag("AppNavDeviceTier", false)
local FFlagAppNavTelemetryLogger = require(Parent1.SharedFlags).FFlagAppNavTelemetryLogger
local AppNavTelemetry = if FFlagAppNavTelemetryLogger then require(Parent1.Loggers).Logger:new("AppNavTelemetry") else nil
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}
local DeviceMemoryTier = if AppNavDeviceTier then DeviceTier.GetDeviceMemoryTier() else nil
local Config = {
	eventName = "AppNav_SwitchTab",
	throttlingPercentage = 10000,
	description = "App Nav switch tab",
	links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2026, 3, 12 }
}
local Config1 = {
	eventName = "AppNav_SwitchTab",
	throttlingPercentage = 10000,
	description = "App Nav switch tab",
	links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
	backends = { "EventIngest" },
	lastUpdated = { 2026, 3, 12 }
}
local Config2 = {
	eventName = "AppNav_IsVisibleChanged",
	throttlingPercentage = 10000,
	description = "App Nav isVisible prop changed",
	links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 26, 3, 17 }
}
local Config3 = {
	eventName = "AppNav_IsVisibleChanged",
	throttlingPercentage = 10000,
	description = "App Nav isVisible prop changed",
	links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
	backends = { "EventIngest" },
	lastUpdated = { 26, 3, 17 }
}
local Config4 = {
	eventName = "AppNav_PlacementChanged",
	throttlingPercentage = 10000,
	description = "App Nav placement prop changed",
	links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 3, 17 }
}
local Data = nil

local function reportSwitchTab(Previous_page, Current_page, Duration)
	-- upvalues: TelemetryService (copy), Config (copy), AppNavDeviceTier (copy), DeviceMemoryTier (copy), Config1 (copy), StandardizedFields (copy), FFlagAppNavTelemetryLogger (copy), AppNavTelemetry (ref)
	TelemetryService:LogStat(Config, {
		customFields = {
			previous_page = Previous_page,
			current_page = Current_page,
			device_tier = if AppNavDeviceTier then DeviceMemoryTier else nil
		}
	}, Duration)
	TelemetryService:LogEvent(Config1, {
		customFields = {
			previous_page = Previous_page,
			current_page = Current_page,
			duration = Duration
		},
		standardizedFields = StandardizedFields
	})
	
	if FFlagAppNavTelemetryLogger then
		AppNavTelemetry:info("AppNav switch_tab previous={} current={} duration_ms={} device_tier={}", tostring(Previous_page), tostring(Current_page), string.format("%.2f", Duration), (tostring(DeviceMemoryTier)))
	end
end

local Data1 = nil

local function reportVisibility(Is_visible, Duration)
	-- upvalues: TelemetryService (copy), Config2 (copy), AppNavDeviceTier (copy), DeviceMemoryTier (copy), Config3 (copy), StandardizedFields (copy), FFlagAppNavTelemetryLogger (copy), AppNavTelemetry (ref)
	TelemetryService:LogStat(Config2, {
		customFields = {
			is_visible = Is_visible,
			device_tier = if AppNavDeviceTier then DeviceMemoryTier else nil
		}
	}, Duration)
	TelemetryService:LogEvent(Config3, {
		customFields = { is_visible = Is_visible, duration = Duration },
		standardizedFields = StandardizedFields
	})
	
	if FFlagAppNavTelemetryLogger then
		AppNavTelemetry:info("AppNav is_visible_changed is_visible={} duration_ms={} device_tier={}", tostring(Is_visible), string.format("%.2f", Duration), (tostring(DeviceMemoryTier)))
	end
end

local Previous_placement = nil

return {
	logSwitchTabStart = function(PreviousPage, NextPage)
		-- upvalues: Data (ref)
		Data = {
			previousPage = PreviousPage,
			nextPage = NextPage,
			startTime = os.clock()
		}
	end,
	logSwitchTabEnd = function(Current_page)
		-- upvalues: Data (ref), reportSwitchTab (copy)
		if not Data then return end
		if Current_page == Data.nextPage then
			local PreviousPage = Data.previousPage
			local ScaledClockTime = (os.clock() - Data.startTime) * 1000
			Data = nil
			reportSwitchTab(PreviousPage, Current_page, ScaledClockTime)
		else
			Data = nil
		end
	end,
	logVisibilityStart = function(NextValue)
		-- upvalues: Data1 (ref)
		Data1 = { nextValue = NextValue, startTime = os.clock() }
	end,
	logVisibilityEnd = function(Is_visible)
		-- upvalues: Data1 (ref), reportVisibility (copy)
		if not Data1 then return end
		if Is_visible == Data1.nextValue then
			local ScaledClockTime = (os.clock() - Data1.startTime) * 1000
			Data1 = nil
			reportVisibility(Is_visible, ScaledClockTime)
		else
			Data1 = nil
		end
	end,
	logPlacement = function(Current_placement)
		-- upvalues: Previous_placement (ref), TelemetryService (copy), Config4 (copy), FFlagAppNavTelemetryLogger (copy), AppNavTelemetry (ref)
		if Current_placement == Previous_placement then return end
		TelemetryService:LogCounter(Config4, {
			customFields = {
				previous_placement = Previous_placement,
				current_placement = Current_placement
			}
		})
		
		if FFlagAppNavTelemetryLogger then
			AppNavTelemetry:info("AppNav placement_changed previous={} current={}", tostring(Previous_placement), (tostring(Current_placement)))
		end
		Previous_placement = Current_placement
	end,
	reset = function()
		-- upvalues: Data (ref), Data1 (ref), Previous_placement (ref)
		Data = nil
		Data1 = nil
		Previous_placement = nil
	end
}