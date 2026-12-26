-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.0ms ]]

local CollectionService = game:GetService("CollectionService")
local ConstantsModule = require(script.Parent.Constants)
local CalculateIntersectionRatioModule = require(script.Parent.calculateIntersectionRatio)
local SponsoredAdViewabilityRegistryModule = require(script.Parent.sponsoredAdViewabilityRegistry)
local SponsoredAdViewabilityStateModule = require(script.Parent.sponsoredAdViewabilityState)
local _ = require(script.Parent.sponsoredAdViewabilityTypes)
local TerminalReason = {
	SurfaceTeardown = "SurfaceTeardown",
	FeedRefresh = "FeedRefresh"
}

local function invokeCallback(Str, OnMilestone, ...)
	local v1 = nil
	
	if not xpcall(OnMilestone, function(Err)
		-- upvalues: v1 (ref)
		v1 = Err
	end, ...) then
		warn(`SponsoredAdViewability {Str} failed`, v1)
	end
end

local Frozen = table.freeze({})
local Module = {}
Module.__index = Module

function Module.new(_callbacks)
	-- upvalues: Module (copy)
	return (setmetatable({
		_surfaceScope = nil,
		_viewportBounds = nil,
		_running = false,
		_paused = false,
		_scanThread = nil,
		_callbacks = _callbacks,
		_sessions = {}
	}, Module))
end

local function isVideoMetadata(Metadata): boolean --[[ Line: 114 | Recovered 3 calls inlined by the compiler ]]
	return Metadata.mediaType == "video"
end

local function readVideoPlaybackState(Metadata) --[[ Line: 118 | Recovered 1 call inlined by the compiler ]]
	if Metadata.mediaType ~= "video" then
		return nil
	end
	local VideoPlaybackStateRef = Metadata.videoPlaybackStateRef
	local Current = if VideoPlaybackStateRef then VideoPlaybackStateRef.current else nil
	
	if Current == nil then
		return nil
	else
		local Success, Result = pcall(Current)
		
		return if Success then Result else nil
	end
end

local function getLayerCollectorAndVisibility(Frame)
	local Parent = Frame
	local Flag = true
	while Parent do
		if Parent:IsA("GuiObject") and not Parent.Visible then
			Flag = false
		end
		if Parent:IsA("LayerCollector") then
			return Parent, Flag and Parent.Enabled
		end
		Parent = Parent.Parent
	end
	return nil, false
end

local function getRegisteredTile(Gui, SurfaceScope)
	-- upvalues: ConstantsModule (copy), SponsoredAdViewabilityRegistryModule (copy)
	if not Gui:IsA("GuiObject") then
		return nil, nil, nil
	end
	local Attribute = Gui:GetAttribute(ConstantsModule.ViewabilityTargetIdAttribute)
	
	if typeof(Attribute) ~= "string" then
		return nil, nil, nil
	end
	local GetResult = SponsoredAdViewabilityRegistryModule.get(Attribute)
	
	if GetResult == nil then
		return nil, nil, nil
	elseif GetResult.isFullscreen == true or Gui:IsDescendantOf(SurfaceScope) then
		return Gui, Attribute, GetResult
	else
		return nil, nil, nil
	end
end

local function measureRegisteredTile(Frame: Frame, ViewabilityTargetId, Metadata, ViewportBounds)
	-- upvalues: getLayerCollectorAndVisibility (copy), CalculateIntersectionRatioModule (copy), readVideoPlaybackState (copy)
	local IsIsFullscreen = Metadata.isFullscreen == true
	local AbsolutePosition = nil
	local AbsoluteSize = nil
	local Data = ViewportBounds
	
	if not pcall(function()
		-- upvalues: IsIsFullscreen (copy), getLayerCollectorAndVisibility (upval), Frame (copy), Data (ref), AbsolutePosition (ref), AbsoluteSize (ref)
		if IsIsFullscreen then
			local LayerCollectorAndVisibility, LayerCollectorAndVisibility2 = getLayerCollectorAndVisibility(Frame)
			
			if LayerCollectorAndVisibility == nil or not LayerCollectorAndVisibility2 then return end
			Data = {
				min = LayerCollectorAndVisibility.AbsolutePosition,
				max = LayerCollectorAndVisibility.AbsolutePosition + LayerCollectorAndVisibility.AbsoluteSize
			}
		end
		AbsolutePosition = Frame.AbsolutePosition
		AbsoluteSize = Frame.AbsoluteSize
	end) or AbsolutePosition == nil or AbsoluteSize == nil then
		return nil
	end
	local Data1 = {
		metadata = Metadata,
		geometry = { adSize = AbsoluteSize, viewportBounds = Data },
		ratio = CalculateIntersectionRatioModule(AbsolutePosition, AbsoluteSize, Data),
		viewabilityTargetId = ViewabilityTargetId
	}
	local VideoPlaybackState = readVideoPlaybackState(Metadata)
	Data1.videoStateSnapshot = VideoPlaybackState
	Data1.isFullscreen = IsIsFullscreen
	
	return Data1
