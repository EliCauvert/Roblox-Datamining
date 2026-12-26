-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("IntervalPerformanceTracker").Parent
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local Default = LoggingProtocolModule.default
local IsSpatialFunction = require(Parent.AppCommonLib).isSpatial
local DeviceTier = require(Parent.Devices).DeviceTier
local FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels = require(Parent.SharedFlags).FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels
local JankyFrameBands = require(script.Parent.ScrollFrameBands).JANKY_FRAME_BANDS
local Data = {
	eventName = "luaScrollFrameBucket",
	links = "",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 2026, 9, 1 },
	description = if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels then "Per-frame-time-band frame counts for scroll perf; one increment per band per scroll session. Carries length_band and velocity_band labels when available." else "Per-frame-time-band frame counts for scroll perf; one increment per band per scroll session."
}
local Data1 = {
	eventName = "luaScrollSession",
	links = "",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 2026, 9, 1 },
	description = if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels then "Completed scroll-session count for scroll perf; one increment per session. Carries a jank_band label (per-session % of frames >= 18 ms, bucketed) so sum by jank_band is the session count and the per-band split reproduces the rollup's sessions_jank_* histogram. Also carries length_band (seconds) and velocity_band (screens per second) when available." else "Completed scroll-session count for scroll perf; one increment per session. Carries a jank_band label (per-session % of frames >= 18 ms, bucketed) so sum by jank_band is the session count and the per-band split reproduces the rollup's sessions_jank_* histogram."
}

local function bandFor(p1, List, p2)
	for i, Value in List do
		if p1 < Value then
			return p2[i]
		end
	end
	return p2[#p2]
end

local List = {
	2, 4, 6, 8, 10, 15, 20, 25, 30, 40, 50, 60, 80
}
local List1 = {
	"0_2", "2_4", "4_6", "6_8", "8_10", "10_15", "15_20", "20_25", "25_30",
	"30_40", "40_50", "50_60", "60_80", "80_100"
}

local function jankBandForRate(p3)
	-- upvalues: List (copy), List1 (copy)
	for i, Value in List do
		if p3 < Value then
			return List1[i]
		end
	end
	return List1[#List1]
end

local List2 = { 1.5, 3 }
local List3 = { "0_to_1_5s", "1_5s_to_3s", "3s_plus" }
local List4 = { 0.75, 1.5 }
local List5 = { "0_to_0_75", "0_75_to_1_5", "1_5_plus" }
local DeviceMemoryTier = nil

local function getMemTier() --[[ Line: 109 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DeviceMemoryTier (ref), DeviceTier (copy)
	if DeviceMemoryTier == nil then
		DeviceMemoryTier = DeviceTier.GetDeviceMemoryTier()
	end
	return DeviceMemoryTier or "unknown"
end

local function getPlatform() --[[ Line: 116 | Recovered 1 call inlined by the compiler ]]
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
	-- upvalues: HttpService (copy), DeviceMemoryTier (ref), DeviceTier (copy), IsSpatialFunction (copy), UserInputService (copy), FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (copy), List2 (copy), List3 (copy), List4 (copy), List5 (copy), JankyFrameBands (copy), Default (copy), Data (copy), List (copy), List1 (copy), Data1 (copy), getMemTier (copy), getPlatform (copy)
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), p4 (copy)
		return HttpService:JSONDecode(p4.frameBucketsJson)
	end)
	
	if not Success or typeof(Result) ~= "table" then return end
	local Tbl = { intervalName = p4.intervalName }
	Tbl.mem_tier = getMemTier()
	local Platform = getPlatform()
	if Platform then
		Tbl.platform = Platform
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
			local Flag = false
			local Item = nil
			
			for i, Value in List2 do
				if ScrollSeconds < Value then
					Item = List3[i]
					Flag = true
					break
				end
			end
			if not Flag then
				Item = List3[#List3]
			end
			Tbl.length_band = Item
			local Velocity_band = nil
			
			if DistanceScreensRatio then
				local Flag1 = false
				
				for i, Value1 in List4 do
					if DistanceScreensRatio < Value1 then
						Velocity_band = List5[i]
						Flag1 = true
						break
					end
				end
				if not Flag1 then
					Velocity_band = List5[#List5]
				end
			else
				Velocity_band = "unknown"
			end
			Tbl.velocity_band = Velocity_band
		end
	end
	local Total = 0
	local Total1 = 0
	
	for Bucket, Value2 in Result do
		if typeof(Value2) == "number" and Value2 > 0 then
			Total += Value2
			
			if JankyFrameBands[Bucket] then
				Total1 += Value2
			end
			local Copy = table.clone(Tbl)
			Copy.bucket = Bucket
			Default:logRobloxTelemetryCounter(Data, Value2, Copy)
		end
	end
	if Total == 0 then return end
	local ScaledTotal = Total1 / Total * 100
	local Copy = table.clone(Tbl)
	local Item = nil
	
	for i, Value3 in List do
		if ScaledTotal < Value3 then
			Item = List1[i]
			Copy.jank_band = Item
			Default:logRobloxTelemetryCounter(Data1, 1, Copy)
			
			return
		end
	end
	Item = List1[#List1]
	Copy.jank_band = Item
	Default:logRobloxTelemetryCounter(Data1, 1, Copy)
end