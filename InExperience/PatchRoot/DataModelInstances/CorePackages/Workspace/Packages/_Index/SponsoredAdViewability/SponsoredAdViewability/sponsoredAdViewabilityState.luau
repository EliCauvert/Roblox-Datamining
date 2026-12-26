-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 57.4ms ]]

local _ = require(script.Parent.calculateIntersectionRatio)
local _ = require(script.Parent.sponsoredAdViewabilityTypes)
local HighestProgresses = {
	0,
	25,
	50,
	75,
	100
}
local IabConfig = {
	IabDisplayStandard = "IabDisplayStandard",
	IabDisplayLarge = "IabDisplayLarge",
	FullView = "FullView",
	IabVideoStandard = "IabVideoStandard",
	FullViewVideo = "FullViewVideo"
}

local function newBand(Threshold, CurrentContinuousMs)
	return if CurrentContinuousMs == nil then {
		enteredAtMs = nil,
		cumulativeMs = 0,
		maxContinuousMs = 0,
		threshold = Threshold
	} else {
		enteredAtMs = nil,
		pendingContinuity = false,
		cumulativeMs = 0,
		maxContinuousMs = 0,
		threshold = Threshold,
		currentContinuousMs = CurrentContinuousMs
	}
end

local function recordClosedWindow(Band, CurrentContinuousMs) --[[ Line: 143 | Recovered 96 calls inlined by the compiler ]]
	Band.cumulativeMs += CurrentContinuousMs
	
	if Band.maxContinuousMs < CurrentContinuousMs then
		Band.maxContinuousMs = CurrentContinuousMs
	end
	Band.enteredAtMs = nil
end

local function closeWindow(p1, p2)
	-- upvalues: recordClosedWindow (copy)
	local EnteredAtMs = p1.enteredAtMs
	local CurrentContinuousMs = p1.currentContinuousMs
	
	if CurrentContinuousMs == nil then
		if EnteredAtMs == nil then return end
		local ImageBandRequiresAnEndTimestampDelta = assert(p2, "image band requires an end timestamp") - EnteredAtMs
		recordClosedWindow(p1, ImageBandRequiresAnEndTimestampDelta)
	else
		if EnteredAtMs == nil and not p1.pendingContinuity then return end
		recordClosedWindow(p1, CurrentContinuousMs)
		p1.currentContinuousMs = 0
		p1.pendingContinuity = false
	end
end

local function updateBandTimer(p1, p2, EnteredAtMs)
	-- upvalues: recordClosedWindow (copy)
	if not (p1.threshold <= p2) then
		local EnteredAtMs1 = p1.enteredAtMs
		local CurrentContinuousMs = p1.currentContinuousMs
		
		if CurrentContinuousMs == nil then
			if EnteredAtMs1 == nil then return end
			local ImageBandRequiresAnEndTimestampDelta = assert(EnteredAtMs, "image band requires an end timestamp") - EnteredAtMs1
			recordClosedWindow(p1, ImageBandRequiresAnEndTimestampDelta)
		else
			if EnteredAtMs1 == nil and not p1.pendingContinuity then return end
			recordClosedWindow(p1, CurrentContinuousMs)
			p1.currentContinuousMs = 0
			p1.pendingContinuity = false
		end
	elseif p1.enteredAtMs == nil then
		p1.enteredAtMs = EnteredAtMs
	end
end

local function durationAsOf(p1, p2)
	local CumulativeMs = p1.cumulativeMs
	local MaxContinuousMs = p1.maxContinuousMs
	local EnteredAtMs = p1.enteredAtMs
	local CurrentContinuousMs = p1.currentContinuousMs
	local ImageBandRequiresTheCurrentTimestampDelta = nil
	
	if CurrentContinuousMs == nil then
		if EnteredAtMs ~= nil then
			ImageBandRequiresTheCurrentTimestampDelta = assert(p2, "image band requires the current timestamp") - EnteredAtMs
		end
	elseif EnteredAtMs ~= nil or p1.pendingContinuity then
		ImageBandRequiresTheCurrentTimestampDelta = CurrentContinuousMs
	end
	if ImageBandRequiresTheCurrentTimestampDelta ~= nil then
		CumulativeMs += ImageBandRequiresTheCurrentTimestampDelta
		
		if MaxContinuousMs < ImageBandRequiresTheCurrentTimestampDelta then
			MaxContinuousMs = ImageBandRequiresTheCurrentTimestampDelta
		end
	end
	return CumulativeMs, MaxContinuousMs
end

local function continuousVideoDurationAsOf(p1) --[[ Line: 205 | Recovered 1 call inlined by the compiler ]]
	return if p1.enteredAtMs == nil then 0 else p1.currentContinuousMs or 0
end

local function preserveVideoBandAcrossSourceChange(FullscreenBand) --[[ Line: 212 | Recovered 2 calls inlined by the compiler ]]
	if FullscreenBand.enteredAtMs ~= nil then
		FullscreenBand.enteredAtMs = nil
		FullscreenBand.pendingContinuity = true
	end
end

local function copyGeometry(LatchedGeometry)
	return {
		adSize = LatchedGeometry.adSize,
		viewportBounds = {
			min = LatchedGeometry.viewportBounds.min,
			max = LatchedGeometry.viewportBounds.max
		}
	}
end

local function audioOn(LastSnapshot): boolean --[[ Line: 229 | Recovered 3 calls inlined by the compiler ]]
	return LastSnapshot ~= nil and (LastSnapshot.isPlaying and LastSnapshot.audioLevel > 0)
end

local function isNonnegativeInteger(A: number): boolean
	return typeof(A) == "number" and A >= 0 and A % 1 == 0
end

local function isValidVideoPlaybackSnapshot(LastSnapshot): boolean
	local PlaybackPositionMs: number = LastSnapshot.playbackPositionMs
	local LoopCount: number = LastSnapshot.loopCount
	local EndedCount: number = LastSnapshot.endedCount
	local AudioLevel: number = LastSnapshot.audioLevel
	local VideoLengthMs: number = LastSnapshot.videoLengthMs
	
	return typeof(LastSnapshot.isPlaying) == "boolean" and (typeof(PlaybackPositionMs) == "number" and PlaybackPositionMs >= 0) and (typeof(LoopCount) == "number" and (LoopCount >= 0 and LoopCount % 1 == 0 and (if EndedCount == nil then typeof(AudioLevel) == "number" and (AudioLevel >= 0 and AudioLevel <= 1) and (VideoLengthMs == nil or typeof(VideoLengthMs) == "number" and VideoLengthMs > 0) else typeof(EndedCount) == "number" and (EndedCount >= 0 and EndedCount % 1 == 0) and (typeof(AudioLevel) == "number" and (AudioLevel >= 0 and AudioLevel <= 1) and (VideoLengthMs == nil or typeof(VideoLengthMs) == "number" and VideoLengthMs > 0)))))
end

local function realEstateOf(_lastRatio, p1) --[[ Line: 254 | Recovered 1 call inlined by the compiler ]]
	if p1 == nil then
		return 0
	else
		local ViewportBounds = p1.viewportBounds
		local ScaledX = (ViewportBounds.max.X - ViewportBounds.min.X) * (ViewportBounds.max.Y - ViewportBounds.min.Y)
		
		return if ScaledX <= 0 then 0 else _lastRatio * p1.adSize.X * p1.adSize.Y / ScaledX
	end
end

local Module = {}
Module.__index = Module

function Module.new(StartTimestampMs, Enabled)
	-- upvalues: newBand (copy), Module (copy)
	local IsEnabled = Enabled == true
	
	return (setmetatable({
		_displayLabel = nil,
		_lastSampleMs = nil,
		_lastRatio = 0,
		_lastRealEstate = 0,
		_percentWeightedSum = 0,
		_realEstateWeightedSum = 0,
		_visibleWeightedMs = 0,
		_minPercentSeen = nil,
		_maxPercentSeen = nil,
		_latchedGeometry = nil,
		_pausedAtMs = nil,
		_pausedDurationMs = 0,
		_finalized = false,
		_terminalSnapshot = nil,
		startTimestampMs = StartTimestampMs,
		_achieved = {},
		_band30 = newBand(0.3, if IsEnabled then 0 else nil),
		_band50 = newBand(0.5, if IsEnabled then 0 else nil),
		_band100 = newBand(1, if IsEnabled then 0 else nil),
		_inGridBand50 = if IsEnabled then {
			threshold = 0.5,
			enteredAtMs = nil,
			currentContinuousMs = 0,
			pendingContinuity = false,
			cumulativeMs = 0,
			maxContinuousMs = 0
		} else nil,
		_fullscreenBand50 = if IsEnabled then {
			threshold = 0.5,
			enteredAtMs = nil,
			currentContinuousMs = 0,
			pendingContinuity = false,
			cumulativeMs = 0,
			maxContinuousMs = 0
		} else nil,
		_video = if IsEnabled then {
			highestProgress = nil,
			lengthMs = nil,
			cumulativePlaytimeMs = 0,
			lastSampleMs = nil,
			lastSnapshot = nil,
			isFullscreen = false,
			cumulativeAudioPlaybackMs = 0,
			cumulative100PercentAudibleMs = 0,
			maxAudioLevel = 0,
			audioOnAtEvent = false
		} else nil
	}, Module))
end