end

local function shouldReplaceCandidate(p1, p2)
	if p1.isFullscreen ~= p2.isFullscreen then
		return if (p1.videoStateSnapshot ~= nil) == (p2.videoStateSnapshot ~= nil) then p2.isFullscreen else p2.videoStateSnapshot ~= nil
	elseif p1.ratio ~= p2.ratio then
		return p1.ratio < p2.ratio
	elseif (p1.videoStateSnapshot ~= nil) == (p2.videoStateSnapshot ~= nil) then
		local Number: number? = tonumber(p2.viewabilityTargetId)
		local Number1: number? = tonumber(p1.viewabilityTargetId)
		
		return if Number == nil or Number1 == nil then Number ~= nil else Number1 < Number
	else
		return p2.videoStateSnapshot ~= nil
	end
end

local function selectBetterMeasurement(p1, p2)
	-- upvalues: shouldReplaceCandidate (copy)
	local EncryptedAdTrackingData = p2.metadata.encryptedAdTrackingData
	local v1 = p1[EncryptedAdTrackingData]
	
	if v1 ~= nil and v1.metadata.mediaType ~= p2.metadata.mediaType then return end
	if v1 == nil or shouldReplaceCandidate(v1, p2) then
		p1[EncryptedAdTrackingData] = p2
	end
end

local function canStartOrContinueSession(p1, Session): boolean --[[ Line: 242 | Recovered 2 calls inlined by the compiler ]]
	return not p1.isFullscreen or Session ~= nil and Session.video ~= nil
end

local function canMeasureViewport(ViewportBounds): boolean --[[ Line: 246 | Recovered 2 calls inlined by the compiler ]]
	return ViewportBounds.min.X < ViewportBounds.max.X and ViewportBounds.min.Y < ViewportBounds.max.Y
end

local function hasVideoSession(List): boolean
	for _, Value in List do
		if Value.video ~= nil then
			return true
		end
	end
	return false
end

function Module:_advanceSession(Session, Callbacks, Ratio, Geometry, VideoStateSnapshot, IsFullscreen, Metadata)
	-- upvalues: invokeCallback (copy)
	local AdvanceResult, AdvanceResult2 = Session.state:advance(Callbacks, Ratio, Geometry, VideoStateSnapshot, IsFullscreen)
	local Metadata1 = Metadata or Session.metadata
	
	for _, Value in AdvanceResult do
		invokeCallback("onMilestone", self._callbacks.onMilestone, Metadata1, Value)
	end
	local OnVideoProgress = self._callbacks.onVideoProgress
	
	if OnVideoProgress ~= nil and AdvanceResult2 ~= nil then
		for _, Value1 in AdvanceResult2 do
			invokeCallback("onVideoProgress", OnVideoProgress, Metadata1, Value1)
		end
	end
end

function Module:_processMeasurement(p1, p2, Callbacks)
	-- upvalues: SponsoredAdViewabilityStateModule (copy), invokeCallback (copy), isVideoMetadata (copy)
	local Metadata = p2.metadata
	local IsVideoMetadata: boolean = isVideoMetadata(Metadata)
	local Session = self._sessions[p1]
	
	if not Session then
		Session = {
			state = SponsoredAdViewabilityStateModule.new(Callbacks, IsVideoMetadata),
			metadata = Metadata,
			video = if IsVideoMetadata then {
				viewabilityTargetId = p2.viewabilityTargetId,
				isFullscreen = p2.isFullscreen
			} else nil
		}
		self._sessions[p1] = Session
		invokeCallback("onSessionStart", self._callbacks.onSessionStart, Metadata, p2.geometry, Callbacks, p2.videoStateSnapshot)
	end
	if IsVideoMetadata then
		self:_applySelectedVideoMeasurement(Session, p2, Callbacks)
		
		return
	end
	if Session.video == nil then
		self:_advanceSession(Session, Callbacks, p2.ratio, p2.geometry, nil, false, Metadata)
	end
