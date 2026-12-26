-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.1ms ]]

local IntervalPerformanceTracker = script:FindFirstAncestor("IntervalPerformanceTracker")
local Parent = IntervalPerformanceTracker.Parent
local Default = require(Parent.LoggingProtocol).default
local MockableProxyServicesModule = require(Parent.MockableProxyServices)
local RunService = MockableProxyServicesModule.RunService
local NewResult = require(IntervalPerformanceTracker.Logger):new(script.Name)
local IntervalPerformanceTrackerTelemetryConfigModule = require(script.Parent.IntervalPerformanceTrackerTelemetryConfig)
game:DefineFastFlag("DebugPrintIntervalPerformanceTrackerResults", false)
local SendFPSStatModule = require(script.Parent.sendFPSStat)
local SendScrollFrameCountersModule = require(script.Parent.sendScrollFrameCounters)
local _ = require(Parent.ScrollIntervalTracker)
local AXFixAverageFPSCasing = game:DefineFastFlag("AXFixAverageFPSCasing", false)
local AXIntervalPerformanceTrackerScrollFrameCounters = game:DefineFastFlag("AXIntervalPerformanceTrackerScrollFrameCounters", false)
local IntervalPerformanceTrackerScrollPositionSamples = game:DefineFastFlag("IntervalPerformanceTrackerScrollPositionSamples", false)
local IntervalPerformanceTrackerCancelOnAppHide = game:DefineFastFlag("IntervalPerformanceTrackerCancelOnAppHide", false)
local FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels = require(Parent.SharedFlags).FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels
local GetFIntIntervalPerformanceTrackerEventStreamFunction = require(Parent.SharedFlags).GetFIntIntervalPerformanceTrackerEventStream
local RandomValue = math.random(0, 1000)
local FIntIntervalPerformanceTrackerEventStream = GetFIntIntervalPerformanceTrackerEventStreamFunction()
local IsRandomValueBelow = RandomValue < FIntIntervalPerformanceTrackerEventStream

