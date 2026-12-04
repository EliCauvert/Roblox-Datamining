local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local ArgCheckModule = require(Parent.ArgCheck)
local Signal = require(Parent.AppCommonLib).Signal
local _ = require(VideoUtils.Analytics.VideoAnalyticsTypes)
local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason
local GetIsInstanceVisibleModule = require(VideoUtils.getIsInstanceVisible)
local FFlagLuaAppEdpMediaGalleryFullScreen = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryFullScreen
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback
local FFlagPromptsVideoSheetSupport = require(Parent.SharedFlags).FFlagPromptsVideoSheetSupport
local VideoPlaybackCoordinatorModule = {}
VideoPlaybackCoordinatorModule.__index = VideoPlaybackCoordinatorModule
VideoPlaybackCoordinatorModule.preferredFramerateThrottling = false
VideoPlaybackCoordinatorModule.isSettingFramerateThrottleAllowedByPolicy = false
local Count = 0
local List = {}
local Count1 = 0
local t = {}
local Default = nil
VideoPlaybackCoordinatorModule.exclusiveHoldChanged = if FFlagPromptsVideoSheetSupport then Signal.new() else nil

function VideoPlaybackCoordinatorModule.new()
	-- upvalues: Signal (copy), VideoPlaybackCoordinatorModule (copy)
	local config = {
		playingVideoKey = nil,
		currentPlaybackSessionId = nil,
		currentplaybackSessionStartTime = nil,
		videoAnalytics = nil,
		playingVideoItemIndex = nil,
		changed = Signal.new(),
		videoDwellTaskHandles = {}
	}
	setmetatable(config, VideoPlaybackCoordinatorModule)
	
	return config
end

function VideoPlaybackCoordinatorModule:__setRunServiceThrottleFramerateEnabled(PreferredFramerateThrottling)
	-- upvalues: VideoPlaybackCoordinatorModule (copy), RunService (copy)
	if VideoPlaybackCoordinatorModule.isSettingFramerateThrottleAllowedByPolicy then
		RunService:setThrottleFramerateEnabled(PreferredFramerateThrottling)
		
		return
	end
end

function VideoPlaybackCoordinatorModule:isPlaybackAllowed(p1, p2)
	-- upvalues: FFlagLuaAppEdpMediaGalleryFullScreen (copy)
	return (not FFlagLuaAppEdpMediaGalleryFullScreen or not p2) and p1
end

function VideoPlaybackCoordinatorModule.isPlaybackCandidate(p1, p2, p3, p4, p5, p6)
	-- upvalues: GetIsInstanceVisibleModule (copy)
	return if p1:isPlaybackAllowed(p2, p3) then GetIsInstanceVisibleModule(p4.current, p5, p6) else false
end

function VideoPlaybackCoordinatorModule:forcePlayback(PlayingVideoKey, p1, p2, p3)
	if self.playingVideoKey ~= PlayingVideoKey then
		self:__cancelCurrentPlayback(p1, p2, nil, self.videoAnalytics)
		self:requestPlayback(PlayingVideoKey, false, 0, p2, p3)
		
		return
	end
end

function VideoPlaybackCoordinatorModule:requestPlayback(PlayingVideoKey, p1, Delay, PlayingVideoItemIndex, VideoAnalytics)
	-- upvalues: FFlagPromptsVideoSheetSupport (copy), Default (ref), List (copy)
	if FFlagPromptsVideoSheetSupport and self == Default and #List > 0 then return end
	if self.playingVideoKey == PlayingVideoKey then return end
	if self.videoDwellTaskHandles[PlayingVideoKey] ~= nil then return end
	if p1 then
		self.videoDwellTaskHandles[PlayingVideoKey] = task.delay(Delay, function()
			-- upvalues: self (copy), PlayingVideoKey (copy), PlayingVideoItemIndex (copy), VideoAnalytics (copy)
			self.videoDwellTaskHandles[PlayingVideoKey] = nil
			self:__startPlayback(PlayingVideoKey, PlayingVideoItemIndex, VideoAnalytics)
		end)
		
		return
	else
		self:__startPlayback(PlayingVideoKey, PlayingVideoItemIndex, VideoAnalytics)
	end
end

