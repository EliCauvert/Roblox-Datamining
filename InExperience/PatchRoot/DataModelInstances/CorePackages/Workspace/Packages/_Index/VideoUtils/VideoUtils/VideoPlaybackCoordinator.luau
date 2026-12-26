-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local AppCommonLibModule = require(Parent.AppCommonLib)
local ArgCheckModule = require(Parent.ArgCheck)
local Signal = AppCommonLibModule.Signal
local _ = require(VideoUtils.Analytics.VideoAnalyticsTypes)
local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason
local GetIsInstanceVisibleModule = require(VideoUtils.getIsInstanceVisible)
local FFlagLuaAppEdpMediaGalleryFullScreen = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryFullScreen
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback
local FFlagPromptsVideoSheetSupport = require(Parent.SharedFlags).FFlagPromptsVideoSheetSupport
local Module = {}
Module.__index = Module
Module.preferredFramerateThrottling = false
Module.isSettingFramerateThrottleAllowedByPolicy = false
local Count = 0
local List = {}
local Count1 = 0
local T = {}
local Default = nil
Module.exclusiveHoldChanged = if FFlagPromptsVideoSheetSupport then Signal.new() else nil

function Module.new()
	-- upvalues: Signal (copy), Module (copy)
	local Config = {
		playingVideoKey = nil,
		currentPlaybackSessionId = nil,
		currentplaybackSessionStartTime = nil,
		videoAnalytics = nil,
		playingVideoItemIndex = nil,
		changed = Signal.new(),
		videoDwellTaskHandles = {}
	}
	setmetatable(Config, Module)
	
	return Config
end

function Module:__setRunServiceThrottleFramerateEnabled(PreferredFramerateThrottling)
	-- upvalues: Module (copy), RunService (copy)
	if Module.isSettingFramerateThrottleAllowedByPolicy then
		RunService:setThrottleFramerateEnabled(PreferredFramerateThrottling)
	end
end

function Module:isPlaybackAllowed(p1, p2)
	-- upvalues: FFlagLuaAppEdpMediaGalleryFullScreen (copy)
	return (not FFlagLuaAppEdpMediaGalleryFullScreen or not p2) and p1
end

function Module:isPlaybackCandidate(p1, p2, p3, p4, p5)
	-- upvalues: GetIsInstanceVisibleModule (copy)
	if self:isPlaybackAllowed(p1, p2) then
		return GetIsInstanceVisibleModule(p3.current, p4, p5)
	else
		return false
	end
end

function Module:forcePlayback(PlayingVideoKey, p1, p2, p3)
	if self.playingVideoKey ~= PlayingVideoKey then
		self:__cancelCurrentPlayback(p1, p2, nil, self.videoAnalytics)
		self:requestPlayback(PlayingVideoKey, false, 0, p2, p3)
	end
end

function Module:requestPlayback(PlayingVideoKey, p1, Delay, PlayingVideoItemIndex, VideoAnalytics)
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
	else
		self:__startPlayback(PlayingVideoKey, PlayingVideoItemIndex, VideoAnalytics)
	end
end

function Module:__startPlayback(PlayingVideoKey, PlayingVideoItemIndex, VideoAnalytics)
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

function Module:cancelPlayback(Key, OverlayTakeover, p1, p2)
	-- upvalues: Count (ref), Module (copy)
	if self.playingVideoKey == Key then
		self:__cancelCurrentPlayback(OverlayTakeover, p1, nil, p2)
	elseif self.videoDwellTaskHandles[Key] ~= nil then
		task.cancel(self.videoDwellTaskHandles[Key])
		self.videoDwellTaskHandles[Key] = nil
	end
	if Count == 0 then
		self:__setRunServiceThrottleFramerateEnabled(Module.preferredFramerateThrottling)
	end
end

function Module:reset(p1, _, p2, _)
	-- upvalues: Count (ref), Module (copy), FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (copy)
	if self.playingVideoKey ~= nil then
		self:__cancelCurrentPlayback(p1, self.playingVideoItemIndex, p2, self.videoAnalytics)
	end
	for _, VideoDwellTaskHandle in self.videoDwellTaskHandles do
		if VideoDwellTaskHandle ~= nil then
			task.cancel(VideoDwellTaskHandle)
		end
	end
	self.videoDwellTaskHandles = {}
	
	if Count == 0 then
		self:__setRunServiceThrottleFramerateEnabled(Module.preferredFramerateThrottling)
	end
	if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback and self.onPlaybackReset then
		self.onPlaybackReset(p1, p2)
	end
