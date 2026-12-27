local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("IntervalPerformanceTracker").Parent
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local Default = LoggingProtocolModule.default
local IsSpatialFunction = require(Parent.AppCommonLib).isSpatial
local DeviceTier = require(Parent.Devices).DeviceTier
local FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels = require(Parent.SharedFlags).FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels
local JANKYFRAMEBANDS = require(script.Parent.ScrollFrameBands).JANKY_FRAME_BANDS
local config = {
	eventName = "luaScrollFrameBucket",
	links = "",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 2026, 9, 1 },
	description = if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels then "Per-frame-time-band frame counts for scroll perf; one increment per band per scroll session. Carries length_band and velocity_band labels when available." else "Per-frame-time-band frame counts for scroll perf; one increment per band per scroll session."
}
local config1 = {
	eventName = "luaScrollSession",
	links = "",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 2026, 9, 1 },
	description = if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels then "Completed scroll-session count for scroll perf; one increment per session. Carries a jank_band label (per-session % of frames >= 18 ms, bucketed) so sum by jank_band is the session count and the per-band split reproduces the rollup's sessions_jank_* histogram. Also carries length_band (seconds) and velocity_band (screens per second) when available." else "Completed scroll-session count for scroll perf; one increment per session. Carries a jank_band label (per-session % of frames >= 18 ms, bucketed) so sum by jank_band is the session count and the per-band split reproduces the rollup's sessions_jank_* histogram."
}

local function _(p1, List, p2)
	for i, value in List do
		if p1 < value then
			return p2[i]
		end
	end
	return p2[#p2]
end

local list = {
	2, 4, 6, 8, 10, 15, 20, 25, 30, 40, 50, 60, 80
}
local list1 = {
	"0_2", "2_4", "4_6", "6_8", "8_10", "10_15", "15_20", "20_25", "25_30",
	"30_40", "40_50", "50_60", "60_80", "80_100"
}

local _ = function(p3)
	-- upvalues: list (copy), list1 (copy)
	for i, value in list do
		if p3 < value then
			return list1[i]
		end
	end
	return list1[#list1]
end

local list2 = { 1.5, 3 }
local list3 = { "0_to_1_5s", "1_5s_to_3s", "3s_plus" }
local list4 = { 0.75, 1.5 }
local list5 = { "0_to_0_75", "0_75_to_1_5", "1_5_plus" }
local DeviceMemoryTier = nil

local _ = function()
	-- upvalues: DeviceMemoryTier (ref), DeviceTier (copy)
	if DeviceMemoryTier == nil then
		DeviceMemoryTier = DeviceTier.GetDeviceMemoryTier()
	end
	return DeviceMemoryTier or "unknown"
end

local _ = function()
	-- upvalues: IsSpatialFunction (copy), UserInputService (copy)
	if IsSpatialFunction() then
		return "VR"
	else
		local Success, Result = pcall(function()
			-- upvalues: UserInputService (upval)
			return UserInputService:GetPlatform()
		end)
		
		return if Success and Result then Result.Name else nil
	end
end

return function(p4)
	-- upvalues: HttpService (copy), DeviceMemoryTier (ref), DeviceTier (copy), IsSpatialFunction (copy), UserInputService (copy), FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (copy), list2 (copy), list3 (copy), list4 (copy), list5 (copy), JANKYFRAMEBANDS (copy), Default (copy), config (copy), list (copy), list1 (copy), config1 (copy)
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), p4 (copy)
		return HttpService:JSONDecode(p4.frameBucketsJson)
	end)
	
	if not Success or typeof(Result) ~= "table" then return end
	local Tbl = { intervalName = p4.intervalName }
	
	if DeviceMemoryTier == nil then
		DeviceMemoryTier = DeviceTier.GetDeviceMemoryTier()
	end
	Tbl.mem_tier = DeviceMemoryTier or "unknown"
	local Name = nil
	
	if IsSpatialFunction() then
		Name = "VR"
	else
		local Success1, Result1 = pcall(function()
			-- upvalues: UserInputService (upval)
			return UserInputService:GetPlatform()
		end)
		Name = if Success1 and Result1 then Result1.Name else nil
	end
	if Name then
		Tbl.platform = Name
	end
	if p4.scrollType then
		Tbl.scroll_type = p4.scrollType
	end
	local ScrollSeconds = if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels then p4.scrollSeconds else nil
	
	if ScrollSeconds then
		local DistanceScreensRatio = if ScrollSeconds > 0 and p4.distanceScreens then p4.distanceScreens / ScrollSeconds else nil
		
		if ScrollSeconds <= 0 or DistanceScreensRatio and DistanceScreensRatio > 20 then
			Tbl.length_band = "unknown"
			Tbl.velocity_band = "unknown"
		else
			local Entry = nil
			for i, value in list2 do
				if ScrollSeconds < value then
					Entry = list3[i]
					Tbl.length_band = Entry
					local Velocity_band = nil
					
					if DistanceScreensRatio then
						for i1, value1 in list4 do
							if DistanceScreensRatio < value1 then
								Velocity_band = list5[i1]
							else
								continue
							end
						end
						Velocity_band = list5[#list5]
					else
						Velocity_band = "unknown"
					end
					Tbl.velocity_band = Velocity_band
				else
					continue
				end
			end
			Entry = list3[#list3]
		end
	end
	local Total = 0
	local Total1 = 0
	
	for Bucket, Amount in Result do
		if typeof(Amount) == "number" and Amount > 0 then
			Total += Amount
			
			if JANKYFRAMEBANDS[Bucket] then
				Total1 += Amount
			end
			local Copy = table.clone(Tbl)
			Copy.bucket = Bucket
			Default:logRobloxTelemetryCounter(config, Amount, Copy)
		end
	end
	if Total == 0 then return end
	local ScaledTotal = Total1 / Total * 100
	local Copy = table.clone(Tbl)
	local Entry = nil
	
	for i2, value2 in list do
		if ScaledTotal < value2 then
			Entry = list1[i2]
			Copy.jank_band = Entry
			Default:logRobloxTelemetryCounter(config1, 1, Copy)
			
			return
		end
	end
	Entry = list1[#list1]
end