local function isSessionSampled(A: number): boolean --[[ Line: 53 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: RandomValue (copy), FIntIntervalPerformanceTrackerEventStream (copy)
	return A >= 1000 or RandomValue < math.max(A, FIntIntervalPerformanceTrackerEventStream)
end

local Data = {
	averageFPS = {
		reducer = function(p1)
			return {
				framesCount = if p1.framesCount == nil then 0 else p1.framesCount + 1,
				startTime = p1.startTime or tick()
			}
		end,
		getResult = function(p1)
			local CurrentTime = tick()
			
			return if p1.framesCount == nil or p1.framesCount == 0 or p1.startTime == nil or CurrentTime == p1.startTime then nil else p1.framesCount / (CurrentTime - p1.startTime)
		end
	},
	framesCount = {
		reducer = function(p1)
			return {
				framesCount = if p1.framesCount == nil then 0 else p1.framesCount + 1
			}
		end,
		getResult = function(p1)
			return p1.framesCount
		end
	},
	longestFrameTime = {
		reducer = function(_metricsTrackers)
			return {
				framesCount = if _metricsTrackers.framesCount == nil then 0 else _metricsTrackers.framesCount + 1,
				longestFrameTime = if _metricsTrackers.longestFrameTime == nil or _metricsTrackers.previousTime == nil then 0 else math.max(_metricsTrackers.longestFrameTime, tick() - _metricsTrackers.previousTime),
				previousTime = tick()
			}
		end,
		getResult = function(_metricsTrackers)
			return if _metricsTrackers.framesCount < 1 then nil else _metricsTrackers.longestFrameTime
		end
	},
	duration = {
		reducer = function(p1)
			return { startTime = p1.startTime or tick() }
		end,
		getResult = function(p1): number
			return tick() - p1.startTime
		end
	}
}

if game:DefineFastFlag("AXIntervalPerformanceTrackerFPSStandardDeviation", false) then
	Data.standardDeviationFPS = {
		reducer = function(p1)
			local CurrentTime = tick()
			local FramesCount = p1.framesCount or 0
			local SumFPS = p1.sumFPS or 0
			local SumSquaredFPS = p1.sumSquaredFPS or 0
			
			if p1.previousTime ~= nil and p1.previousTime < CurrentTime then
				local A = 1 / (CurrentTime - p1.previousTime)
				FramesCount += 1
				SumFPS += A
				SumSquaredFPS += A * A
			end
			return {
				framesCount = FramesCount,
				previousTime = CurrentTime,
				sumFPS = SumFPS,
				sumSquaredFPS = SumSquaredFPS
			}
		end,
		getResult = function(p1): number?
			if p1.framesCount == nil or p1.framesCount < 1 then
				return nil
			else
				local v1 = (p1.sumFPS or 0) / p1.framesCount
				
				return (math.sqrt((math.max((p1.sumSquaredFPS or 0) / p1.framesCount - v1 * v1, 0))))
			end
		end
	}
end
local AvailableMetricsEnum = {}
local List = {}

for i, _ in Data do
	AvailableMetricsEnum[i] = i
	table.insert(List, i)
end
local FrameBucketKeys = if AXIntervalPerformanceTrackerScrollFrameCounters then require(script.Parent.ScrollFrameBands).FRAME_BUCKET_KEYS else {
	"under_16", "16_to_16_7", "16_7_to_17_5", "17_5_to_18", "18_to_21", "21_to_25",
	"over_25"
}
local List1 = { "rawFrameTimesMs", "rawScrollPositionSamplesCsv" }

local function bucketKeyForFrameTimeMs(ScaledPreviousTime: number): string --[[ Line: 225 | Recovered 1 call inlined by the compiler ]]
	return if ScaledPreviousTime < 16 then "under_16" elseif ScaledPreviousTime < 16.666666666666668 then "16_to_16_7" elseif ScaledPreviousTime < 17.5 then "16_7_to_17_5" elseif ScaledPreviousTime < 18 then "17_5_to_18" elseif ScaledPreviousTime < 21 then "18_to_21" elseif ScaledPreviousTime < 25 then "21_to_25" else "over_25"
end

local function percentile(p1, p2: number)
	local CountP12 = #p1
	local CeiledCountP12 = math.ceil(p2 / 100 * CountP12)
	
	if CeiledCountP12 < 1 then
		CeiledCountP12 = 1
	elseif CountP12 < CeiledCountP12 then
		CeiledCountP12 = CountP12
	end
	return p1[CeiledCountP12]
end

local function roundTo(Scale, A: number): number
	local B = 10 ^ A
	
	return math.round(Scale * B) / B
end

local function appendFrameSample(List, PreviousTime, PreviousTime1) --[[ Line: 285 | Recovered 2 calls inlined by the compiler ]]
	if PreviousTime ~= nil then
		table.insert(List, (PreviousTime1 - PreviousTime) * 1000)
	end
end

local HttpService = game:GetService("HttpService")
Data.rawFrameTimesMs = {
	reducer = function(p1, PreviousTime)
		-- upvalues: appendFrameSample (copy)
		local Frames = p1.frames or {}
		local PreviousTime1 = p1.previousTime
		appendFrameSample(Frames, PreviousTime1, PreviousTime)
		return { frames = Frames, previousTime = PreviousTime }
	end,
	getResult = function(p1)
		-- upvalues: HttpService (copy)
		if p1.frames == nil or #p1.frames < 1 then
			return nil
		end
		local RoundedRatios = {}
		
		for _, Frame in p1.frames do
			table.insert(RoundedRatios, math.round(Frame * 100) / 100)
		end
		return HttpService:JSONEncode(RoundedRatios)
	end
}

if IntervalPerformanceTrackerScrollPositionSamples then
	Data.rawScrollPositionSamplesCsv = {
		reducer = function(p2, p3, p4)
			local TimestampsMs = p2.timestampsMs or {}
			local PositionsY = p2.positionsY or {}
			
			if p2.startTime ~= nil and p4 ~= nil then
				table.insert(TimestampsMs, (p3 - p2.startTime) * 1000)
				table.insert(PositionsY, p4)
			end
			return {
				timestampsMs = TimestampsMs,
				positionsY = PositionsY,
				startTime = p2.startTime or p3
			}
		end,
		getResult = function(p2)
			-- upvalues: HttpService (copy)
			local TimestampsMs = p2.timestampsMs
			local PositionsY = p2.positionsY
			
			if TimestampsMs == nil or PositionsY == nil or #TimestampsMs < 1 then
				return nil
			end
			local Buffer = table.create(#TimestampsMs)
			
			for i, TimestampsM in TimestampsMs do
				Buffer[i] = `{math.round(TimestampsM * 100) / 100},{math.round(PositionsY[i] * 100) / 100}`
			end
			return HttpService:JSONEncode(table.concat(Buffer, "\n"))
		end
	}
end
Data.frameTimeAvgMs = {
	reducer = function(p2, PreviousTime)
		local FramesCount = p2.framesCount or 0
		local SumMs = p2.sumMs or 0
		
		if p2.previousTime ~= nil then
			FramesCount += 1
			SumMs += (PreviousTime - p2.previousTime) * 1000
		end
		return {
			framesCount = FramesCount,
			sumMs = SumMs,
			previousTime = PreviousTime
		}
	end,
	getResult = function(p2)
		return if p2.framesCount == nil or p2.framesCount < 1 then nil else p2.sumMs / p2.framesCount
	end
}
Data.frameTimeStdDevMs = {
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
		return {
			framesCount = FramesCount,
			sumMs = SumMs,
			sumSquaredMs = SumSquaredMs,
			previousTime = PreviousTime
		}
	end,
	getResult = function(p2): number?
		if p2.framesCount == nil or p2.framesCount < 1 then
			return nil
		else
			local SumMsRatio = p2.sumMs / p2.framesCount
			
			return (math.sqrt((math.max(p2.sumSquaredMs / p2.framesCount - SumMsRatio * SumMsRatio, 0))))
		end
	end
}
Data.frameTimeDistributionMs = {
	reducer = function(p2, PreviousTime)
		-- upvalues: appendFrameSample (copy)
		local Frames = p2.frames or {}
		local PreviousTime1 = p2.previousTime
		appendFrameSample(Frames, PreviousTime1, PreviousTime)
		return { frames = Frames, previousTime = PreviousTime }
	end,
	getResult = function(p2)
		-- upvalues: HttpService (copy)
		if p2.frames == nil or #p2.frames < 1 then
			return nil
		end
		local Copy = table.clone(p2.frames)
		table.sort(Copy)
		local Input = {}
		local CountCopy = #Copy
		local CeiledCountCopy = math.ceil(CountCopy * 0.5)
		
		if CeiledCountCopy < 1 then
			CeiledCountCopy = 1
		elseif CountCopy < CeiledCountCopy then
			CeiledCountCopy = CountCopy
		end
		Input.p50 = math.round(Copy[CeiledCountCopy] * 100) / 100
		local CountCopy1 = #Copy
		local CeiledCountCopy1 = math.ceil(CountCopy1 * 0.95)
		
		if CeiledCountCopy1 < 1 then
			CeiledCountCopy1 = 1
		elseif CountCopy1 < CeiledCountCopy1 then
			CeiledCountCopy1 = CountCopy1
		end
		Input.p95 = math.round(Copy[CeiledCountCopy1] * 100) / 100
		local CountCopy2 = #Copy
		local CeiledCountCopy2 = math.ceil(CountCopy2 * 0.99)
		
		if CeiledCountCopy2 < 1 then
			CeiledCountCopy2 = 1
		elseif CountCopy2 < CeiledCountCopy2 then
			CeiledCountCopy2 = CountCopy2
		end
		Input.p99 = math.round(Copy[CeiledCountCopy2] * 100) / 100
		
		return HttpService:JSONEncode(Input)
	end
}
Data.frameBuckets = {
	reducer = function(p2, PreviousTime)
		-- upvalues: FrameBucketKeys (copy), bucketKeyForFrameTimeMs (copy)
		local Counts = nil
		if p2.counts == nil then
			Counts = {}
			
			for _, FrameBucketKey in FrameBucketKeys do
				Counts[FrameBucketKey] = 0
			end
		else
			Counts = p2.counts
		end
		if p2.previousTime ~= nil then
			local ScaledPreviousTime = (PreviousTime - p2.previousTime) * 1000
			local BucketKeyForFrameTimeMsResult: string = bucketKeyForFrameTimeMs(ScaledPreviousTime)
			Counts[BucketKeyForFrameTimeMsResult] += 1
		end
		return { counts = Counts, previousTime = PreviousTime }
	end,
	getResult = function(p3)
		-- upvalues: HttpService (copy)
		if p3.counts == nil then
			return nil
		else
			return HttpService:JSONEncode(p3.counts)
		end
	end
}

for _, Value in {
	"rawFrameTimesMs",
	"frameTimeAvgMs",
	"frameTimeStdDevMs",
	"frameTimeDistributionMs",
	"frameBuckets"
} do
	AvailableMetricsEnum[Value] = Value
end
if IntervalPerformanceTrackerScrollPositionSamples then
	AvailableMetricsEnum.rawScrollPositionSamplesCsv = "rawScrollPositionSamplesCsv"
end
local Module = {}
Module.__index = Module

function Module.new(_timeout, _metricsToTrack, _countersEnabled, _eventStreamEnabled, _extraFields, _scrollFrame)
	-- upvalues: Module (copy)
	local Data = {
		_startTime = nil,
		_metricsData = {},
		_timeout = _timeout,
		_metricsToTrack = _metricsToTrack,
		_countersEnabled = _countersEnabled,
		_eventStreamEnabled = _eventStreamEnabled,
		_extraFields = _extraFields,
		_scrollFrame = _scrollFrame
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module.getMetricsToTrack(p3)
	-- upvalues: List (copy)
	return if p3._metricsToTrack and #p3._metricsToTrack > 0 then p3._metricsToTrack else List
end

function Module:hasReachedTimeout(): boolean
	return self._timeout ~= nil and self._startTime ~= nil and self._timeout < tick() - self._startTime
end

function Module:updateMetrics()
	-- upvalues: IntervalPerformanceTrackerScrollPositionSamples (copy), Data (copy)
	if self._startTime == nil then
		self._startTime = tick()
	end
	local CurrentTime = tick()
	local Y = if IntervalPerformanceTrackerScrollPositionSamples and self._scrollFrame then self._scrollFrame.CanvasPosition.Y else nil
	
	for _, Value in self:getMetricsToTrack() do
		local Entry = Data[Value]
		
		if Entry then
			if not self._metricsData[Value] then
				self._metricsData[Value] = {}
			end
			self._metricsData[Value] = Entry.reducer(self._metricsData[Value], CurrentTime, Y)
		end
	end
end

function Module:getResult()
	-- upvalues: Data (copy)
	local T = {}
	
	for _, Value in self:getMetricsToTrack() do
		local Entry = Data[Value]
		
		if Entry then
			T[Value] = Entry.getResult(self._metricsData[Value])
		end
	end
	return T
end

local Module1 = {}
Module1.__index = Module1

function Module1.new()
	-- upvalues: Data (copy), AvailableMetricsEnum (copy), Module1 (copy), IntervalPerformanceTrackerCancelOnAppHide (copy), MockableProxyServicesModule (copy)
	local Data1 = {
		_renderSteppedConnection = nil,
		_metricsTrackers = Data,
		_intervals = {},
		availableMetricsEnum = AvailableMetricsEnum
	}
	setmetatable(Data1, Module1)
	
	if IntervalPerformanceTrackerCancelOnAppHide then
		local Success, Result = pcall(function()
			-- upvalues: MockableProxyServicesModule (upval)
			return MockableProxyServicesModule.AppLifecycleObserverService
		end)
		
		if Success and Result then
			Result.OnHide:Connect(function()
				-- upvalues: Data1 (copy)
				table.clear(Data1._intervals)
				Data1:disconnectUnusedRenderStepped()
			end)
		end
	end
	return Data1
end

function Module1:_updateIntervals()
	for i, Interval in self._intervals do
		Interval:updateMetrics()
		
		if Interval:hasReachedTimeout() then
			self:stopAndLogTracking(i)
		end
	end
end

function Module1:startTracking(p3, Timeout, MetricsToTrack, CountersEnabled, EventStreamEnabled, ExtraFields, ScrollFrame, p4: number)
	-- upvalues: RandomValue (copy), FIntIntervalPerformanceTrackerEventStream (copy), IsRandomValueBelow (copy), Module (copy), RunService (copy), isSessionSampled (copy)
	if p4 == nil then
		if not IsRandomValueBelow then return end
	elseif not isSessionSampled(p4) then
		return
	end
	if not self._intervals[p3] then
		local NewModule = Module.new(Timeout, MetricsToTrack, CountersEnabled, EventStreamEnabled, ExtraFields, ScrollFrame)
		self._intervals[p3] = NewModule
		NewModule:updateMetrics()
	end
	if not self._renderSteppedConnection then
		self._renderSteppedConnection = RunService.RenderStepped:Connect(function()
			-- upvalues: self (copy)
			self:_updateIntervals()
		end)
	end
end

function Module1:_fireStatsTracking(Tbl, p3)
	-- upvalues: NewResult (copy), List1 (copy), IntervalPerformanceTrackerScrollPositionSamples (copy), AXFixAverageFPSCasing (copy), SendFPSStatModule (copy), AXIntervalPerformanceTrackerScrollFrameCounters (copy), SendScrollFrameCountersModule (copy), FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (copy)
	local AverageFPS = Tbl.averageFPS
	local FramesCount = Tbl.framesCount
	local LongestFrameTime = Tbl.longestFrameTime
	local IntervalName = Tbl.intervalName
	local Interval = self._intervals[IntervalName]
	
	if not Interval then
		NewResult:warning(`Missing interval {IntervalName}`)
		
		return
	end
	local CountersEnabled = Interval._countersEnabled
	local EventStreamEnabled = Interval._eventStreamEnabled
	
	local function makeStatName(Text, Text1): string
		return "IntervalPerformanceTracker_" .. Text .. "_" .. Text1
	end
	
	local function cloneWithoutBulkSamples()
		-- upvalues: Tbl (copy), List1 (upval)
		local Copy = table.clone(Tbl)
		
		for _, Value in List1 do
			Copy[Value] = nil
		end
		return Copy
	end
	
	if not CountersEnabled and not EventStreamEnabled or not IntervalName then return end
	if AverageFPS then
		local Text = "IntervalPerformanceTracker_" .. "AverageFPS" .. "_" .. IntervalName
		local Copy = nil
		
		if IntervalPerformanceTrackerScrollPositionSamples then
			Copy = table.clone(Tbl)
			
			for _, Value in List1 do
				Copy[Value] = nil
			end
		else
			Copy = table.clone(Tbl)
		end
		Copy.duration = AverageFPS
		Copy.averageFps = if AXFixAverageFPSCasing then AverageFPS else nil
		SendFPSStatModule({
			statName = Text,
			eventStreamName = IntervalName,
			metaData = Copy,
			interval = AverageFPS,
			excludeCounters = not CountersEnabled,
			excludeEventStream = not EventStreamEnabled
		})
	end
	if FramesCount and CountersEnabled then
		local Text = "IntervalPerformanceTracker_" .. "FramesCount" .. "_" .. IntervalName
		local Copy = nil
		
		if IntervalPerformanceTrackerScrollPositionSamples then
			Copy = table.clone(Tbl)
			
			for _, Value1 in List1 do
				Copy[Value1] = nil
			end
		else
			Copy = table.clone(Tbl)
		end
		Copy.duration = FramesCount
		SendFPSStatModule({ statName = Text, metaData = Copy, interval = FramesCount })
	end
	if LongestFrameTime and Interval._countersEnabled then
		local Text = "IntervalPerformanceTracker_" .. "LongestFrameTime" .. "_" .. IntervalName
		local Copy = nil
		
		if IntervalPerformanceTrackerScrollPositionSamples then
			Copy = table.clone(Tbl)
			
			for _, Value2 in List1 do
				Copy[Value2] = nil
			end
		else
			Copy = table.clone(Tbl)
		end
		Copy.duration = LongestFrameTime
		SendFPSStatModule({
			statName = Text,
			metaData = Copy,
			interval = LongestFrameTime
		})
	end
	if AXIntervalPerformanceTrackerScrollFrameCounters and CountersEnabled then
		local FrameBuckets = Tbl.frameBuckets
		
		if FrameBuckets then
			SendScrollFrameCountersModule({
				intervalName = IntervalName,
				scrollType = Tbl.scroll_type,
				frameBucketsJson = FrameBuckets,
				scrollSeconds = if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels and p3 then p3.movingSeconds else nil,
				distanceScreens = if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels and p3 then p3.distanceScreens else nil
			})
		end
	end
end

function Module1:stopAndLogTracking(IntervalName, p4)
	-- upvalues: IsRandomValueBelow (copy), Default (copy), IntervalPerformanceTrackerTelemetryConfigModule (copy)
	if not IsRandomValueBelow and not self._intervals[IntervalName] then return end
	local Interval = self._intervals[IntervalName]
	
	if Interval then
		local Result = Interval:getResult()
		local Data = { intervalName = IntervalName }
		
		if Interval._extraFields then
			for i, ExtraField in Interval._extraFields do
				Data[i] = ExtraField
			end
		end
		local Count = 0
		
		for i1, Value in Result do
			if Value ~= nil then
				Count += 1
			end
			Data[i1] = Value
		end
		if Count > 0 then
			Default:logRobloxTelemetryEvent(IntervalPerformanceTrackerTelemetryConfigModule, nil, Data)
			
			if game:GetFastFlag("DebugPrintIntervalPerformanceTrackerResults") then
				print("IntervalPerformanceTracker:" .. tostring(IntervalName) .. " logged with results:")
				
				for i2, Entry in Data do
					print("\t" .. tostring(i2) .. " = " .. tostring(Entry))
				end
			end
		end
		self:_fireStatsTracking(Data, p4)
		self._intervals[IntervalName] = nil
	end
	self:disconnectUnusedRenderStepped()
end

function Module1:cancelTracking(p5)
	-- upvalues: IsRandomValueBelow (copy)
	if IsRandomValueBelow or self._intervals[p5] then
		self._intervals[p5] = nil
		self:disconnectUnusedRenderStepped()
	end
end

function Module1:disconnectUnusedRenderStepped()
	if not next(self._intervals) and self._renderSteppedConnection then
		self._renderSteppedConnection:Disconnect()
		self._renderSteppedConnection = nil
	end
end

Module1.class = Module1

return Module1.new()