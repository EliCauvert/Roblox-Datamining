local Parent = script.Parent
local Parent1 = Parent.Parent
local DeviceTierModule = require(Parent1.Devices.DeviceTier)
local GetPlatformEnumNameModule = require(Parent1.TelemetryFields.getPlatformEnumName)
local GetPlatformNameModule = require(Parent1.TelemetryFields.getPlatformName)
local IntervalPerformanceTrackerAnalyticsModule = require(Parent.IntervalPerformanceTrackerAnalytics)
local ScrollFrameBandsModule = require(Parent.ScrollFrameBands)
local FRAMEBUCKETKEYS = ScrollFrameBandsModule.FRAME_BUCKET_KEYS
local JANKYFRAMEBANDS = ScrollFrameBandsModule.JANKY_FRAME_BANDS
local Frozen = table.freeze({
	2, 4, 6, 8, 10, 15, 20, 25, 30, 40, 50, 60, 80
})
local Tbl = {
	"0_2", "2_4", "4_6", "6_8", "8_10", "10_15", "15_20", "20_25", "25_30",
	"30_40", "40_50", "50_60", "60_80", "80_100"
}
table.freeze(Tbl)

local function _(p1)
	-- upvalues: Frozen (copy), Tbl (copy)
	for i, value in Frozen do
		if p1 < value then
			return Tbl[i]
		end
	end
	return Tbl[#Tbl]
end

local _ = function()
	-- upvalues: DeviceTierModule (copy)
	return DeviceTierModule.getDeviceMemoryTier() or "unknown"
end

local _ = function()
	-- upvalues: GetPlatformNameModule (copy), GetPlatformEnumNameModule (copy)
	if GetPlatformNameModule() == "VR" then
		return "VR"
	else
		local Success, Result = pcall(GetPlatformEnumNameModule)
		
		return if Success then Result else nil
	end
end

return function(p2)
	-- upvalues: DeviceTierModule (copy), GetPlatformNameModule (copy), GetPlatformEnumNameModule (copy), FRAMEBUCKETKEYS (copy), JANKYFRAMEBANDS (copy), IntervalPerformanceTrackerAnalyticsModule (copy), Frozen (copy), Tbl (copy)
	local FrameCounts = p2.frameCounts
	local DeviceMemoryTier = DeviceTierModule.getDeviceMemoryTier() or "unknown"
	local Platform = nil
	
	if GetPlatformNameModule() == "VR" then
		Platform = "VR"
	else
		local Success, Result = pcall(GetPlatformEnumNameModule)
		Platform = if Success then Result else nil
	end
	local Total = 0
	local Total1 = 0
	
	for _, fRAMEBUCKETKEY in FRAMEBUCKETKEYS do
		local FrameCount: number = FrameCounts[fRAMEBUCKETKEY]
		
		if typeof(FrameCount) == "number" and FrameCount > 0 then
			Total += FrameCount
			
			if JANKYFRAMEBANDS[fRAMEBUCKETKEY] then
				Total1 += FrameCount
			end
			IntervalPerformanceTrackerAnalyticsModule.sendFrameBucket({
				intervalName = p2.intervalName,
				mem_tier = DeviceMemoryTier,
				platform = Platform,
				scroll_type = p2.scrollType,
				bucket = fRAMEBUCKETKEY
			}, FrameCount)
		end
	end
	if Total == 0 then return end
	local ScaledTotal = Total1 / Total * 100
	local config = {
		intervalName = p2.intervalName,
		mem_tier = DeviceMemoryTier,
		platform = Platform,
		scroll_type = p2.scrollType
	}
	local Entry = nil
	
	for i, value in Frozen do
		if ScaledTotal < value then
			Entry = Tbl[i]
			config.jank_band = Entry
			IntervalPerformanceTrackerAnalyticsModule.sendScrollSession(config)
			
			return
		end
	end
	Entry = Tbl[#Tbl]
end