end

function Module:cancelPendingDwells()
	for _, VideoDwellTaskHandle in self.videoDwellTaskHandles do
		if VideoDwellTaskHandle ~= nil then
			task.cancel(VideoDwellTaskHandle)
		end
	end
	self.videoDwellTaskHandles = {}
end

function Module:__cancelCurrentPlayback(p3, PlayingVideoItemIndex, p4, VideoAnalytics)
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
	else
		self.changed:fire(nil)
	end
end

function Module:setIsSettingFramerateThrottleAllowedByPolicy(IsSettingFramerateThrottleAllowedByPolicy)
	-- upvalues: Module (copy)
	Module.isSettingFramerateThrottleAllowedByPolicy = IsSettingFramerateThrottleAllowedByPolicy
end

function Module:setPreferredFramerateThrottling(PreferredFramerateThrottling)
	-- upvalues: Module (copy)
	Module.preferredFramerateThrottling = PreferredFramerateThrottling
end

function Module.isAnyPlaying(): boolean
	-- upvalues: Count (ref)
	return Count > 0
end

local NewResult = nil

local function getExclusiveCoordinator() --[[ Line: 332 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NewResult (ref), Module (copy)
	if NewResult == nil then
		NewResult = Module.new()
	end
	return NewResult
end

local function notifyFeedPauseHandlers(Enabled)
	-- upvalues: T (copy), Module (copy)
	local List = {}
	
	for i in T do
		table.insert(List, i)
	end
	for _, Value in List do
		Value(Enabled)
	end
	Module.exclusiveHoldChanged:fire(Enabled)
end

function Module.isExclusiveHeld(): boolean
	-- upvalues: FFlagPromptsVideoSheetSupport (copy), List (copy)
	return FFlagPromptsVideoSheetSupport and #List > 0
end

function Module.registerFeedPauseHandler(Callback: (any) -> ())
	-- upvalues: FFlagPromptsVideoSheetSupport (copy), T (copy), List (copy)
	if not FFlagPromptsVideoSheetSupport then
		return function() end
	end
	T[Callback] = true
	
	if #List > 0 then
		Callback(true)
	end
	return function()
		-- upvalues: T (upval), Callback (copy)
		T[Callback] = nil
	end
end

function Module.acquireExclusivePlayback(p3, Callback: (any) -> ())
	-- upvalues: FFlagPromptsVideoSheetSupport (copy), NewResult (ref), Module (copy), List (copy), VideoEndReason (copy), Count1 (ref), notifyFeedPauseHandlers (copy), getExclusiveCoordinator (copy)
	if not FFlagPromptsVideoSheetSupport then
		return function() end
	end
	local ExclusiveCoordinator = getExclusiveCoordinator()
	local Item = List[#List]
	
	if Item ~= nil and Item.isActive then
		Item.isActive = false
		ExclusiveCoordinator:cancelPlayback(Item.key, VideoEndReason.OverlayTakeover)
		Item.onActiveChanged(false)
	end
	Count1 += 1
	local Text: string = `{p3}_{Count1}`
	local Data = { isActive = false, key = Text, onActiveChanged = Callback }
	table.insert(List, Data)
	
	if #List == 1 then
		notifyFeedPauseHandlers(true)
		Module.default:reset(VideoEndReason.OverlayTakeover)
	end
	if List[#List] == Data then
		Data.isActive = true
		ExclusiveCoordinator:requestPlayback(Text, false, 0)
		Callback(true)
	end
	local Flag = false
	
	return function()
		-- upvalues: Flag (ref), List (upval), Data (copy), ExclusiveCoordinator (copy), Text (copy), VideoEndReason (upval), notifyFeedPauseHandlers (upval)
		if Flag then return end
		Flag = true
		local FoundIndex: number? = table.find(List, Data)
		
		if FoundIndex == nil then return end
		local IsFoundIndexMatch = FoundIndex == #List
		table.remove(List, FoundIndex)
		
		if Data.isActive then
			Data.isActive = false
			ExclusiveCoordinator:cancelPlayback(Text, VideoEndReason.Unmounted)
		end
		if IsFoundIndexMatch then
			local Item = List[#List]
			
			if Item == nil then
				notifyFeedPauseHandlers(false)
			else
				Item.isActive = true
				ExclusiveCoordinator:requestPlayback(Item.key, false, 0)
				Item.onActiveChanged(true)
			end
		end
	end
end

Module.default = Module.new()
Default = Module.default

return Module