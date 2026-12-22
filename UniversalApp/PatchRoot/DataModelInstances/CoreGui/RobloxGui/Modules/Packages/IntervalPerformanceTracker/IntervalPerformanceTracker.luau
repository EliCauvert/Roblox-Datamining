local Parent = script.Parent
local Parent1 = Parent.Parent
local GetRuntimeHostFunction = require(Parent1.Host.RuntimeHost).getRuntimeHost
local EncodeJsonModule = require(Parent1.HttpClient.encodeJson)
local HostFlagsModule = require(Parent1.PlatformFlags.hostFlags)
local FRAMEBUCKETKEYS = require(Parent.ScrollFrameBands).FRAME_BUCKET_KEYS
local IntervalPerformanceTrackerAnalyticsModule = require(Parent.IntervalPerformanceTrackerAnalytics)
local SendFPSStatModule = require(Parent.sendFPSStat)
local SendScrollFrameCountersModule = require(Parent.sendScrollFrameCounters)
local RandomValue = math.random(0, 1000)
local List = {}

local function _(p1: number): boolean
	-- upvalues: RandomValue (copy), HostFlagsModule (copy)
	return p1 >= 1000 or RandomValue < math.max(p1, HostFlagsModule().FIntIntervalPerformanceTrackerEventStream)
end

local _ = function(p1: number): string
	return if p1 < 16 then "under_16" elseif p1 < 16.666666666666668 then "16_to_16_7" elseif p1 < 17.5 then "16_7_to_17_5" elseif p1 < 18 then "17_5_to_18" elseif p1 < 21 then "18_to_21" elseif p1 < 25 then "21_to_25" else "over_25"
end

local _ = function(p1, p2: number)
	local CountP2 = #p1
	
	return p1[math.clamp(math.ceil(p2 / 100 * CountP2), 1, CountP2)]
end

local _ = function(p1, p2: number): number
	local v1 = 10 ^ p2
	
	return math.round(p1 * v1) / v1
end

local _ = function(List, p1, p2)
	if p1 ~= nil then
		table.insert(List, (p2 - p1) * 1000)
	end
end

local _ = function(p1): number
	local FramesCount: number = p1.framesCount
	
	return if FramesCount == nil then 0 else FramesCount + 1
end

local config = {
	averageFPS = {
		reducer = function(p1, p2)
			local FramesCount: number = p1.framesCount
			p1.framesCount = if FramesCount == nil then 0 else FramesCount + 1
			p1.startTime = p1.startTime or p2
			
			return p1
		end,
		getResult = function(p1, StartTime)
			return if p1.framesCount == nil or p1.framesCount == 0 or p1.startTime == nil or StartTime == p1.startTime then nil else p1.framesCount / (StartTime - p1.startTime)
		end
	},
	framesCount = {
		reducer = function(p1, _)
			local FramesCount: number = p1.framesCount
			p1.framesCount = if FramesCount == nil then 0 else FramesCount + 1
			
			return p1
		end,
		getResult = function(p1, _)
			return p1.framesCount
		end
	},
	longestFrameTime = {
		reducer = function(p1, PreviousTime)
			p1.longestFrameTime = if p1.longestFrameTime == nil or p1.previousTime == nil then 0 else math.max(p1.longestFrameTime, PreviousTime - p1.previousTime)
			local FramesCount: number = p1.framesCount
			p1.framesCount = if FramesCount == nil then 0 else FramesCount + 1
			p1.previousTime = PreviousTime
			
			return p1
		end,
		getResult = function(p1, _)
			return if p1.framesCount < 1 then nil else p1.longestFrameTime
		end
	},
	duration = {
		reducer = function(p1, p2)
			p1.startTime = p1.startTime or p2
			
			return p1
		end,
		getResult = function(p1, p2)
			return p2 - p1.startTime
		end
	},
	standardDeviationFPS = {
		reducer = function(p1, PreviousTime)
			local FramesCount = p1.framesCount or 0
			local SumFPS = p1.sumFPS or 0
			local SumSquaredFPS = p1.sumSquaredFPS or 0
			
			if p1.previousTime ~= nil and p1.previousTime < PreviousTime then
				local Amount = 1 / (PreviousTime - p1.previousTime)
				FramesCount += 1
				SumFPS += Amount
				SumSquaredFPS += Amount * Amount
			end
			p1.framesCount = FramesCount
			p1.previousTime = PreviousTime
			p1.sumFPS = SumFPS
			p1.sumSquaredFPS = SumSquaredFPS
			
			return p1
		end,
		getResult = function(p1, _): number?
			if p1.framesCount == nil or p1.framesCount < 1 then
				return nil
			else
				local v1 = (p1.sumFPS or 0) / p1.framesCount
				
				return (math.sqrt((math.max((p1.sumSquaredFPS or 0) / p1.framesCount - v1 * v1, 0))))
			end
		end
	}
}