end

function Module:_applySelectedVideoMeasurement(Session, p1, Callbacks)
	local Video = Session.video
	
	if Video == nil then return end
	if p1 == nil then
		self:_advanceSession(Session, Callbacks, 0, nil, nil, Video.isFullscreen)
		
		return
	end
	local Metadata = p1.metadata
	
	if Metadata.mediaType ~= "video" then return end
	if Video.viewabilityTargetId ~= p1.viewabilityTargetId then
		Session.state:transitionVideoSource(Callbacks, Video.isFullscreen ~= p1.isFullscreen)
	end
	Session.metadata = Metadata
	Video.viewabilityTargetId = p1.viewabilityTargetId
	Video.isFullscreen = p1.isFullscreen
	self:_advanceSession(Session, Callbacks, p1.ratio, p1.geometry, p1.videoStateSnapshot, p1.isFullscreen)
end

function Module:_collectCurrentVideoMeasurements()
	-- upvalues: Frozen (copy), CollectionService (copy), ConstantsModule (copy), getRegisteredTile (copy), measureRegisteredTile (copy), shouldReplaceCandidate (copy), canMeasureViewport (copy), isVideoMetadata (copy), canStartOrContinueSession (copy)
	local Flag = false
	
	for _, Session in self._sessions do
		if Session.video ~= nil then
			Flag = true
			break
		end
	end
	if not Flag then
		return Frozen
	end
	local T = {}
	local SurfaceScope = self._surfaceScope
	local ViewportBounds = self._viewportBounds
	
	if SurfaceScope == nil or ViewportBounds == nil or not canMeasureViewport(ViewportBounds) then
		return T
	end
	for _, Value in CollectionService:GetTagged(ConstantsModule.CandidateTag) do
		local RegisteredTile, RegisteredTile2, RegisteredTile3 = getRegisteredTile(Value, SurfaceScope)
		
		if RegisteredTile ~= nil and RegisteredTile2 ~= nil and RegisteredTile3 ~= nil and isVideoMetadata(RegisteredTile3) then
			local MeasureRegisteredTileResult = measureRegisteredTile(RegisteredTile, RegisteredTile2, RegisteredTile3, ViewportBounds)
			
			if MeasureRegisteredTileResult ~= nil then
				local Session1 = self._sessions[RegisteredTile3.encryptedAdTrackingData]
				
				if canStartOrContinueSession(MeasureRegisteredTileResult, Session1) then
					local EncryptedAdTrackingData = MeasureRegisteredTileResult.metadata.encryptedAdTrackingData
					local Entry = T[EncryptedAdTrackingData]
					
					if (Entry == nil or Entry.metadata.mediaType == MeasureRegisteredTileResult.metadata.mediaType) and (Entry == nil or shouldReplaceCandidate(Entry, MeasureRegisteredTileResult)) then
						T[EncryptedAdTrackingData] = MeasureRegisteredTileResult
					end
				end
			end
		end
	end
	return T
end

function Module:setSurfaceScope(_surfaceScope)
	self._surfaceScope = _surfaceScope
end

function Module:setViewportBounds(_viewportBounds)
	self._viewportBounds = _viewportBounds
end

function Module:start()
	if self._running then return end
	self._running = true
	
	if not self._paused then
		self:_scheduleNextScan()
	end
end

function Module:_cancelScheduledScan()
	local ScanThread = self._scanThread
	
	if ScanThread ~= nil and coroutine.status(ScanThread) == "suspended" then
		task.cancel(ScanThread)
	end
	self._scanThread = nil
end

function Module:_scheduleNextScan()
	if self._scanThread == nil then
		self._scanThread = task.delay(0.2, function()
			-- upvalues: self (copy)
			self._scanThread = nil
			
			if not self._running or self._paused then return end
			local Success, Result = pcall(self._scanTick, self, DateTime.now().UnixTimestampMillis)
			
			if not Success then
				warn("SponsoredAdViewability scan failed; disabling detector", Result)
				self._running = false
				self._sessions = {}
			elseif self._running and not self._paused then
				self:_scheduleNextScan()
			end
		end)
	end
end