function Module:_classifyDisplayOnce(AdSize)
	-- upvalues: IabConfig (copy)
	if self._displayLabel ~= nil then return end
	local ScaledX = AdSize.X * AdSize.Y
	
	if not (ScaledX <= 0) then
		self._displayLabel = if ScaledX > 242500 then IabConfig.IabDisplayLarge else IabConfig.IabDisplayStandard
	end
end

function Module:_tryFire(Band, MilestoneLabel, EnteredAtMs, _latchedGeometry, List, p1)
	-- upvalues: copyGeometry (copy), continuousVideoDurationAsOf (copy)
	if self._achieved[MilestoneLabel] then return end
	local Video = self._video
	local IsEnteredAtMsAbove = nil
	
	if Video == nil then
		local EnteredAtMs1 = Band.enteredAtMs
		IsEnteredAtMsAbove = EnteredAtMs1 ~= nil and EnteredAtMs - EnteredAtMs1 >= 1000
	else
		IsEnteredAtMsAbove = continuousVideoDurationAsOf(Band) >= (p1 or 1000)
	end
	if not IsEnteredAtMsAbove then return end
	local Band30 = self._band30
	local CumulativeMs = Band30.cumulativeMs
	local MaxContinuousMs = Band30.maxContinuousMs
	local EnteredAtMs2 = Band30.enteredAtMs
	local CurrentContinuousMs = Band30.currentContinuousMs
	local ImageBandRequiresTheCurrentTimestampDelta = nil
	
	if CurrentContinuousMs == nil then
		if EnteredAtMs2 ~= nil then
			ImageBandRequiresTheCurrentTimestampDelta = assert(EnteredAtMs, "image band requires the current timestamp") - EnteredAtMs2
		end
	elseif EnteredAtMs2 ~= nil or Band30.pendingContinuity then
		ImageBandRequiresTheCurrentTimestampDelta = CurrentContinuousMs
	end
	if ImageBandRequiresTheCurrentTimestampDelta ~= nil then
		CumulativeMs += ImageBandRequiresTheCurrentTimestampDelta
		
		if MaxContinuousMs < ImageBandRequiresTheCurrentTimestampDelta then
			MaxContinuousMs = ImageBandRequiresTheCurrentTimestampDelta
		end
	end
	local Cumulative30PercentInViewDurationMs = CumulativeMs
	local MaxContinuous30PercentInViewDurationMs = MaxContinuousMs
	local Band50 = self._band50
	local CumulativeMs1 = Band50.cumulativeMs
	local MaxContinuousMs1 = Band50.maxContinuousMs
	local EnteredAtMs3 = Band50.enteredAtMs
	local CurrentContinuousMs1 = Band50.currentContinuousMs
	local ImageBandRequiresTheCurrentTimestampDelta1 = nil
	
	if CurrentContinuousMs1 == nil then
		if EnteredAtMs3 ~= nil then
			ImageBandRequiresTheCurrentTimestampDelta1 = assert(EnteredAtMs, "image band requires the current timestamp") - EnteredAtMs3
		end
	elseif EnteredAtMs3 ~= nil or Band50.pendingContinuity then
		ImageBandRequiresTheCurrentTimestampDelta1 = CurrentContinuousMs1
	end
	if ImageBandRequiresTheCurrentTimestampDelta1 ~= nil then
		CumulativeMs1 += ImageBandRequiresTheCurrentTimestampDelta1
		
		if MaxContinuousMs1 < ImageBandRequiresTheCurrentTimestampDelta1 then
			MaxContinuousMs1 = ImageBandRequiresTheCurrentTimestampDelta1
		end
	end
	local Cumulative50PercentInViewDurationMs = CumulativeMs1
	local MaxContinuous50PercentInViewDurationMs = MaxContinuousMs1
	local Band100 = self._band100
	local CumulativeMs2 = Band100.cumulativeMs
	local MaxContinuousMs2 = Band100.maxContinuousMs
	local EnteredAtMs4 = Band100.enteredAtMs
	local CurrentContinuousMs2 = Band100.currentContinuousMs
	local ImageBandRequiresTheCurrentTimestampDelta2 = nil
	
	if CurrentContinuousMs2 == nil then
		if EnteredAtMs4 ~= nil then
			ImageBandRequiresTheCurrentTimestampDelta2 = assert(EnteredAtMs, "image band requires the current timestamp") - EnteredAtMs4
		end
	elseif EnteredAtMs4 ~= nil or Band100.pendingContinuity then
		ImageBandRequiresTheCurrentTimestampDelta2 = CurrentContinuousMs2
	end
	if ImageBandRequiresTheCurrentTimestampDelta2 ~= nil then
		CumulativeMs2 += ImageBandRequiresTheCurrentTimestampDelta2
		
		if MaxContinuousMs2 < ImageBandRequiresTheCurrentTimestampDelta2 then
			MaxContinuousMs2 = ImageBandRequiresTheCurrentTimestampDelta2
		end
	end
	local Data = {
		milestoneLabel = MilestoneLabel,
		geometry = copyGeometry(_latchedGeometry),
		viewabilitySessionStartTimestampMs = self.startTimestampMs,
		cumulative30PercentInViewDurationMs = Cumulative30PercentInViewDurationMs,
		cumulative50PercentInViewDurationMs = Cumulative50PercentInViewDurationMs,
		cumulative100PercentInViewDurationMs = CumulativeMs2,
		maxContinuous30PercentInViewDurationMs = MaxContinuous30PercentInViewDurationMs,
		maxContinuous50PercentInViewDurationMs = MaxContinuous50PercentInViewDurationMs,
		maxContinuous100PercentInViewDurationMs = MaxContinuousMs2
	}
	
	if Video ~= nil then
		local InGridBand50 = self._inGridBand50
		local FullscreenBand50 = self._fullscreenBand50
		
		if InGridBand50 == nil or FullscreenBand50 == nil then return end
		Data.isFullScreen = Video.isFullscreen
		Data.videoLengthMs = Video.lengthMs
		Data.maxAudioLevel = Video.maxAudioLevel
		local CumulativeMs3 = InGridBand50.cumulativeMs
		local _ = InGridBand50.maxContinuousMs
		local EnteredAtMs5 = InGridBand50.enteredAtMs
		local CurrentContinuousMs3 = InGridBand50.currentContinuousMs
		local ImageBandRequiresTheCurrentTimestampDelta3 = nil
		
		if CurrentContinuousMs3 == nil then
			if EnteredAtMs5 ~= nil then
				ImageBandRequiresTheCurrentTimestampDelta3 = assert(nil, "image band requires the current timestamp") - EnteredAtMs5
			end
		elseif EnteredAtMs5 ~= nil or InGridBand50.pendingContinuity then
			ImageBandRequiresTheCurrentTimestampDelta3 = CurrentContinuousMs3
		end
		if ImageBandRequiresTheCurrentTimestampDelta3 ~= nil then
			CumulativeMs3 += ImageBandRequiresTheCurrentTimestampDelta3
		end
		Data.cumulativeInGridViewDurationMs = CumulativeMs3
		local NewImageBandRequiresTheCurrentTimestampDelta = FullscreenBand50.cumulativeMs
		local _ = FullscreenBand50.maxContinuousMs
		local EnteredAtMs6 = FullscreenBand50.enteredAtMs
		local CurrentContinuousMs4 = FullscreenBand50.currentContinuousMs
		local ImageBandRequiresTheCurrentTimestampDelta21 = nil
		
		if CurrentContinuousMs4 == nil then
			if EnteredAtMs6 ~= nil then
				ImageBandRequiresTheCurrentTimestampDelta21 = assert(nil, "image band requires the current timestamp") - EnteredAtMs6
			end
		elseif EnteredAtMs6 ~= nil or FullscreenBand50.pendingContinuity then
			ImageBandRequiresTheCurrentTimestampDelta21 = CurrentContinuousMs4
		end
		if ImageBandRequiresTheCurrentTimestampDelta21 ~= nil then
			NewImageBandRequiresTheCurrentTimestampDelta += ImageBandRequiresTheCurrentTimestampDelta21
		end
		Data.cumulativeFullScreenViewDurationMs = NewImageBandRequiresTheCurrentTimestampDelta
	end
	self._achieved[MilestoneLabel] = true
	table.insert(List, Data)
end

function Module:_accumulate(EnteredAtMs, LastRatio: number, LatchedGeometry)
	-- upvalues: realEstateOf (copy)
	local LastSampleMs = self._lastSampleMs
	
	if LastSampleMs ~= nil and self._lastRatio > 0 then
		local EnteredAtMsDelta = EnteredAtMs - LastSampleMs
		
		if EnteredAtMsDelta > 0 then
			self._percentWeightedSum += self._lastRatio * EnteredAtMsDelta
			self._realEstateWeightedSum += self._lastRealEstate * EnteredAtMsDelta
			self._visibleWeightedMs += EnteredAtMsDelta
		end
	end
	self._lastSampleMs = EnteredAtMs
	self._lastRatio = LastRatio
	local RealEstateOfResult = realEstateOf(LastRatio, LatchedGeometry)
	self._lastRealEstate = RealEstateOfResult
	
	if LastRatio > 0 then
		if self._minPercentSeen == nil or LastRatio < self._minPercentSeen then
			self._minPercentSeen = LastRatio
		end
		if self._maxPercentSeen == nil or self._maxPercentSeen < LastRatio then
			self._maxPercentSeen = LastRatio
		end
	end