function VideoPlaybackCoordinatorModule:__startPlayback(PlayingVideoKey, PlayingVideoItemIndex, VideoAnalytics)
	-- upvalues: Count (ref), HttpService (copy)
	self:__setRunServiceThrottleFramerateEnabled(false)
	
	if self.playingVideoKey == nil then
		Count += 1
	end
	self.playingVideoKey = PlayingVideoKey
	self.currentPlaybackSessionId = HttpService:GenerateGUID(false)
	self.currentPlaybackSessionStartTime = tick()
	self.videoAnalytics = VideoAnalytics
	self.playingVideoItemIndex = PlayingVideoItemIndex
	
	if VideoAnalytics then
		VideoAnalytics.reportVideoPlay(PlayingVideoItemIndex, self.currentPlaybackSessionId)
	end
	self.changed:fire(PlayingVideoKey)
end

function VideoPlaybackCoordinatorModule:cancelPlayback(Key, OverlayTakeover, p1, p2)
	-- upvalues: Count (ref), VideoPlaybackCoordinatorModule (copy)
	if self.playingVideoKey == Key then
		self:__cancelCurrentPlayback(OverlayTakeover, p1, nil, p2)
	elseif self.videoDwellTaskHandles[Key] ~= nil then
		task.cancel(self.videoDwellTaskHandles[Key])
		self.videoDwellTaskHandles[Key] = nil
	end
	if Count == 0 then
		self:__setRunServiceThrottleFramerateEnabled(VideoPlaybackCoordinatorModule.preferredFramerateThrottling)
	end
end

function VideoPlaybackCoordinatorModule:reset(p1, _, p2, _)
	-- upvalues: Count (ref), VideoPlaybackCoordinatorModule (copy), FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (copy)
	if self.playingVideoKey ~= nil then
		self:__cancelCurrentPlayback(p1, self.playingVideoItemIndex, p2, self.videoAnalytics)
	end
	for _, videoDwellTaskHandle in self.videoDwellTaskHandles do
		if videoDwellTaskHandle ~= nil then
			task.cancel(videoDwellTaskHandle)
		end
	end
	self.videoDwellTaskHandles = {}
	
	if Count == 0 then
		self:__setRunServiceThrottleFramerateEnabled(VideoPlaybackCoordinatorModule.preferredFramerateThrottling)
	end
	if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback and self.onPlaybackReset then
		self.onPlaybackReset(p1, p2)
	end
end

function VideoPlaybackCoordinatorModule:cancelPendingDwells()
	for _, videoDwellTaskHandle in self.videoDwellTaskHandles do
		if videoDwellTaskHandle ~= nil then
			task.cancel(videoDwellTaskHandle)
		end
	end
	self.videoDwellTaskHandles = {}
end

function VideoPlaybackCoordinatorModule:__cancelCurrentPlayback(p3, PlayingVideoItemIndex, p4, VideoAnalytics)
	-- upvalues: ArgCheckModule (copy), Count (ref), FFlagLuaAppOneByTwoHoverIdleAutoplay (copy)
	local CurrentPlaybackSessionStartTime: number = self.currentPlaybackSessionStartTime
	
	if VideoAnalytics then
		local CurrentTime = tick()
		ArgCheckModule.assert(CurrentPlaybackSessionStartTime and CurrentPlaybackSessionStartTime <= CurrentTime)
		VideoAnalytics.reportVideoEnd(PlayingVideoItemIndex, p3, self.currentPlaybackSessionId, if CurrentPlaybackSessionStartTime and CurrentPlaybackSessionStartTime <= CurrentTime then CurrentTime - CurrentPlaybackSessionStartTime else -1, p4)
	end
	if self.playingVideoKey ~= nil then
		Count -= 1
	end
	self.playingVideoKey = nil
	self.currentPlaybackSessionId = nil
	self.currentPlaybackSessionStartTime = nil
	self.videoAnalytics = nil
	self.playingVideoItemIndex = nil
	
	if FFlagLuaAppOneByTwoHoverIdleAutoplay then
		self.changed:fire(nil, p3)
		
		return
	else
		self.changed:fire(nil)
	end
end

function VideoPlaybackCoordinatorModule:setIsSettingFramerateThrottleAllowedByPolicy(IsSettingFramerateThrottleAllowedByPolicy)
	-- upvalues: VideoPlaybackCoordinatorModule (copy)
	VideoPlaybackCoordinatorModule.isSettingFramerateThrottleAllowedByPolicy = IsSettingFramerateThrottleAllowedByPolicy