function Module:_scanTick(p1)
	-- upvalues: CollectionService (copy), ConstantsModule (copy), getRegisteredTile (copy), measureRegisteredTile (copy), shouldReplaceCandidate (copy), canMeasureViewport (copy), isVideoMetadata (copy), canStartOrContinueSession (copy)
	local SurfaceScope = self._surfaceScope
	local ViewportBounds = self._viewportBounds
	
	if SurfaceScope == nil or ViewportBounds == nil then return end
	if not canMeasureViewport(ViewportBounds) then return end
	local T = {}
	local T1 = {}
	local T2 = {}
	
	for _, Value in CollectionService:GetTagged(ConstantsModule.CandidateTag) do
		local RegisteredTile, RegisteredTile2, RegisteredTile3 = getRegisteredTile(Value, SurfaceScope)
		
		if RegisteredTile ~= nil and RegisteredTile2 ~= nil and RegisteredTile3 ~= nil then
			local EncryptedAdTrackingData = RegisteredTile3.encryptedAdTrackingData
			local MeasureRegisteredTileResult = measureRegisteredTile(RegisteredTile, RegisteredTile2, RegisteredTile3, ViewportBounds)
			
			if MeasureRegisteredTileResult == nil then
				local Session = self._sessions[EncryptedAdTrackingData]
				
				if RegisteredTile3.isFullscreen == true and (isVideoMetadata(RegisteredTile3) and Session ~= nil and Session.video ~= nil) then
					T1[EncryptedAdTrackingData] = true
				end
			else
				local Session = self._sessions[EncryptedAdTrackingData]
				
				if canStartOrContinueSession(MeasureRegisteredTileResult, Session) then
					T[EncryptedAdTrackingData] = true
					local EncryptedAdTrackingData1 = MeasureRegisteredTileResult.metadata.encryptedAdTrackingData
					local Entry = T2[EncryptedAdTrackingData1]
					
					if (Entry == nil or Entry.metadata.mediaType == MeasureRegisteredTileResult.metadata.mediaType) and (Entry == nil or shouldReplaceCandidate(Entry, MeasureRegisteredTileResult)) then
						T2[EncryptedAdTrackingData1] = MeasureRegisteredTileResult
					end
				end
			end
		end
	end
	for i, Value1 in T2 do
		if not T1[i] or Value1.isFullscreen then
			self:_processMeasurement(i, Value1, p1)
		end
	end
	for i, Session in self._sessions do
		if not T[i] and not T1[i] then
			local Video = Session.video
			self:_advanceSession(Session, p1, 0, nil, nil, Video ~= nil and Video.isFullscreen)
		end
	end
end

function Module:pause(p2)
	if self._paused then return end
	local p3 = p2 or DateTime.now().UnixTimestampMillis
	local CollectCurrentVideoMeasurementsResult = self:_collectCurrentVideoMeasurements()
	
	for i, Session in self._sessions do
		if Session.video ~= nil then
			self:_applySelectedVideoMeasurement(Session, CollectCurrentVideoMeasurementsResult[i], p3)
		end
		Session.state:pause(p3)
	end
	self._paused = true
	self:_cancelScheduledScan()
end

function Module:resume(p4)
	if not self._paused then return end
	local p5 = p4 or DateTime.now().UnixTimestampMillis
	
	for _, Session in self._sessions do
		Session.state:resume(p5)
	end
	self._paused = false
	
	if self._running then
		self:_scheduleNextScan()
	end
end

function Module:_terminateAllSessions(p6, FeedRefresh)
	-- upvalues: invokeCallback (copy)
	local Sessions = self._sessions
	local T = if self._paused then {} else self:_collectCurrentVideoMeasurements()
	self._sessions = {}
	
	for i, Session in Sessions do
		if not self._paused and Session.video ~= nil then
			self:_applySelectedVideoMeasurement(Session, T[i], p6)
		end
		invokeCallback("onUnload", self._callbacks.onUnload, Session.metadata, Session.state:finalize(p6), FeedRefresh)
	end
end

function Module:onFeedRefresh(p7)
	-- upvalues: TerminalReason (copy)
	self:_terminateAllSessions(p7 or DateTime.now().UnixTimestampMillis, TerminalReason.FeedRefresh)
end

function Module:reset(p7)
	-- upvalues: TerminalReason (copy)
	self._running = false
	self:_cancelScheduledScan()
	self:_terminateAllSessions(p7 or DateTime.now().UnixTimestampMillis, TerminalReason.SurfaceTeardown)
end

Module.TerminalReason = TerminalReason

return Module