end

local function updateVideoBand(p1, p2, p3, p4, p5, Smallest, EnteredAtMs)
	-- upvalues: recordClosedWindow (copy)
	if p1.pendingContinuity then
		if p3 and p1.threshold <= p5 then
			p1.pendingContinuity = false
			p1.enteredAtMs = EnteredAtMs
			local CurrentContinuousMs1 = p1.currentContinuousMs
			
			if p2 and CurrentContinuousMs1 ~= nil then
				p1.currentContinuousMs = CurrentContinuousMs1 + Smallest
				
				return
			end
		else
			local EnteredAtMs1 = p1.enteredAtMs
			local CurrentContinuousMs = p1.currentContinuousMs
			
			if CurrentContinuousMs == nil then
				if EnteredAtMs1 == nil then return end
				local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs1
				recordClosedWindow(p1, ImageBandRequiresAnEndTimestampDelta)
			else
				if EnteredAtMs1 == nil and not p1.pendingContinuity then return end
				recordClosedWindow(p1, CurrentContinuousMs)
				p1.currentContinuousMs = 0
				p1.pendingContinuity = false
				
				return
			end
		end
	elseif p2 and p1.threshold <= p5 then
		if p4 < p1.threshold then
			local EnteredAtMs3 = p1.enteredAtMs
			local CurrentContinuousMs2 = p1.currentContinuousMs
			
			if CurrentContinuousMs2 == nil then
				if EnteredAtMs3 ~= nil then
					local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs3
					recordClosedWindow(p1, ImageBandRequiresAnEndTimestampDelta)
				end
			elseif EnteredAtMs3 ~= nil or p1.pendingContinuity then
				recordClosedWindow(p1, CurrentContinuousMs2)
				p1.currentContinuousMs = 0
				p1.pendingContinuity = false
			end
			if p3 then
				p1.enteredAtMs = EnteredAtMs
			end
		else
			if p1.enteredAtMs == nil then
				p1.enteredAtMs = EnteredAtMs
			end
			local CurrentContinuousMs3 = p1.currentContinuousMs
			
			if CurrentContinuousMs3 == nil then
				p1.enteredAtMs = nil
				p1.pendingContinuity = false
				
				return
			end
			p1.currentContinuousMs = CurrentContinuousMs3 + Smallest
			
			if not p3 then
				local EnteredAtMs4 = p1.enteredAtMs
				local CurrentContinuousMs4 = p1.currentContinuousMs
				
				if CurrentContinuousMs4 == nil then
					if EnteredAtMs4 == nil then return end
					local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs4
					recordClosedWindow(p1, ImageBandRequiresAnEndTimestampDelta)
				else
					if EnteredAtMs4 == nil and not p1.pendingContinuity then return end
					recordClosedWindow(p1, CurrentContinuousMs4)
					p1.currentContinuousMs = 0
					p1.pendingContinuity = false
					
					return
				end
			end
		end
	else
		local EnteredAtMs2 = p1.enteredAtMs
		local CurrentContinuousMs = p1.currentContinuousMs
		
		if CurrentContinuousMs == nil then
			if EnteredAtMs2 == nil then return end
			local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs2
			recordClosedWindow(p1, ImageBandRequiresAnEndTimestampDelta)
		else
			if EnteredAtMs2 == nil and not p1.pendingContinuity then return end
			recordClosedWindow(p1, CurrentContinuousMs)
			p1.currentContinuousMs = 0
			p1.pendingContinuity = false
		end
	end
end