for i in config do
	table.insert(List, i)
end
config.rawFrameTimesMs = {
	reducer = function(p1, PreviousTime)
		local Frames = p1.frames or {}
		local PreviousTime1 = p1.previousTime
		
		if PreviousTime1 ~= nil then
			table.insert(Frames, (PreviousTime - PreviousTime1) * 1000)
		end
		p1.frames = Frames
		p1.previousTime = PreviousTime
		
		return p1
	end,
	getResult = function(p1, _)
		-- upvalues: EncodeJsonModule (copy)
		if p1.frames == nil or #p1.frames < 1 then
			return nil
		end
		local List = {}
		
		for _, frame in p1.frames do
			table.insert(List, math.round(frame * 100) / 100)
		end
		return EncodeJsonModule(List)
	end
}
config.frameTimeAvgMs = {
	reducer = function(p2, PreviousTime)
		local FramesCount = p2.framesCount or 0
		local SumMs = p2.sumMs or 0
		
		if p2.previousTime ~= nil then
			FramesCount += 1
			SumMs += (PreviousTime - p2.previousTime) * 1000
		end
		p2.framesCount = FramesCount
		p2.sumMs = SumMs
		p2.previousTime = PreviousTime
		
		return p2
	end,
	getResult = function(p2, _)
		return if p2.framesCount == nil or p2.framesCount < 1 then nil else p2.sumMs / p2.framesCount
	end
}
config.frameTimeStdDevMs = {
	reducer = function(p2, PreviousTime)
		local FramesCount = p2.framesCount or 0
		local SumMs = p2.sumMs or 0
		local SumSquaredMs = p2.sumSquaredMs or 0
		
		if p2.previousTime ~= nil then
			local ScaledPreviousTime = (PreviousTime - p2.previousTime) * 1000
			FramesCount += 1
			SumMs += ScaledPreviousTime
			SumSquaredMs += ScaledPreviousTime * ScaledPreviousTime
		end
		p2.framesCount = FramesCount
		p2.sumMs = SumMs
		p2.sumSquaredMs = SumSquaredMs
		p2.previousTime = PreviousTime
		
		return p2
	end,
	getResult = function(p2, _): number?
		if p2.framesCount == nil or p2.framesCount < 1 then
			return nil
		else
			local SumMsRatio = p2.sumMs / p2.framesCount
			
			return (math.sqrt((math.max(p2.sumSquaredMs / p2.framesCount - SumMsRatio * SumMsRatio, 0))))
		end
	end
}
config.frameTimeDistributionMs = {
	reducer = config.rawFrameTimesMs.reducer,
	getResult = function(p2, _)
		-- upvalues: EncodeJsonModule (copy)
		if p2.frames == nil or #p2.frames < 1 then
			return nil
		else
			local Copy = table.clone(p2.frames)
			table.sort(Copy)
			local CountCopy = #Copy
			local RoundedRatio = math.round(Copy[math.clamp(math.ceil(CountCopy * 0.5), 1, CountCopy)] * 100) / 100
			local CountCopy1 = #Copy
			local RoundedRatio1 = math.round(Copy[math.clamp(math.ceil(CountCopy1 * 0.95), 1, CountCopy1)] * 100) / 100
			local CountCopy2 = #Copy
			
			return EncodeJsonModule({
				p50 = RoundedRatio,
				p95 = RoundedRatio1,
				p99 = math.round(Copy[math.clamp(math.ceil(CountCopy2 * 0.99), 1, CountCopy2)] * 100) / 100
			})
		end
	end
}
config.frameBuckets = {
	reducer = function(p2, PreviousTime)
		-- upvalues: FRAMEBUCKETKEYS (copy)
		local Counts = p2.counts
		
		if Counts == nil then
			local t = {}
			
			for _, fRAMEBUCKETKEY in FRAMEBUCKETKEYS do
				t[fRAMEBUCKETKEY] = 0
			end
			Counts = t
		end
		local Counts1 = Counts
		
		if p2.previousTime ~= nil then
			local ScaledPreviousTime = (PreviousTime - p2.previousTime) * 1000
			local Under: string = if ScaledPreviousTime < 16 then "under_16" elseif ScaledPreviousTime < 16.666666666666668 then "16_to_16_7" elseif ScaledPreviousTime < 17.5 then "16_7_to_17_5" elseif ScaledPreviousTime < 18 then "17_5_to_18" elseif ScaledPreviousTime < 21 then "18_to_21" elseif ScaledPreviousTime < 25 then "21_to_25" else "over_25"
			Counts1[Under] += 1
		end
		p2.counts = Counts1
		p2.previousTime = PreviousTime
		
		return p2
	end,
	getResult = function(p3, _)
		-- upvalues: EncodeJsonModule (copy)
		return if p3.counts == nil then nil else EncodeJsonModule(p3.counts)
	end
}