end

function VideoPlaybackCoordinatorModule:setPreferredFramerateThrottling(PreferredFramerateThrottling)
	-- upvalues: VideoPlaybackCoordinatorModule (copy)
	VideoPlaybackCoordinatorModule.preferredFramerateThrottling = PreferredFramerateThrottling
end

function VideoPlaybackCoordinatorModule.isAnyPlaying(): boolean
	-- upvalues: Count (ref)
	return Count > 0
end

local NewResult = nil

local function _()
	-- upvalues: NewResult (ref), VideoPlaybackCoordinatorModule (copy)
	if NewResult == nil then
		NewResult = VideoPlaybackCoordinatorModule.new()
	end
	return NewResult
end

local function notifyFeedPauseHandlers(p3)
	-- upvalues: t (copy), VideoPlaybackCoordinatorModule (copy)
	local List = {}
	
	for i in t do
		table.insert(List, i)
	end
	for _, value in List do
		value(p3)
	end
	VideoPlaybackCoordinatorModule.exclusiveHoldChanged:fire(p3)
end

function VideoPlaybackCoordinatorModule.isExclusiveHeld(): boolean
	-- upvalues: FFlagPromptsVideoSheetSupport (copy), List (copy)
	return FFlagPromptsVideoSheetSupport and #List > 0
end

function VideoPlaybackCoordinatorModule.registerFeedPauseHandler(Callback: (any) -> ())
	-- upvalues: FFlagPromptsVideoSheetSupport (copy), t (copy), List (copy)
	if not FFlagPromptsVideoSheetSupport then
		return function() end
	end
	t[Callback] = true
	
	if #List > 0 then
		Callback(true)
	end
	return function()
		-- upvalues: t (upval), Callback (copy)
		t[Callback] = nil
	end
end

function VideoPlaybackCoordinatorModule.acquireExclusivePlayback(p4, Callback: (any) -> ())
	-- upvalues: FFlagPromptsVideoSheetSupport (copy), NewResult (ref), VideoPlaybackCoordinatorModule (copy), List (copy), VideoEndReason (copy), Count1 (ref), notifyFeedPauseHandlers (copy)
	if not FFlagPromptsVideoSheetSupport then
		return function() end
	end
	if NewResult == nil then
		NewResult = VideoPlaybackCoordinatorModule.new()
	end
	local NewResult1 = NewResult
	local Entry = List[#List]
	
	if Entry ~= nil and Entry.isActive then
		Entry.isActive = false
		NewResult1:cancelPlayback(Entry.key, VideoEndReason.OverlayTakeover)
		Entry.onActiveChanged(false)
	end
	Count1 += 1
	local Text: string = `{p4}_{Count1}`
	local config = { isActive = false, key = Text, onActiveChanged = Callback }
	table.insert(List, config)
	
	if #List == 1 then
		notifyFeedPauseHandlers(true)
		VideoPlaybackCoordinatorModule.default:reset(VideoEndReason.OverlayTakeover)
	end
	if List[#List] == config then
		config.isActive = true
		NewResult1:requestPlayback(Text, false, 0)
		Callback(true)
	end
	local Flag = false
	
	return function()
		-- upvalues: Flag (ref), List (upval), config (copy), NewResult1 (copy), Text (copy), VideoEndReason (upval), notifyFeedPauseHandlers (upval)
		if Flag then return end
		Flag = true
		local FoundIndex: number? = table.find(List, config)
		
		if FoundIndex == nil then return end
		local IsFoundIndexMatch = FoundIndex == #List
		table.remove(List, FoundIndex)
		
		if config.isActive then
			config.isActive = false
			NewResult1:cancelPlayback(Text, VideoEndReason.Unmounted)
		end
		if IsFoundIndexMatch then
			local Entry = List[#List]
			
			if Entry == nil then
				notifyFeedPauseHandlers(false)
			else
				Entry.isActive = true
				NewResult1:requestPlayback(Entry.key, false, 0)
				Entry.onActiveChanged(true)
				
				return
			end
		end
	end
end

VideoPlaybackCoordinatorModule.default = VideoPlaybackCoordinatorModule.new()
Default = VideoPlaybackCoordinatorModule.default

return VideoPlaybackCoordinatorModule