local function updateModeBand(FullscreenBand, IsFullscreen, p1, p2, p3, p4, Smallest, LastSampleMs) --[[ Line: 500 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: updateVideoBand (copy)
	local IsFullscreen1 = IsFullscreen or FullscreenBand.pendingContinuity == true
	updateVideoBand(FullscreenBand, p1 and IsFullscreen1, p2 and IsFullscreen1, p3, p4, Smallest, LastSampleMs)
end

local function observedVideoMovementMs(PlaybackPositionMs, PlaybackPositionMs1, LoopCount, LoopCount1, LengthMs: number): number --[[ Line: 522 | Recovered 1 call inlined by the compiler ]]
	if PlaybackPositionMs == nil or PlaybackPositionMs1 == nil or LoopCount == nil or LoopCount1 == nil then
		return 0
	elseif LoopCount1 < LoopCount then
		return 0
	else
		local LoopCountDelta = LoopCount1 - LoopCount
		
		return if LoopCountDelta == 0 then math.max(0, PlaybackPositionMs1 - PlaybackPositionMs) elseif LengthMs == nil or LengthMs <= 0 then 0 else math.max(0, LoopCountDelta * LengthMs + PlaybackPositionMs1 - PlaybackPositionMs)
	end
end

local function videoProgressPercent(Enabled, LengthMs: number, PlaybackPositionMs): number --[[ Line: 553 | Recovered 1 call inlined by the compiler ]]
	return if Enabled then 100 elseif LengthMs == nil or LengthMs <= 0 then 0 else math.clamp(PlaybackPositionMs / LengthMs * 100, 0, 100)
end

function Module:_buildVideoProgressMilestone(VideoProgress, p1)
	-- upvalues: copyGeometry (copy)
	local Video = self._video
	local InGridBand50 = self._inGridBand50
	local FullscreenBand50 = self._fullscreenBand50
	
	if Video == nil or InGridBand50 == nil or FullscreenBand50 == nil then
		return nil
	end
	local Band30 = self._band30
	local CumulativeMs = Band30.cumulativeMs
	local MaxContinuousMs = Band30.maxContinuousMs
	local EnteredAtMs = Band30.enteredAtMs
	local CurrentContinuousMs = Band30.currentContinuousMs
	local ImageBandRequiresTheCurrentTimestampDelta = nil
	
	if CurrentContinuousMs == nil then
		if EnteredAtMs ~= nil then
			ImageBandRequiresTheCurrentTimestampDelta = assert(nil, "image band requires the current timestamp") - EnteredAtMs
		end
	elseif EnteredAtMs ~= nil or Band30.pendingContinuity then
		ImageBandRequiresTheCurrentTimestampDelta = CurrentContinuousMs
	end
	if ImageBandRequiresTheCurrentTimestampDelta ~= nil then
		CumulativeMs += ImageBandRequiresTheCurrentTimestampDelta
		
		if MaxContinuousMs < ImageBandRequiresTheCurrentTimestampDelta then
			MaxContinuousMs = ImageBandRequiresTheCurrentTimestampDelta
		end
	end
	local Cumulative30PercentInViewDurationMs = CumulativeMs
	local MaxContinuous30PercentInViewDurationMs = MaxContinuousMs
	local Band50 = self._band50
	local CumulativeMs1 = Band50.cumulativeMs
	local MaxContinuousMs1 = Band50.maxContinuousMs
	local EnteredAtMs1 = Band50.enteredAtMs
	local CurrentContinuousMs1 = Band50.currentContinuousMs
	local ImageBandRequiresTheCurrentTimestampDelta1 = nil
	
	if CurrentContinuousMs1 == nil then
		if EnteredAtMs1 ~= nil then
			ImageBandRequiresTheCurrentTimestampDelta1 = assert(nil, "image band requires the current timestamp") - EnteredAtMs1
		end
	elseif EnteredAtMs1 ~= nil or Band50.pendingContinuity then
		ImageBandRequiresTheCurrentTimestampDelta1 = CurrentContinuousMs1
	end
	if ImageBandRequiresTheCurrentTimestampDelta1 ~= nil then
		CumulativeMs1 += ImageBandRequiresTheCurrentTimestampDelta1
		
		if MaxContinuousMs1 < ImageBandRequiresTheCurrentTimestampDelta1 then
			MaxContinuousMs1 = ImageBandRequiresTheCurrentTimestampDelta1
		end
	end
	local Cumulative50PercentInViewDurationMs = CumulativeMs1
	local MaxContinuous50PercentInViewDurationMs = MaxContinuousMs1
	local Band100 = self._band100
	local CumulativeMs2 = Band100.cumulativeMs
	local MaxContinuousMs2 = Band100.maxContinuousMs
	local EnteredAtMs2 = Band100.enteredAtMs
	local CurrentContinuousMs2 = Band100.currentContinuousMs
	local ImageBandRequiresTheCurrentTimestampDelta2 = nil
	
	if CurrentContinuousMs2 == nil then
		if EnteredAtMs2 ~= nil then
			ImageBandRequiresTheCurrentTimestampDelta2 = assert(nil, "image band requires the current timestamp") - EnteredAtMs2
		end
	elseif EnteredAtMs2 ~= nil or Band100.pendingContinuity then
		ImageBandRequiresTheCurrentTimestampDelta2 = CurrentContinuousMs2
	end
	if ImageBandRequiresTheCurrentTimestampDelta2 ~= nil then
		CumulativeMs2 += ImageBandRequiresTheCurrentTimestampDelta2
		
		if MaxContinuousMs2 < ImageBandRequiresTheCurrentTimestampDelta2 then
			MaxContinuousMs2 = ImageBandRequiresTheCurrentTimestampDelta2
		end
	end
	local Cumulative100PercentInViewDurationMs = CumulativeMs2
	local MaxContinuous100PercentInViewDurationMs = MaxContinuousMs2
	local CumulativeMs3 = InGridBand50.cumulativeMs
	local _ = InGridBand50.maxContinuousMs
	local EnteredAtMs3 = InGridBand50.enteredAtMs
	local CurrentContinuousMs3 = InGridBand50.currentContinuousMs
	local ImageBandRequiresTheCurrentTimestampDelta21 = nil
	
	if CurrentContinuousMs3 == nil then
		if EnteredAtMs3 ~= nil then
			ImageBandRequiresTheCurrentTimestampDelta21 = assert(nil, "image band requires the current timestamp") - EnteredAtMs3
		end
	elseif EnteredAtMs3 ~= nil or InGridBand50.pendingContinuity then
		ImageBandRequiresTheCurrentTimestampDelta21 = CurrentContinuousMs3
	end
	if ImageBandRequiresTheCurrentTimestampDelta21 ~= nil then
		CumulativeMs3 += ImageBandRequiresTheCurrentTimestampDelta21
	end
	local CumulativeInGridViewDurationMs = CumulativeMs3
	local CumulativeMs4 = FullscreenBand50.cumulativeMs
	local _ = FullscreenBand50.maxContinuousMs
	local EnteredAtMs4 = FullscreenBand50.enteredAtMs
	local CurrentContinuousMs4 = FullscreenBand50.currentContinuousMs
	local ImageBandRequiresTheCurrentTimestampDelta3 = nil
	
	if CurrentContinuousMs4 == nil then
		if EnteredAtMs4 ~= nil then
			ImageBandRequiresTheCurrentTimestampDelta3 = assert(nil, "image band requires the current timestamp") - EnteredAtMs4
		end
	elseif EnteredAtMs4 ~= nil or FullscreenBand50.pendingContinuity then
		ImageBandRequiresTheCurrentTimestampDelta3 = CurrentContinuousMs4
	end
	if ImageBandRequiresTheCurrentTimestampDelta3 ~= nil then
		CumulativeMs4 += ImageBandRequiresTheCurrentTimestampDelta3
	end
	return {
		geometry = copyGeometry(p1),
		viewabilitySessionStartTimestampMs = self.startTimestampMs,
		cumulative30PercentInViewDurationMs = Cumulative30PercentInViewDurationMs,
		cumulative50PercentInViewDurationMs = Cumulative50PercentInViewDurationMs,
		cumulative100PercentInViewDurationMs = Cumulative100PercentInViewDurationMs,
		maxContinuous30PercentInViewDurationMs = MaxContinuous30PercentInViewDurationMs,
		maxContinuous50PercentInViewDurationMs = MaxContinuous50PercentInViewDurationMs,
		maxContinuous100PercentInViewDurationMs = MaxContinuous100PercentInViewDurationMs,
		videoProgress = VideoProgress,
		videoLengthMs = Video.lengthMs,
		videoCumulativePlaytimeMs = Video.cumulativePlaytimeMs,
		cumulativeAudioPlaybackDurationMs = Video.cumulativeAudioPlaybackMs,
		cumulative100PercentAudibleTimeMs = Video.cumulative100PercentAudibleMs,
		maxAudioLevel = Video.maxAudioLevel,
		audioOnAtEvent = Video.audioOnAtEvent,
		isFullScreen = Video.isFullscreen,
		cumulativeInGridViewDurationMs = CumulativeInGridViewDurationMs,
		cumulativeFullScreenViewDurationMs = CumulativeMs4
	}
end

function Module:_advanceVideo(LastSampleMs, LastRatio: number, LastRatio1: number, _latchedGeometry, LastSnapshot, IsFullscreen)
	-- upvalues: isValidVideoPlaybackSnapshot (copy), updateVideoBand (copy), HighestProgresses (copy), recordClosedWindow (copy), observedVideoMovementMs (copy), updateModeBand (copy), audioOn (copy), videoProgressPercent (copy)
	local VideoProgressMilestones = {}
	
	if self._video == nil or self._inGridBand50 == nil or self._fullscreenBand50 == nil then
		local Band30 = self._band30
		local EnteredAtMs = Band30.enteredAtMs
		local CurrentContinuousMs = Band30.currentContinuousMs
		
		if CurrentContinuousMs == nil then
			if EnteredAtMs ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs
				recordClosedWindow(Band30, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs ~= nil or Band30.pendingContinuity then
			recordClosedWindow(Band30, CurrentContinuousMs)
			Band30.currentContinuousMs = 0
			Band30.pendingContinuity = false
		end
		local Band50 = self._band50
		local EnteredAtMs1 = Band50.enteredAtMs
		local CurrentContinuousMs1 = Band50.currentContinuousMs
		
		if CurrentContinuousMs1 == nil then
			if EnteredAtMs1 ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs1
				recordClosedWindow(Band50, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs1 ~= nil or Band50.pendingContinuity then
			recordClosedWindow(Band50, CurrentContinuousMs1)
			Band50.currentContinuousMs = 0
			Band50.pendingContinuity = false
		end
		local Band100 = self._band100
		local EnteredAtMs2 = Band100.enteredAtMs
		local CurrentContinuousMs2 = Band100.currentContinuousMs
		
		if CurrentContinuousMs2 == nil then
			if EnteredAtMs2 ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs2
				recordClosedWindow(Band100, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs2 ~= nil or Band100.pendingContinuity then
			recordClosedWindow(Band100, CurrentContinuousMs2)
			Band100.currentContinuousMs = 0
			Band100.pendingContinuity = false
		end
		return VideoProgressMilestones, false, false
	else
		local Video = self._video
		local InGridBand50 = self._inGridBand50
		local FullscreenBand50 = self._fullscreenBand50
		local LastSampleMs1 = Video.lastSampleMs
		local LastSnapshot1 = Video.lastSnapshot
		
		if LastSnapshot ~= nil and not isValidVideoPlaybackSnapshot(LastSnapshot) then
			LastSnapshot = nil
		end
		Video.isFullscreen = IsFullscreen
		Video.audioOnAtEvent = audioOn(LastSnapshot)
		
		if LastSnapshot == nil then
			local Band30 = self._band30
			
			if Band30.pendingContinuity then
				local EnteredAtMs = Band30.enteredAtMs
				local CurrentContinuousMs = Band30.currentContinuousMs
				
				if CurrentContinuousMs == nil then
					if EnteredAtMs ~= nil then
						local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs
						recordClosedWindow(Band30, ImageBandRequiresAnEndTimestampDelta)
					end
				elseif EnteredAtMs ~= nil or Band30.pendingContinuity then
					recordClosedWindow(Band30, CurrentContinuousMs)
					Band30.currentContinuousMs = 0
					Band30.pendingContinuity = false
				end
			else
				local EnteredAtMs2 = Band30.enteredAtMs
				local CurrentContinuousMs1 = Band30.currentContinuousMs
				
				if CurrentContinuousMs1 == nil then
					if EnteredAtMs2 ~= nil then
						local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs2
						recordClosedWindow(Band30, ImageBandRequiresAnEndTimestampDelta)
					end
				elseif EnteredAtMs2 ~= nil or Band30.pendingContinuity then
					recordClosedWindow(Band30, CurrentContinuousMs1)
					Band30.currentContinuousMs = 0
					Band30.pendingContinuity = false
				end
			end
			local Band50 = self._band50
			
			if Band50.pendingContinuity then
				local EnteredAtMs = Band50.enteredAtMs
				local CurrentContinuousMs = Band50.currentContinuousMs
				
				if CurrentContinuousMs == nil then
					if EnteredAtMs ~= nil then
						local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs
						recordClosedWindow(Band50, ImageBandRequiresAnEndTimestampDelta)
					end
				elseif EnteredAtMs ~= nil or Band50.pendingContinuity then
					recordClosedWindow(Band50, CurrentContinuousMs)
					Band50.currentContinuousMs = 0
					Band50.pendingContinuity = false
				end
			else
				local EnteredAtMs3 = Band50.enteredAtMs
				local CurrentContinuousMs2 = Band50.currentContinuousMs
				
				if CurrentContinuousMs2 == nil then
					if EnteredAtMs3 ~= nil then
						local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs3
						recordClosedWindow(Band50, ImageBandRequiresAnEndTimestampDelta)
					end
				elseif EnteredAtMs3 ~= nil or Band50.pendingContinuity then
					recordClosedWindow(Band50, CurrentContinuousMs2)
					Band50.currentContinuousMs = 0
					Band50.pendingContinuity = false
				end
			end
			local Band100 = self._band100
			
			if Band100.pendingContinuity then
				local EnteredAtMs = Band100.enteredAtMs
				local CurrentContinuousMs = Band100.currentContinuousMs
				
				if CurrentContinuousMs == nil then
					if EnteredAtMs ~= nil then
						local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs
						recordClosedWindow(Band100, ImageBandRequiresAnEndTimestampDelta)
					end
				elseif EnteredAtMs ~= nil or Band100.pendingContinuity then
					recordClosedWindow(Band100, CurrentContinuousMs)
					Band100.currentContinuousMs = 0
					Band100.pendingContinuity = false
				end
			else
				local EnteredAtMs4 = Band100.enteredAtMs
				local CurrentContinuousMs3 = Band100.currentContinuousMs
				
				if CurrentContinuousMs3 == nil then
					if EnteredAtMs4 ~= nil then
						local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs4
						recordClosedWindow(Band100, ImageBandRequiresAnEndTimestampDelta)
					end
				elseif EnteredAtMs4 ~= nil or Band100.pendingContinuity then
					recordClosedWindow(Band100, CurrentContinuousMs3)
					Band100.currentContinuousMs = 0
					Band100.pendingContinuity = false
				end
			end
			if InGridBand50.pendingContinuity then
				local EnteredAtMs = InGridBand50.enteredAtMs
				local CurrentContinuousMs = InGridBand50.currentContinuousMs
				
				if CurrentContinuousMs == nil then
					if EnteredAtMs ~= nil then
						local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs
						recordClosedWindow(InGridBand50, ImageBandRequiresAnEndTimestampDelta)
					end
				elseif EnteredAtMs ~= nil or InGridBand50.pendingContinuity then
					recordClosedWindow(InGridBand50, CurrentContinuousMs)
					InGridBand50.currentContinuousMs = 0
					InGridBand50.pendingContinuity = false
				end
			else
				local EnteredAtMs5 = InGridBand50.enteredAtMs
				local CurrentContinuousMs4 = InGridBand50.currentContinuousMs
				
				if CurrentContinuousMs4 == nil then
					if EnteredAtMs5 ~= nil then
						local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs5
						recordClosedWindow(InGridBand50, ImageBandRequiresAnEndTimestampDelta)
					end
				elseif EnteredAtMs5 ~= nil or InGridBand50.pendingContinuity then
					recordClosedWindow(InGridBand50, CurrentContinuousMs4)
					InGridBand50.currentContinuousMs = 0
					InGridBand50.pendingContinuity = false
				end
			end
			if FullscreenBand50.pendingContinuity then
				local EnteredAtMs = FullscreenBand50.enteredAtMs
				local CurrentContinuousMs = FullscreenBand50.currentContinuousMs
				
				if CurrentContinuousMs == nil then
					if EnteredAtMs ~= nil then
						local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs
						recordClosedWindow(FullscreenBand50, ImageBandRequiresAnEndTimestampDelta)
					end
				elseif EnteredAtMs ~= nil or FullscreenBand50.pendingContinuity then
					recordClosedWindow(FullscreenBand50, CurrentContinuousMs)
					FullscreenBand50.currentContinuousMs = 0
					FullscreenBand50.pendingContinuity = false
				end
			else
				local EnteredAtMs6 = FullscreenBand50.enteredAtMs
				local CurrentContinuousMs5 = FullscreenBand50.currentContinuousMs
				
				if CurrentContinuousMs5 == nil then
					if EnteredAtMs6 ~= nil then
						local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs6
						recordClosedWindow(FullscreenBand50, ImageBandRequiresAnEndTimestampDelta)
					end
				elseif EnteredAtMs6 ~= nil or FullscreenBand50.pendingContinuity then
					recordClosedWindow(FullscreenBand50, CurrentContinuousMs5)
					FullscreenBand50.currentContinuousMs = 0
					FullscreenBand50.pendingContinuity = false
				end
			end
			Video.lastSampleMs = LastSampleMs
			Video.lastSnapshot = nil
			
			return VideoProgressMilestones, false, false
		else
			if LastSnapshot.videoLengthMs ~= nil then
				Video.lengthMs = LastSnapshot.videoLengthMs
			end
			local PlaybackPositionMs = LastSnapshot.playbackPositionMs
			local LoopCount = LastSnapshot.loopCount
			local EndedCount = LastSnapshot.endedCount or 0
			local EndedCount1 = if LastSnapshot1 then LastSnapshot1.endedCount or 0 else nil
			local PlaybackPositionMs1 = if LastSnapshot1 then LastSnapshot1.playbackPositionMs else nil
			local LoopCount1 = if LastSnapshot1 then LastSnapshot1.loopCount else nil
			local LengthMs: number = Video.lengthMs
			local ObservedVideoMovementMsResult: number = observedVideoMovementMs(PlaybackPositionMs1, PlaybackPositionMs, LoopCount1, LoopCount, LengthMs)
			local IsLoopCountBelow: boolean = LastSnapshot1 ~= nil and LastSnapshot1.loopCount < LoopCount
			local IsEndedCountBelow: boolean = EndedCount1 ~= nil and EndedCount < EndedCount1
			local IsEndedCountBelow1: boolean = EndedCount1 ~= nil and (not IsEndedCountBelow and EndedCount1 < EndedCount)
			local IsLoopCountBelow1: boolean = IsLoopCountBelow or IsEndedCountBelow1
			local IsPlaying = LastSnapshot.isPlaying
			local IsPlaying1 = LastSnapshot1 ~= nil and LastSnapshot1.isPlaying and (ObservedVideoMovementMsResult > 0 and (not IsEndedCountBelow and (IsPlaying or IsEndedCountBelow1)))
			local NoIsEndedCountBelow1: boolean = IsPlaying1 and (IsPlaying and not IsEndedCountBelow1)
			local LastSampleMsDelta = if LastSampleMs1 == nil then 0 else LastSampleMs - LastSampleMs1
			local Smallest: number = if IsPlaying1 then math.min(LastSampleMsDelta, ObservedVideoMovementMsResult) else 0
			local HasLatchedGeometry: boolean = IsEndedCountBelow1 and (IsPlaying1 and _latchedGeometry ~= nil)
			local IsPlaying2 = IsPlaying or HasLatchedGeometry
			
			for _, Value in { self._band30, self._band50, self._band100 } do
				updateVideoBand(Value, IsPlaying1, IsPlaying2, LastRatio, LastRatio1, Smallest, LastSampleMs)
			end
			updateModeBand(InGridBand50, not IsFullscreen, IsPlaying1, IsPlaying2, LastRatio, LastRatio1, Smallest, LastSampleMs)
			updateModeBand(FullscreenBand50, IsFullscreen, IsPlaying1, IsPlaying2, LastRatio, LastRatio1, Smallest, LastSampleMs)
			
			if IsPlaying1 then
				Video.cumulativePlaytimeMs += Smallest
				
				if LastSnapshot1 ~= nil and audioOn(LastSnapshot1) and (audioOn(LastSnapshot) or IsEndedCountBelow1) then
					Video.cumulativeAudioPlaybackMs += Smallest
					Video.maxAudioLevel = math.max(Video.maxAudioLevel, LastSnapshot1.audioLevel, LastSnapshot.audioLevel)
					
					if LastRatio >= 1 and LastRatio1 >= 1 then
						Video.cumulative100PercentAudibleMs += Smallest
					end
				end
			end
			if (IsPlaying1 or IsLoopCountBelow1) and _latchedGeometry ~= nil then
				local LengthMs1: number = Video.lengthMs
				local VideoProgressPercentResult: number = videoProgressPercent(IsLoopCountBelow1, LengthMs1, PlaybackPositionMs)
				
				for _, HighestProgress in HighestProgresses do
					if (Video.highestProgress == nil or Video.highestProgress < HighestProgress) and HighestProgress <= VideoProgressPercentResult then
						local VideoProgressMilestone = self:_buildVideoProgressMilestone(HighestProgress, _latchedGeometry)
						
						if VideoProgressMilestone ~= nil then
							Video.highestProgress = HighestProgress
							table.insert(VideoProgressMilestones, VideoProgressMilestone)
						end
					end
				end
			end
			Video.lastSampleMs = LastSampleMs
			Video.lastSnapshot = LastSnapshot
			
			return VideoProgressMilestones, NoIsEndedCountBelow1, HasLatchedGeometry
		end
	end
end

function Module:transitionVideoSource(p1: number, p2)
	-- upvalues: recordClosedWindow (copy), preserveVideoBandAcrossSourceChange (copy)
	local Video = self._video
	local InGridBand50 = self._inGridBand50
	local FullscreenBand50 = self._fullscreenBand50
	
	if self._finalized or self._pausedAtMs ~= nil or Video == nil or InGridBand50 == nil or FullscreenBand50 == nil then return end
	local Largest = math.max(p1, Video.lastSampleMs or self.startTimestampMs)
	
	if p2 then
		for _, Value in { self._band30, self._band50, self._band100 } do
			if Value.enteredAtMs ~= nil then
				Value.enteredAtMs = nil
				Value.pendingContinuity = true
			end
		end
		if Video.isFullscreen then
			local EnteredAtMs = InGridBand50.enteredAtMs
			local CurrentContinuousMs = InGridBand50.currentContinuousMs
			
			if CurrentContinuousMs == nil then
				if EnteredAtMs ~= nil then
					local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs
					recordClosedWindow(InGridBand50, ImageBandRequiresAnEndTimestampDelta)
				end
			elseif EnteredAtMs ~= nil or InGridBand50.pendingContinuity then
				recordClosedWindow(InGridBand50, CurrentContinuousMs)
				InGridBand50.currentContinuousMs = 0
				InGridBand50.pendingContinuity = false
			end
			preserveVideoBandAcrossSourceChange(FullscreenBand50)
		else
			preserveVideoBandAcrossSourceChange(InGridBand50)
			local EnteredAtMs = FullscreenBand50.enteredAtMs
			local CurrentContinuousMs = FullscreenBand50.currentContinuousMs
			
			if CurrentContinuousMs == nil then
				if EnteredAtMs ~= nil then
					local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs
					recordClosedWindow(FullscreenBand50, ImageBandRequiresAnEndTimestampDelta)
				end
			elseif EnteredAtMs ~= nil or FullscreenBand50.pendingContinuity then
				recordClosedWindow(FullscreenBand50, CurrentContinuousMs)
				FullscreenBand50.currentContinuousMs = 0
				FullscreenBand50.pendingContinuity = false
			end
		end
	else
		for _, Value in { self._band30, self._band50, self._band100 } do
			local EnteredAtMs1 = Value.enteredAtMs
			local CurrentContinuousMs1 = Value.currentContinuousMs
			
			if CurrentContinuousMs1 == nil then
				if EnteredAtMs1 ~= nil then
					local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs1
					recordClosedWindow(Value, ImageBandRequiresAnEndTimestampDelta)
				end
			elseif EnteredAtMs1 ~= nil or Value.pendingContinuity then
				recordClosedWindow(Value, CurrentContinuousMs1)
				Value.currentContinuousMs = 0
				Value.pendingContinuity = false
			end
		end
		local EnteredAtMs2 = InGridBand50.enteredAtMs
		local CurrentContinuousMs = InGridBand50.currentContinuousMs
		
		if CurrentContinuousMs == nil then
			if EnteredAtMs2 ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs2
				recordClosedWindow(InGridBand50, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs2 ~= nil or InGridBand50.pendingContinuity then
			recordClosedWindow(InGridBand50, CurrentContinuousMs)
			InGridBand50.currentContinuousMs = 0
			InGridBand50.pendingContinuity = false
		end
		local EnteredAtMs = FullscreenBand50.enteredAtMs
		local CurrentContinuousMs2 = FullscreenBand50.currentContinuousMs
		
		if CurrentContinuousMs2 == nil then
			if EnteredAtMs ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs
				recordClosedWindow(FullscreenBand50, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs ~= nil or FullscreenBand50.pendingContinuity then
			recordClosedWindow(FullscreenBand50, CurrentContinuousMs2)
			FullscreenBand50.currentContinuousMs = 0
			FullscreenBand50.pendingContinuity = false
		end
	end
	if not p2 then
		Video.lastSampleMs = nil
		Video.lastSnapshot = nil
	end
	Video.audioOnAtEvent = false
	self._lastSampleMs = Largest
	self._lastRatio = 0
	self._lastRealEstate = 0
end

function Module:pause(_pausedAtMs: number)
	-- upvalues: recordClosedWindow (copy)
	local HasVideo = self._video ~= nil
	
	if HasVideo then
		if self._finalized or self._pausedAtMs ~= nil then return end
		_pausedAtMs = math.max(_pausedAtMs, self._lastSampleMs or self.startTimestampMs)
	else
		assert(not self._finalized, "pause called after finalize")
		assert(self._pausedAtMs == nil, "pause called while already paused")
		assert((self._lastSampleMs or self.startTimestampMs) <= _pausedAtMs, "pause timestamp precedes the last sample")
	end
	self:_accumulate(_pausedAtMs, 0, nil)
	
	if HasVideo then
		local Video = self._video
		local Band30 = self._band30
		local EnteredAtMs = Band30.enteredAtMs
		local CurrentContinuousMs = Band30.currentContinuousMs
		
		if CurrentContinuousMs == nil then
			if EnteredAtMs ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs
				recordClosedWindow(Band30, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs ~= nil or Band30.pendingContinuity then
			recordClosedWindow(Band30, CurrentContinuousMs)
			Band30.currentContinuousMs = 0
			Band30.pendingContinuity = false
		end
		local Band50 = self._band50
		local EnteredAtMs2 = Band50.enteredAtMs
		local CurrentContinuousMs1 = Band50.currentContinuousMs
		
		if CurrentContinuousMs1 == nil then
			if EnteredAtMs2 ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs2
				recordClosedWindow(Band50, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs2 ~= nil or Band50.pendingContinuity then
			recordClosedWindow(Band50, CurrentContinuousMs1)
			Band50.currentContinuousMs = 0
			Band50.pendingContinuity = false
		end
		local Band100 = self._band100
		local EnteredAtMs1 = Band100.enteredAtMs
		local CurrentContinuousMs2 = Band100.currentContinuousMs
		
		if CurrentContinuousMs2 == nil then
			if EnteredAtMs1 ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs1
				recordClosedWindow(Band100, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs1 ~= nil or Band100.pendingContinuity then
			recordClosedWindow(Band100, CurrentContinuousMs2)
			Band100.currentContinuousMs = 0
			Band100.pendingContinuity = false
		end
		local InGridBand50 = self._inGridBand50
		local FullscreenBand50 = self._fullscreenBand50
		
		if InGridBand50 ~= nil then
			local EnteredAtMs3 = InGridBand50.enteredAtMs
			local CurrentContinuousMs3 = InGridBand50.currentContinuousMs
			
			if CurrentContinuousMs3 == nil then
				if EnteredAtMs3 ~= nil then
					local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs3
					recordClosedWindow(InGridBand50, ImageBandRequiresAnEndTimestampDelta)
				end
			elseif EnteredAtMs3 ~= nil or InGridBand50.pendingContinuity then
				recordClosedWindow(InGridBand50, CurrentContinuousMs3)
				InGridBand50.currentContinuousMs = 0
				InGridBand50.pendingContinuity = false
			end
		end
		if FullscreenBand50 ~= nil then
			local EnteredAtMs4 = FullscreenBand50.enteredAtMs
			local CurrentContinuousMs4 = FullscreenBand50.currentContinuousMs
			
			if CurrentContinuousMs4 == nil then
				if EnteredAtMs4 ~= nil then
					local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs4
					recordClosedWindow(FullscreenBand50, ImageBandRequiresAnEndTimestampDelta)
				end
			elseif EnteredAtMs4 ~= nil or FullscreenBand50.pendingContinuity then
				recordClosedWindow(FullscreenBand50, CurrentContinuousMs4)
				FullscreenBand50.currentContinuousMs = 0
				FullscreenBand50.pendingContinuity = false
			end
		end
		Video.lastSampleMs = nil
		Video.lastSnapshot = nil
		Video.audioOnAtEvent = false
	else
		local Band30_1 = self._band30
		local EnteredAtMs1 = Band30_1.enteredAtMs
		local CurrentContinuousMs1 = Band30_1.currentContinuousMs
		
		if CurrentContinuousMs1 == nil then
			if EnteredAtMs1 ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(_pausedAtMs, "image band requires an end timestamp") - EnteredAtMs1
				recordClosedWindow(Band30_1, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs1 ~= nil or Band30_1.pendingContinuity then
			recordClosedWindow(Band30_1, CurrentContinuousMs1)
			Band30_1.currentContinuousMs = 0
			Band30_1.pendingContinuity = false
		end
		local Band50 = self._band50
		local EnteredAtMs = Band50.enteredAtMs
		local CurrentContinuousMs = Band50.currentContinuousMs
		
		if CurrentContinuousMs == nil then
			if EnteredAtMs ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(_pausedAtMs, "image band requires an end timestamp") - EnteredAtMs
				recordClosedWindow(Band50, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs ~= nil or Band50.pendingContinuity then
			recordClosedWindow(Band50, CurrentContinuousMs)
			Band50.currentContinuousMs = 0
			Band50.pendingContinuity = false
		end
		local Band100 = self._band100
		local EnteredAtMs3 = Band100.enteredAtMs
		local CurrentContinuousMs5 = Band100.currentContinuousMs
		
		if CurrentContinuousMs5 == nil then
			if EnteredAtMs3 ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(_pausedAtMs, "image band requires an end timestamp") - EnteredAtMs3
				recordClosedWindow(Band100, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs3 ~= nil or Band100.pendingContinuity then
			recordClosedWindow(Band100, CurrentContinuousMs5)
			Band100.currentContinuousMs = 0
			Band100.pendingContinuity = false
		end
	end
	self._pausedAtMs = _pausedAtMs
end

function Module:resume(_lastSampleMs: number)
	local PausedAtMs: number = self._pausedAtMs
	
	if self._video ~= nil then
		if self._finalized or PausedAtMs == nil then return end
		_lastSampleMs = math.max(_lastSampleMs, PausedAtMs)
	else
		assert(not self._finalized, "resume called after finalize")
		assert(PausedAtMs ~= nil, "resume called while not paused")
		assert(PausedAtMs <= _lastSampleMs, "resume timestamp precedes pause")
	end
	self._pausedDurationMs += _lastSampleMs - PausedAtMs
	self._pausedAtMs = nil
	self._lastSampleMs = _lastSampleMs
	self._lastRatio = 0
	self._lastRealEstate = 0
end

function Module:_advance_deprecated(EnteredAtMs, LastRatio, _latchedGeometry)
	-- upvalues: IabConfig (copy), recordClosedWindow (copy)
	assert(not self._finalized, "advance called after finalize")
	assert(self._pausedAtMs == nil, "advance called while paused")
	local T = {}
	
	if _latchedGeometry ~= nil then
		self:_classifyDisplayOnce(_latchedGeometry.adSize)
		self._latchedGeometry = _latchedGeometry
	end
	self:_accumulate(EnteredAtMs, LastRatio, _latchedGeometry)
	local Band30 = self._band30
	
	if Band30.threshold <= LastRatio then
		if Band30.enteredAtMs == nil then
			Band30.enteredAtMs = EnteredAtMs
		end
	else
		local EnteredAtMs1 = Band30.enteredAtMs
		local CurrentContinuousMs = Band30.currentContinuousMs
		
		if CurrentContinuousMs == nil then
			if EnteredAtMs1 ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(EnteredAtMs, "image band requires an end timestamp") - EnteredAtMs1
				recordClosedWindow(Band30, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs1 ~= nil or Band30.pendingContinuity then
			recordClosedWindow(Band30, CurrentContinuousMs)
			Band30.currentContinuousMs = 0
			Band30.pendingContinuity = false
		end
	end
	local Band50 = self._band50
	
	if Band50.threshold <= LastRatio then
		if Band50.enteredAtMs == nil then
			Band50.enteredAtMs = EnteredAtMs
		end
	else
		local EnteredAtMs2 = Band50.enteredAtMs
		local CurrentContinuousMs = Band50.currentContinuousMs
		
		if CurrentContinuousMs == nil then
			if EnteredAtMs2 ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(EnteredAtMs, "image band requires an end timestamp") - EnteredAtMs2
				recordClosedWindow(Band50, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs2 ~= nil or Band50.pendingContinuity then
			recordClosedWindow(Band50, CurrentContinuousMs)
			Band50.currentContinuousMs = 0
			Band50.pendingContinuity = false
		end
	end
	local Band100 = self._band100
	
	if Band100.threshold <= LastRatio then
		if Band100.enteredAtMs == nil then
			Band100.enteredAtMs = EnteredAtMs
		end
	else
		local EnteredAtMs3 = Band100.enteredAtMs
		local CurrentContinuousMs = Band100.currentContinuousMs
		
		if CurrentContinuousMs == nil then
			if EnteredAtMs3 ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(EnteredAtMs, "image band requires an end timestamp") - EnteredAtMs3
				recordClosedWindow(Band100, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs3 ~= nil or Band100.pendingContinuity then
			recordClosedWindow(Band100, CurrentContinuousMs)
			Band100.currentContinuousMs = 0
			Band100.pendingContinuity = false
		end
	end
	if _latchedGeometry == nil then
		return T
	end
	local DisplayLabel = self._displayLabel
	
	if DisplayLabel ~= nil then
		self:_tryFire(if DisplayLabel == IabConfig.IabDisplayLarge then self._band30 else self._band50, DisplayLabel, EnteredAtMs, _latchedGeometry, T)
	end
	self:_tryFire(self._band100, IabConfig.FullView, EnteredAtMs, _latchedGeometry, T)
	
	return T
end

function Module:advance(LastSampleMs, LastRatio, _latchedGeometry, LastSnapshot, Enabled)
	-- upvalues: IabConfig (copy), recordClosedWindow (copy)
	if self._video == nil then
		return self:_advance_deprecated(LastSampleMs, LastRatio, _latchedGeometry)
	end
	local T = {}
	
	if self._finalized or self._pausedAtMs ~= nil or LastSampleMs < (self._lastSampleMs or self.startTimestampMs) then
		return T, {}
	end
	if _latchedGeometry ~= nil then
		self._latchedGeometry = _latchedGeometry
	end
	local LastRatio1 = self._lastRatio
	self:_accumulate(LastSampleMs, LastRatio, _latchedGeometry)
	local AdvanceVideoResult, AdvanceVideoResult2, AdvanceVideoResult3 = self:_advanceVideo(LastSampleMs, LastRatio1, LastRatio, _latchedGeometry, LastSnapshot, Enabled == true)
	
	if _latchedGeometry == nil then
		return T, AdvanceVideoResult
	end
	if AdvanceVideoResult2 or AdvanceVideoResult3 then
		self:_tryFire(self._band50, IabConfig.IabVideoStandard, LastSampleMs, _latchedGeometry, T, 2000)
		self:_tryFire(self._band100, IabConfig.FullViewVideo, LastSampleMs, _latchedGeometry, T, 1000)
	end
	if AdvanceVideoResult3 then
		local Band30 = self._band30
		local EnteredAtMs = Band30.enteredAtMs
		local CurrentContinuousMs = Band30.currentContinuousMs
		
		if CurrentContinuousMs == nil then
			if EnteredAtMs ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs
				recordClosedWindow(Band30, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs ~= nil or Band30.pendingContinuity then
			recordClosedWindow(Band30, CurrentContinuousMs)
			Band30.currentContinuousMs = 0
			Band30.pendingContinuity = false
		end
		local Band50 = self._band50
		local EnteredAtMs1 = Band50.enteredAtMs
		local CurrentContinuousMs1 = Band50.currentContinuousMs
		
		if CurrentContinuousMs1 == nil then
			if EnteredAtMs1 ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs1
				recordClosedWindow(Band50, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs1 ~= nil or Band50.pendingContinuity then
			recordClosedWindow(Band50, CurrentContinuousMs1)
			Band50.currentContinuousMs = 0
			Band50.pendingContinuity = false
		end
		local Band100 = self._band100
		local EnteredAtMs2 = Band100.enteredAtMs
		local CurrentContinuousMs2 = Band100.currentContinuousMs
		
		if CurrentContinuousMs2 == nil then
			if EnteredAtMs2 ~= nil then
				local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs2
				recordClosedWindow(Band100, ImageBandRequiresAnEndTimestampDelta)
			end
		elseif EnteredAtMs2 ~= nil or Band100.pendingContinuity then
			recordClosedWindow(Band100, CurrentContinuousMs2)
			Band100.currentContinuousMs = 0
			Band100.pendingContinuity = false
		end
		local InGridBand50 = self._inGridBand50
		local FullscreenBand50 = self._fullscreenBand50
		
		if InGridBand50 ~= nil then
			local EnteredAtMs3 = InGridBand50.enteredAtMs
			local CurrentContinuousMs3 = InGridBand50.currentContinuousMs
			
			if CurrentContinuousMs3 == nil then
				if EnteredAtMs3 ~= nil then
					local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs3
					recordClosedWindow(InGridBand50, ImageBandRequiresAnEndTimestampDelta)
				end
			elseif EnteredAtMs3 ~= nil or InGridBand50.pendingContinuity then
				recordClosedWindow(InGridBand50, CurrentContinuousMs3)
				InGridBand50.currentContinuousMs = 0
				InGridBand50.pendingContinuity = false
			end
		end
		if FullscreenBand50 ~= nil then
			local EnteredAtMs4 = FullscreenBand50.enteredAtMs
			local CurrentContinuousMs4 = FullscreenBand50.currentContinuousMs
			
			if CurrentContinuousMs4 == nil then
				if EnteredAtMs4 ~= nil then
					local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs4
					recordClosedWindow(FullscreenBand50, ImageBandRequiresAnEndTimestampDelta)
				end
			elseif EnteredAtMs4 ~= nil or FullscreenBand50.pendingContinuity then
				recordClosedWindow(FullscreenBand50, CurrentContinuousMs4)
				FullscreenBand50.currentContinuousMs = 0
				FullscreenBand50.pendingContinuity = false
			end
		end
	end
	return T, AdvanceVideoResult
end

function Module:_finalize_deprecated(ViewabilitySessionEndTimestampMs)
	-- upvalues: recordClosedWindow (copy)
	assert(not self._finalized, "finalize called more than once on the same session")
	self._finalized = true
	self:_accumulate(ViewabilitySessionEndTimestampMs, self._lastRatio, self._latchedGeometry)
	local Band30 = self._band30
	local EnteredAtMs = Band30.enteredAtMs
	local CurrentContinuousMs = Band30.currentContinuousMs
	
	if CurrentContinuousMs == nil then
		if EnteredAtMs ~= nil then
			local ImageBandRequiresAnEndTimestampDelta = assert(ViewabilitySessionEndTimestampMs, "image band requires an end timestamp") - EnteredAtMs
			recordClosedWindow(Band30, ImageBandRequiresAnEndTimestampDelta)
		end
	elseif EnteredAtMs ~= nil or Band30.pendingContinuity then
		recordClosedWindow(Band30, CurrentContinuousMs)
		Band30.currentContinuousMs = 0
		Band30.pendingContinuity = false
	end
	local Band50 = self._band50
	local EnteredAtMs1 = Band50.enteredAtMs
	local CurrentContinuousMs1 = Band50.currentContinuousMs
	
	if CurrentContinuousMs1 == nil then
		if EnteredAtMs1 ~= nil then
			local ImageBandRequiresAnEndTimestampDelta = assert(ViewabilitySessionEndTimestampMs, "image band requires an end timestamp") - EnteredAtMs1
			recordClosedWindow(Band50, ImageBandRequiresAnEndTimestampDelta)
		end
	elseif EnteredAtMs1 ~= nil or Band50.pendingContinuity then
		recordClosedWindow(Band50, CurrentContinuousMs1)
		Band50.currentContinuousMs = 0
		Band50.pendingContinuity = false
	end
	local Band100 = self._band100
	local EnteredAtMs2 = Band100.enteredAtMs
	local CurrentContinuousMs2 = Band100.currentContinuousMs
	
	if CurrentContinuousMs2 == nil then
		if EnteredAtMs2 ~= nil then
			local ImageBandRequiresAnEndTimestampDelta = assert(ViewabilitySessionEndTimestampMs, "image band requires an end timestamp") - EnteredAtMs2
			recordClosedWindow(Band100, ImageBandRequiresAnEndTimestampDelta)
		end
	elseif EnteredAtMs2 ~= nil or Band100.pendingContinuity then
		recordClosedWindow(Band100, CurrentContinuousMs2)
		Band100.currentContinuousMs = 0
		Band100.pendingContinuity = false
	end
	local VisibleWeightedMs: number = self._visibleWeightedMs
	local LatchedGeometry = self._latchedGeometry
	local PausedDurationMs = self._pausedDurationMs
	local PausedAtMs = self._pausedAtMs
	
	if PausedAtMs ~= nil then
		assert(PausedAtMs <= ViewabilitySessionEndTimestampMs, "session end precedes pause")
		PausedDurationMs += ViewabilitySessionEndTimestampMs - PausedAtMs
	end
	return {
		geometry = if LatchedGeometry == nil then {
			adSize = Vector2.zero,
			viewportBounds = { min = Vector2.zero, max = Vector2.zero }
		} else {
			adSize = LatchedGeometry.adSize,
			viewportBounds = {
				min = LatchedGeometry.viewportBounds.min,
				max = LatchedGeometry.viewportBounds.max
			}
		},
		viewabilitySessionStartTimestampMs = self.startTimestampMs,
		viewabilitySessionEndTimestampMs = ViewabilitySessionEndTimestampMs,
		dwellDurationMs = ViewabilitySessionEndTimestampMs - self.startTimestampMs - PausedDurationMs,
		cumulative30PercentInViewDurationMs = self._band30.cumulativeMs,
		cumulative50PercentInViewDurationMs = self._band50.cumulativeMs,
		cumulative100PercentInViewDurationMs = self._band100.cumulativeMs,
		maxContinuous30PercentInViewDurationMs = self._band30.maxContinuousMs,
		maxContinuous50PercentInViewDurationMs = self._band50.maxContinuousMs,
		maxContinuous100PercentInViewDurationMs = self._band100.maxContinuousMs,
		averagePercentSeen = if VisibleWeightedMs > 0 then self._percentWeightedSum / VisibleWeightedMs else 0,
		minPercentSeen = self._minPercentSeen or 0,
		maxPercentSeen = self._maxPercentSeen or 0,
		averageOnScreenRealEstate = if VisibleWeightedMs > 0 then self._realEstateWeightedSum / VisibleWeightedMs else 0
	}
end

function Module:finalize(ViewabilitySessionEndTimestampMs: number)
	-- upvalues: copyGeometry (copy), recordClosedWindow (copy)
	if self._video == nil then
		return self:_finalize_deprecated(ViewabilitySessionEndTimestampMs)
	end
	if self._finalized then
		return self._terminalSnapshot
	end
	local Video = self._video
	local InGridBand50 = self._inGridBand50
	local FullscreenBand50 = self._fullscreenBand50
	local Largest = math.max(ViewabilitySessionEndTimestampMs, self.startTimestampMs, self._lastSampleMs or self.startTimestampMs, self._pausedAtMs or self.startTimestampMs)
	
	if Video == nil or InGridBand50 == nil or FullscreenBand50 == nil then
		local Finalize_deprecatedResult = self:_finalize_deprecated(Largest)
		self._terminalSnapshot = Finalize_deprecatedResult
		
		return Finalize_deprecatedResult
	end
	self._finalized = true
	self:_accumulate(Largest, self._lastRatio, self._latchedGeometry)
	local Band30 = self._band30
	local EnteredAtMs = Band30.enteredAtMs
	local CurrentContinuousMs = Band30.currentContinuousMs
	
	if CurrentContinuousMs == nil then
		if EnteredAtMs ~= nil then
			local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs
			recordClosedWindow(Band30, ImageBandRequiresAnEndTimestampDelta)
		end
	elseif EnteredAtMs ~= nil or Band30.pendingContinuity then
		recordClosedWindow(Band30, CurrentContinuousMs)
		Band30.currentContinuousMs = 0
		Band30.pendingContinuity = false
	end
	local Band50 = self._band50
	local EnteredAtMs1 = Band50.enteredAtMs
	local CurrentContinuousMs1 = Band50.currentContinuousMs
	
	if CurrentContinuousMs1 == nil then
		if EnteredAtMs1 ~= nil then
			local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs1
			recordClosedWindow(Band50, ImageBandRequiresAnEndTimestampDelta)
		end
	elseif EnteredAtMs1 ~= nil or Band50.pendingContinuity then
		recordClosedWindow(Band50, CurrentContinuousMs1)
		Band50.currentContinuousMs = 0
		Band50.pendingContinuity = false
	end
	local Band100 = self._band100
	local EnteredAtMs2 = Band100.enteredAtMs
	local CurrentContinuousMs2 = Band100.currentContinuousMs
	
	if CurrentContinuousMs2 == nil then
		if EnteredAtMs2 ~= nil then
			local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs2
			recordClosedWindow(Band100, ImageBandRequiresAnEndTimestampDelta)
		end
	elseif EnteredAtMs2 ~= nil or Band100.pendingContinuity then
		recordClosedWindow(Band100, CurrentContinuousMs2)
		Band100.currentContinuousMs = 0
		Band100.pendingContinuity = false
	end
	local EnteredAtMs21 = InGridBand50.enteredAtMs
	local CurrentContinuousMs3 = InGridBand50.currentContinuousMs
	
	if CurrentContinuousMs3 == nil then
		if EnteredAtMs21 ~= nil then
			local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs21
			recordClosedWindow(InGridBand50, ImageBandRequiresAnEndTimestampDelta)
		end
	elseif EnteredAtMs21 ~= nil or InGridBand50.pendingContinuity then
		recordClosedWindow(InGridBand50, CurrentContinuousMs3)
		InGridBand50.currentContinuousMs = 0
		InGridBand50.pendingContinuity = false
	end
	local EnteredAtMs3 = FullscreenBand50.enteredAtMs
	local CurrentContinuousMs4 = FullscreenBand50.currentContinuousMs
	
	if CurrentContinuousMs4 == nil then
		if EnteredAtMs3 ~= nil then
			local ImageBandRequiresAnEndTimestampDelta = assert(nil, "image band requires an end timestamp") - EnteredAtMs3
			recordClosedWindow(FullscreenBand50, ImageBandRequiresAnEndTimestampDelta)
		end
	elseif EnteredAtMs3 ~= nil or FullscreenBand50.pendingContinuity then
		recordClosedWindow(FullscreenBand50, CurrentContinuousMs4)
		FullscreenBand50.currentContinuousMs = 0
		FullscreenBand50.pendingContinuity = false
	end
	local VisibleWeightedMs: number = self._visibleWeightedMs
	local LatchedGeometry = self._latchedGeometry
	local PausedDurationMs = self._pausedDurationMs
	local PausedAtMs: number = self._pausedAtMs
	
	if PausedAtMs ~= nil then
		PausedDurationMs += Largest - PausedAtMs
	end
	local Data = {
		geometry = if LatchedGeometry == nil then {
			adSize = Vector2.zero,
			viewportBounds = { min = Vector2.zero, max = Vector2.zero }
		} else copyGeometry(LatchedGeometry),
		viewabilitySessionStartTimestampMs = self.startTimestampMs,
		viewabilitySessionEndTimestampMs = Largest,
		dwellDurationMs = Largest - self.startTimestampMs - PausedDurationMs,
		cumulative30PercentInViewDurationMs = self._band30.cumulativeMs,
		cumulative50PercentInViewDurationMs = self._band50.cumulativeMs,
		cumulative100PercentInViewDurationMs = self._band100.cumulativeMs,
		maxContinuous30PercentInViewDurationMs = self._band30.maxContinuousMs,
		maxContinuous50PercentInViewDurationMs = self._band50.maxContinuousMs,
		maxContinuous100PercentInViewDurationMs = self._band100.maxContinuousMs,
		averagePercentSeen = if VisibleWeightedMs > 0 then self._percentWeightedSum / VisibleWeightedMs else 0,
		minPercentSeen = self._minPercentSeen or 0,
		maxPercentSeen = self._maxPercentSeen or 0,
		averageOnScreenRealEstate = if VisibleWeightedMs > 0 then self._realEstateWeightedSum / VisibleWeightedMs else 0,
		isFullScreen = Video.isFullscreen,
		videoProgress = Video.highestProgress,
		videoLengthMs = Video.lengthMs,
		videoCumulativePlaytimeMs = Video.cumulativePlaytimeMs,
		cumulativeAudioPlaybackDurationMs = Video.cumulativeAudioPlaybackMs,
		cumulative100PercentAudibleTimeMs = Video.cumulative100PercentAudibleMs,
		maxAudioLevel = Video.maxAudioLevel,
		audioOnAtEvent = if Video.highestProgress == nil then nil else Video.audioOnAtEvent,
		cumulativeInGridViewDurationMs = InGridBand50.cumulativeMs,
		cumulativeFullScreenViewDurationMs = FullscreenBand50.cumulativeMs
	}
	self._terminalSnapshot = Data
	
	return Data
end

Module.MilestoneLabels = IabConfig
Module.MilestoneDurationMs = 1000

return Module