local _ = function(p3)
	-- upvalues: List (copy)
	return if p3 and #p3 > 0 then p3 else List
end

local function updateMetrics(p3, NowResult)
	-- upvalues: config (copy)
	for _, value in p3.metricsToTrack do
		local Entry = config[value]
		
		if Entry then
			p3.metricsData[value] = Entry.reducer(p3.metricsData[value] or {}, NowResult)
		end
	end
end

local function getResult(p4, p5)
	-- upvalues: config (copy)
	local t = {}
	
	for _, value in p4.metricsToTrack do
		local Entry = config[value]
		
		if Entry then
			t[value] = Entry.getResult(p4.metricsData[value], p5)
		end
	end
	return t
end

local _ = function(Text, Text1): string
	return "IntervalPerformanceTracker_" .. Text .. "_" .. Text1
end

local function fireStatsTracking(p6, MetaData)
	-- upvalues: SendFPSStatModule (copy), HostFlagsModule (copy), SendScrollFrameCountersModule (copy)
	local AverageFPS = MetaData.averageFPS
	local FramesCount = MetaData.framesCount
	local LongestFrameTime = MetaData.longestFrameTime
	local IntervalName = MetaData.intervalName
	local IsCountersEnabled = p6.isCountersEnabled
	
	if not IsCountersEnabled and not p6.isEventStreamEnabled then return end
	if AverageFPS then
		SendFPSStatModule({
			statName = "IntervalPerformanceTracker_" .. "AverageFPS" .. "_" .. IntervalName,
			eventStreamName = IntervalName,
			metaData = MetaData,
			averageFps = if HostFlagsModule().FFlagAXFixAverageFPSCasing then AverageFPS else nil,
			interval = AverageFPS,
			shouldExcludeEventStream = not p6.isEventStreamEnabled
		})
	end
	if FramesCount and IsCountersEnabled then
		SendFPSStatModule({
			statName = "IntervalPerformanceTracker_" .. "FramesCount" .. "_" .. IntervalName,
			metaData = MetaData,
			interval = FramesCount
		})
	end
	if LongestFrameTime and IsCountersEnabled then
		SendFPSStatModule({
			statName = "IntervalPerformanceTracker_" .. "LongestFrameTime" .. "_" .. IntervalName,
			metaData = MetaData,
			interval = LongestFrameTime
		})
	end
	if IsCountersEnabled and MetaData.frameBuckets ~= nil then
		SendScrollFrameCountersModule({
			intervalName = IntervalName,
			scrollType = MetaData.scroll_type,
			frameCounts = p6.metricsData.frameBuckets.counts
		})
	end
end

return table.freeze({
	default = (function()
		-- upvalues: GetRuntimeHostFunction (copy), RandomValue (copy), HostFlagsModule (copy), List (copy), updateMetrics (copy), getResult (copy), IntervalPerformanceTrackerAnalyticsModule (copy), fireStatsTracking (copy)
		local Tbl = {}
		local RenderSteppedConnection = nil
		local OnHideResult: (() -> ())? = nil
		
		local function now()
			-- upvalues: GetRuntimeHostFunction (upval)
			return GetRuntimeHostFunction().clock.now()
		end
		
		local function _()
			-- upvalues: Tbl (copy), RenderSteppedConnection (ref), OnHideResult (ref)
			if next(Tbl) == nil and RenderSteppedConnection then
				RenderSteppedConnection:Disconnect()
				RenderSteppedConnection = nil
				
				if OnHideResult then
					OnHideResult()
					OnHideResult = nil
				end
			end
		end
		
		return {
			startTracking = function(Key, p6)
				-- upvalues: RandomValue (upval), HostFlagsModule (upval), Tbl (copy), List (upval), updateMetrics (upval), now (copy), RenderSteppedConnection (ref), GetRuntimeHostFunction (upval), OnHideResult (ref)
				local SampleRate: number = p6.sampleRate
				
				if SampleRate < 1000 and RandomValue >= math.max(SampleRate, HostFlagsModule().FIntIntervalPerformanceTrackerEventStream) then return end
				if not Tbl[Key] then
					local MetricsToTrack = p6.metricsToTrack
					local config = {
						metricsData = {},
						metricsToTrack = if MetricsToTrack and #MetricsToTrack > 0 then MetricsToTrack else List,
						isCountersEnabled = p6.isCountersEnabled,
						isEventStreamEnabled = p6.isEventStreamEnabled,
						extraFields = p6.extraFields
					}
					Tbl[Key] = config
					updateMetrics(config, now())
				end
				if not RenderSteppedConnection then
					RenderSteppedConnection = game:GetService("RunService").RenderStepped:Connect(function()
						-- upvalues: GetRuntimeHostFunction (upval), Tbl (upval), updateMetrics (upval)
						local NowResult = GetRuntimeHostFunction().clock.now()
						
						for _, value in Tbl do
							updateMetrics(value, NowResult)
						end
					end)
					OnHideResult = GetRuntimeHostFunction().lifecycle.onHide(function()
						-- upvalues: Tbl (upval), RenderSteppedConnection (upval), OnHideResult (upval)
						table.clear(Tbl)
						
						if next(Tbl) == nil and RenderSteppedConnection then
							RenderSteppedConnection:Disconnect()
							RenderSteppedConnection = nil
							
							if OnHideResult then
								OnHideResult()
								OnHideResult = nil
							end
						end
					end)
				end
			end,
			stopAndLogTracking = function(IntervalName)
				-- upvalues: Tbl (copy), getResult (upval), now (copy), IntervalPerformanceTrackerAnalyticsModule (upval), HostFlagsModule (upval), fireStatsTracking (upval), RenderSteppedConnection (ref), OnHideResult (ref)
				local Entry = Tbl[IntervalName]
				
				if Entry then
					local Result = getResult(Entry, now())
					local config = { intervalName = IntervalName }
					
					if Entry.extraFields then
						for i, extraField in Entry.extraFields do
							config[i] = extraField
						end
					end
					local Count = 0
					
					for i1, value in Result do
						if value ~= nil then
							Count += 1
						end
						if value ~= nil then
							config[i1] = value
						end
					end
					if Count > 0 then
						IntervalPerformanceTrackerAnalyticsModule.logIntervalEvent(config)
						
						if HostFlagsModule().FFlagDebugPrintIntervalPerformanceTrackerResults then
							print("IntervalPerformanceTracker:" .. tostring(IntervalName) .. " logged with results:")
							
							for i2, value1 in config do
								print("\t" .. tostring(i2) .. " = " .. tostring(value1))
							end
						end
					end
					fireStatsTracking(Entry, config)
					Tbl[IntervalName] = nil
				end
				if next(Tbl) == nil and RenderSteppedConnection then
					RenderSteppedConnection:Disconnect()
					RenderSteppedConnection = nil
					
					if OnHideResult then
						OnHideResult()
						OnHideResult = nil
					end
				end
			end
		}
	end)()
})