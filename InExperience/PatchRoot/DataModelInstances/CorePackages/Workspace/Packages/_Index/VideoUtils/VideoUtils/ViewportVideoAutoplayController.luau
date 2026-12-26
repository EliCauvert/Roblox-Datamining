-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 27.5ms ]]

local CollectionService = game:GetService("CollectionService")
local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local SignalsModule = require(Parent.Signals)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local ViewportVideoAutoplayModeModule = require(VideoUtils.ViewportVideoAutoplayMode)
local ViewportAutoplayVideoKeyAttributeModule = require(VideoUtils.ViewportAutoplayVideoKeyAttribute)
local UserIntentModeAutoplayCandidateTagModule = require(VideoUtils.UserIntentModeAutoplayCandidateTag)
local _ = require(VideoUtils.VideoPlaybackCoordinator)
local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason
local GetIsInstanceVisibleModule = require(VideoUtils.getIsInstanceVisible)
local ViewportAutoplayCandidateTagModule = require(VideoUtils.ViewportAutoplayCandidateTag)
local ViewportAutoplayHelpersModule = require(VideoUtils.ViewportAutoplayHelpers)
local GetTileRowSpanFunction = ViewportAutoplayHelpersModule.getTileRowSpan
local ResolveOneByOneHeightFunction = ViewportAutoplayHelpersModule.resolveOneByOneHeight
local GetReadingOrderPositionsFunction = ViewportAutoplayHelpersModule.getReadingOrderPositions
local IsTilePinnedLeftFunction = ViewportAutoplayHelpersModule.isTilePinnedLeft
local ComputeRowAnchorOverridesFunction = ViewportAutoplayHelpersModule.computeRowAnchorOverrides
local FindGridCellFunction = ViewportAutoplayHelpersModule.findGridCell
local GetTopRowReadingOrderPositionsFunction = ViewportAutoplayHelpersModule.getTopRowReadingOrderPositions
local ReadingOrderPositionModule = require(VideoUtils.ReadingOrderPosition)
local FIntLuaAppGameTileVideoVisiblePercent = require(Parent.SharedFlags).FIntLuaAppGameTileVideoVisiblePercent
local FIntLuaAppOneByTwoTileVideoVisiblePercent = require(Parent.SharedFlags).FIntLuaAppOneByTwoTileVideoVisiblePercent
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppSuppressVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSuppressVideoDetectorDuringScroll
local FFlagLuaAppSuppressOneByTwoVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSuppressOneByTwoVideoDetectorDuringScroll
local FFlagLuaAppSduiSuppressVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSduiSuppressVideoDetectorDuringScroll
local FFlagLuaAppTileVideoKeepPlayingOnScroll = require(Parent.SharedFlags).FFlagLuaAppTileVideoKeepPlayingOnScroll
local FFlagLuaAppVideoAutoplayFeedElection = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayFeedElection
local FFlagMobileGameJoinCardVideo = require(Parent.SharedFlags).FFlagMobileGameJoinCardVideo
local FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback
local FFlagLuaAppVideoAutoplayElectOnNewCandidateModule = require(script.Parent.FFlagLuaAppVideoAutoplayElectOnNewCandidate)
local FFlagLuaAppVideoAutoplayPause = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayPause
local FFlagLuaAppSduiSearchResultsVideoPreview = require(Parent.SharedFlags).FFlagLuaAppSduiSearchResultsVideoPreview
local LuaAppVideoAutoplayMaxDistanceToWinnerLinePercent = game:DefineFastInt("LuaAppVideoAutoplayMaxDistanceToWinnerLinePercent", 50)
local LuaAppVideoAutoplayScrollUpdateIntervalMs = game:DefineFastInt("LuaAppVideoAutoplayScrollUpdateIntervalMs", 100)
local FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx = require(Parent.SharedFlags).FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx
local Data = {
	instance = nil,
	shouldUseDwell = true,
	isUserIntentWinner = not FFlagLuaAppOneByTwoHoverIdleAutoplay and nil
}

local function winnerStateEquals(p1, p2): boolean
	-- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (copy)
	return p1.instance == p2.instance and p1.shouldUseDwell == p2.shouldUseDwell and (not FFlagLuaAppOneByTwoHoverIdleAutoplay or p1.isUserIntentWinner == p2.isUserIntentWinner)
end

local function shouldSuppressReelection(AppBackgrounded): boolean --[[ Line: 107 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: VideoEndReason (copy), FFlagMobileGameJoinCardVideo (copy)
	return AppBackgrounded == VideoEndReason.TileClicked or (AppBackgrounded == VideoEndReason.ExperienceLaunched or (AppBackgrounded == VideoEndReason.AppBackgrounded or FFlagMobileGameJoinCardVideo and AppBackgrounded == VideoEndReason.OverlayTakeover))
end

local function reportCandidateOverlap(Frame, Frame1: Frame, X)
	-- upvalues: DiscoveryEventErrorLogger (copy)
	DiscoveryEventErrorLogger.reportError("ViewportAutoplayCandidateOverlap", "Two visible autoplay candidates share identical reading-order position and AbsolutePosition.X", {
		candidateA = Frame.Name,
		candidateB = Frame1.Name,
		absolutePositionX = X,
		absolutePositionY = Frame1.AbsolutePosition.Y,
		absoluteSizeX = Frame1.AbsoluteSize.X,
		absoluteSizeY = Frame1.AbsoluteSize.Y
	})
end

local Module = {}
Module.__index = Module

function Module.new(Coordinator, Enabled, UserIntentWithSelectiveAutoplay, p1)
	-- upvalues: SignalsModule (copy), Data (copy), winnerStateEquals (copy), FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (copy), FFlagLuaAppOneByTwoHoverIdleAutoplay (copy), FFlagLuaAppSduiSearchResultsVideoPreview (copy), FFlagLuaAppVideoAutoplayFeedElection (copy), FFlagLuaAppSuppressVideoDetectorDuringScroll (copy), FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (copy), FFlagLuaAppVideoAutoplayPause (copy), Module (copy), ViewportVideoAutoplayModeModule (copy), ViewportAutoplayVideoKeyAttributeModule (copy), VideoEndReason (copy), FFlagMobileGameJoinCardVideo (copy), shouldSuppressReelection (copy)
	local Signal, Signal2 = SignalsModule.createSignal(Data, winnerStateEquals)
	local v1 = nil
	local v2 = nil
	
	if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
		v1, v37 = SignalsModule.createSignal(false)
	end
	local Meta = setmetatable({
		isScrolling = false,
		pendingUpdateTask = nil,
		pendingAdsUpdateTask = nil,
		viewPortBounds = nil,
		feedScopeRef = nil,
		adsPlaybackCoordinatorInfo = nil,
		coordinator = Coordinator,
		mode = if FFlagLuaAppOneByTwoHoverIdleAutoplay then UserIntentWithSelectiveAutoplay else nil,
		winnerLineOffsetFromTopBarPx = if FFlagLuaAppSduiSearchResultsVideoPreview then nil else 0,
		electOnNewCandidate = if FFlagLuaAppVideoAutoplayFeedElection then Enabled == true else false,
		playedVideoKeys = if FFlagLuaAppOneByTwoHoverIdleAutoplay then {} else nil,
		suppressDetectorsDuringScroll = not FFlagLuaAppSuppressVideoDetectorDuringScroll and not FFlagLuaAppSduiSuppressVideoDetectorDuringScroll and nil,
		getWinnerState = Signal,
		setWinnerState = Signal2,
		isResettingPairedPlayback = not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback and nil,
		getDetectorsUnmounted = if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then v1 else nil,
		setDetectorsUnmounted = if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then v2 else nil,
		electionOptions = if FFlagLuaAppSduiSearchResultsVideoPreview then p1 else nil,
		isPaused = not FFlagLuaAppVideoAutoplayPause and nil
	}, Module)
	
	if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
		function Coordinator.onPlaybackReset(p2, p3)
			-- upvalues: Meta (copy), Coordinator (copy)
			Meta:_resetPairedPlayback(Coordinator, p2, p3)
		end
	end
	if FFlagLuaAppOneByTwoHoverIdleAutoplay and UserIntentWithSelectiveAutoplay == ViewportVideoAutoplayModeModule.UserIntentWithSelectiveAutoplay then
		Meta.playbackChangedConnection = Coordinator.changed:connect(function(Attribute, p2)
			-- upvalues: Meta (copy), ViewportAutoplayVideoKeyAttributeModule (upval), Data (upval), VideoEndReason (upval), FFlagMobileGameJoinCardVideo (upval), shouldSuppressReelection (upval)
			local _Instance = Meta.getWinnerState(false).instance
			local Attribute1 = if _Instance then _Instance:GetAttribute(ViewportAutoplayVideoKeyAttributeModule) else nil
			
			if Attribute == nil then
				if _Instance ~= nil then
					Meta.setWinnerState(Data)
				end
				if shouldSuppressReelection(p2) then
					Meta:_cancelPendingUpdate()
					Meta:_cancelScrollUpdate()
				else
					Meta:scheduleUpdateWinner("Y", nil, false)
				end
			elseif Attribute1 ~= Attribute then
				Meta.setWinnerState(Data)
			end
		end)
	end
	return Meta
end

function Module:isUserIntentWithSelectiveAutoplay(): boolean
	-- upvalues: ViewportVideoAutoplayModeModule (copy)
	return self.mode == ViewportVideoAutoplayModeModule.UserIntentWithSelectiveAutoplay
end

function Module:setCandidateUserIntent(CurrentUserIntentCandidate, p1)
	if not self:isUserIntentWithSelectiveAutoplay() then return end
	if p1 then
		if self.currentUserIntentCandidate == CurrentUserIntentCandidate then return end
		self.currentUserIntentCandidate = CurrentUserIntentCandidate
	else
		if self.currentUserIntentCandidate ~= CurrentUserIntentCandidate then return end
		self.currentUserIntentCandidate = nil
	end
	if self.isScrolling then
		self:_scheduleScrollUpdate()
	else
		self:scheduleUpdateWinner("Y", nil, false)
	end
end

function Module:clearUserIntentCandidate()
	self.currentUserIntentCandidate = nil
end

function Module:requestWinnerPlayback(Object, Callback: (any) -> ())
	-- upvalues: ViewportAutoplayVideoKeyAttributeModule (copy)
	local WinnerState = self.getWinnerState(false)
	
	if WinnerState.instance ~= Object then return end
	if not self:isUserIntentWithSelectiveAutoplay() then
		Callback(WinnerState.shouldUseDwell)
		
		return
	end
	if WinnerState.isUserIntentWinner then
		Callback(false)
		
		return
	end
	local Attribute = Object:GetAttribute(ViewportAutoplayVideoKeyAttributeModule)
	
	if typeof(Attribute) == "string" and not self.playedVideoKeys[Attribute] and self.coordinator.playingVideoKey == nil then
		Callback(false)
	end
end

function Module:onVideoCompleted(CurrentUserIntentCandidate)
	-- upvalues: ViewportAutoplayVideoKeyAttributeModule (copy), VideoEndReason (copy)
	if not self:isUserIntentWithSelectiveAutoplay() then return end
	local Attribute = CurrentUserIntentCandidate:GetAttribute(ViewportAutoplayVideoKeyAttributeModule)
	
	if typeof(Attribute) == "string" and self.coordinator.playingVideoKey == Attribute and self.currentUserIntentCandidate ~= CurrentUserIntentCandidate then
		self.playedVideoKeys[Attribute] = true
		self.coordinator:reset(VideoEndReason.Completed)
	end
end

function Module:getAdsPlaybackCoordinator()
	local AdsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo
	
	return if AdsPlaybackCoordinatorInfo then AdsPlaybackCoordinatorInfo.coordinator else nil
end

function Module:getWinnerStateForCoordinator(Coordinator)
	local AdsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo
	
	return if AdsPlaybackCoordinatorInfo and AdsPlaybackCoordinatorInfo.coordinator == Coordinator then AdsPlaybackCoordinatorInfo.getWinnerState else self.getWinnerState
end

function Module:completeAdsPlayback(p1, p2)
	-- upvalues: VideoEndReason (copy)
	local AdsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo
	
	if not AdsPlaybackCoordinatorInfo then return end
	AdsPlaybackCoordinatorInfo.completedVideoKeys[p2] = true
	AdsPlaybackCoordinatorInfo.handedOffInstances[p1] = true
	
	if AdsPlaybackCoordinatorInfo.getWinnerState(false).instance == p1 then
		AdsPlaybackCoordinatorInfo.coordinator:reset(VideoEndReason.Completed)
		AdsPlaybackCoordinatorInfo.setWinnerState({ instance = nil, shouldUseDwell = false })
	end
end

function Module:_consumeAdsHandoff(p1): boolean
	local AdsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo
	
	if AdsPlaybackCoordinatorInfo and AdsPlaybackCoordinatorInfo.handedOffInstances[p1] then
		AdsPlaybackCoordinatorInfo.handedOffInstances[p1] = nil
		
		return true
	else
		return false
	end
end

function Module:hasCompletedAdsPlayback(p1): boolean
	local AdsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo
	
	return AdsPlaybackCoordinatorInfo ~= nil and AdsPlaybackCoordinatorInfo.completedVideoKeys[p1] == true
end

function Module:attachAdsPlaybackCoordinator(Coordinator, CandidateTag)
	-- upvalues: SignalsModule (copy), Data (copy), winnerStateEquals (copy)
	if not self.adsPlaybackCoordinatorInfo then
		local Signal, Signal2 = SignalsModule.createSignal(Data, winnerStateEquals)
		self.adsPlaybackCoordinatorInfo = {
			coordinator = Coordinator,
			candidateTag = CandidateTag,
			getWinnerState = Signal,
			setWinnerState = Signal2,
			completedVideoKeys = {},
			handedOffInstances = setmetatable({}, { __mode = "k" })
		}
		
		function Coordinator.onPlaybackReset(p1, p2)
			-- upvalues: self (copy), Coordinator (copy)
			self:_resetPairedPlayback(Coordinator, p1, p2)
		end
	end
end

function Module._hasUsableViewportBounds(p1): boolean
	return if p1.viewPortBounds then p1.viewPortBounds.min.X < p1.viewPortBounds.max.X and p1.viewPortBounds.min.Y < p1.viewPortBounds.max.Y else false
end

function Module:_getWinnerLineY(ViewPortBounds)
	-- upvalues: FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx (copy)
	local ElectionOptions = self.electionOptions
	local GetWinnerLineOffsetPx = if ElectionOptions then ElectionOptions.getWinnerLineOffsetPx else nil
	local Current = if self.feedScopeRef then self.feedScopeRef.current else nil
	
	return ViewPortBounds.min.Y + ((if GetWinnerLineOffsetPx and Current then GetWinnerLineOffsetPx(ViewPortBounds, Current) else nil) or FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx)
end

function Module:_getVisibilityBounds(ViewPortBounds)
	local ElectionOptions = self.electionOptions
	local GetVisibleTopY = if ElectionOptions then ElectionOptions.getVisibleTopY else nil
	local Y = if GetVisibleTopY then GetVisibleTopY() else nil
	
	return if Y == nil then ViewPortBounds else {
		min = Vector2.new(ViewPortBounds.min.X, Y),
		max = ViewPortBounds.max
	}
end

function Module:_maybeScheduleInitialWinnerUpdate()
	if self.getWinnerState(false).instance ~= nil or self.isScrolling then return end
	if self:_hasUsableViewportBounds() then
		self:scheduleUpdateWinner("Y", nil, true)
	end
end

function Module:onCandidateRegistered(Object)
	-- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (copy), FFlagLuaAppOneByTwoHoverIdleAutoplay (copy), FFlagLuaAppVideoAutoplayFeedElection (copy)
	if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback and self:_consumeAdsHandoff(Object) then return end
	local Current = if self.feedScopeRef then self.feedScopeRef.current else nil
	
	if not Current or not Object:IsDescendantOf(Current) then return end
	if self.isScrolling then return end
	if not self:_hasUsableViewportBounds() then return end
	if FFlagLuaAppOneByTwoHoverIdleAutoplay and self:isUserIntentWithSelectiveAutoplay() then
		self:scheduleUpdateWinner("Y", nil, false)
		
		return
	end
	if self.coordinator.playingVideoKey ~= nil then return end
	if not FFlagLuaAppVideoAutoplayFeedElection then
		self:scheduleUpdateWinner("Y", nil, true)
		
		return
	end
	if self.getWinnerState(false).instance == nil then
		self:_maybeScheduleInitialWinnerUpdate()
		
		return
	end
	if self.pendingUpdateTask == nil then
		self.pendingUpdateTask = task.defer(function()
			-- upvalues: self (copy)
			self.pendingUpdateTask = nil
			
			if self.isScrolling then return end
			if self.coordinator.playingVideoKey == nil then
				self:_updateWinner("Y", nil, true)
			end
		end)
	end
end

function Module:forceScheduleInitialWinnerUpdate()
	self:_cancelPendingUpdate()
	self:scheduleUpdateWinner("Y", nil, true)
end

function Module:setViewPortBounds(ViewPortBounds)
	-- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (copy), VideoEndReason (copy), FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (copy)
	self.viewPortBounds = ViewPortBounds
	self:_maybeScheduleInitialWinnerUpdate()
	local WinnerState = self.getWinnerState(false)
	local WinnerStateInstance = WinnerState.instance
	
	if WinnerStateInstance ~= nil and not self.isScrolling and self:_hasUsableViewportBounds() then
		self:_cancelPendingUpdate()
		local v1 = nil
		local Y = nil
		
		if FFlagLuaAppOneByTwoHoverIdleAutoplay and self:isUserIntentWithSelectiveAutoplay() then
			Y, v59 = self:_selectUserIntentOrAutoplayWinner("Y", nil)
		else
			Y = self:_selectWinner("Y", nil)
		end
		local ShouldUseDwell = WinnerState.shouldUseDwell
		
		if Y ~= WinnerStateInstance then
			self.coordinator:reset(VideoEndReason.ViewportResized)
			ShouldUseDwell = true
		end
		self.setWinnerState({
			instance = Y,
			shouldUseDwell = ShouldUseDwell,
			isUserIntentWinner = if FFlagLuaAppOneByTwoHoverIdleAutoplay and self:isUserIntentWithSelectiveAutoplay() then v1 else nil
		})
	end
	if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
		self:_refreshAdsWinnerForViewportChange()
	end
end

function Module:setWinnerLineOffsetFromTopBarPx(WinnerLineOffsetFromTopBarPx)
	-- upvalues: FFlagLuaAppSduiSearchResultsVideoPreview (copy)
	if not FFlagLuaAppSduiSearchResultsVideoPreview then
		self.winnerLineOffsetFromTopBarPx = WinnerLineOffsetFromTopBarPx
	end
end

function Module:setPaused(IsPaused)
	-- upvalues: FFlagLuaAppVideoAutoplayPause (copy), VideoEndReason (copy)
	if not FFlagLuaAppVideoAutoplayPause then return end
	if IsPaused == self.isPaused then return end
	self.isPaused = IsPaused
	
	if IsPaused then
		self:reset(VideoEndReason.ExitViewport)
	else
		self:forceScheduleInitialWinnerUpdate()
	end
end

function Module:setSuppressDetectorsDuringScroll(SuppressDetectorsDuringScroll)
	self.suppressDetectorsDuringScroll = SuppressDetectorsDuringScroll
end

function Module:setFeedScopeRef(FeedScopeRef)
	self.feedScopeRef = FeedScopeRef
	self:_maybeScheduleInitialWinnerUpdate()
end

function Module:_cancelPendingUpdate()
	if self.pendingUpdateTask ~= nil then
		task.cancel(self.pendingUpdateTask)
		self.pendingUpdateTask = nil
	end
end

function Module:_cancelPendingAdsUpdate()
	if self.pendingAdsUpdateTask ~= nil then
		task.cancel(self.pendingAdsUpdateTask)
		self.pendingAdsUpdateTask = nil
	end
end

function Module:_deferApplyAdsWinner()
	-- upvalues: VideoEndReason (copy)
	self:_cancelPendingAdsUpdate()
	self.pendingAdsUpdateTask = task.defer(function()
		-- upvalues: self (copy), VideoEndReason (upval)
		self.pendingAdsUpdateTask = nil
		
		if not self.isScrolling and self.adsPlaybackCoordinatorInfo then
			self:_applyAdsWinner(true, VideoEndReason.ExitViewport)
		end
	end)
end

function Module:_cancelScrollUpdate()
	if self.scrollUpdateTask ~= nil then
		task.cancel(self.scrollUpdateTask)
		self.scrollUpdateTask = nil
	end
end

function Module:_scheduleScrollUpdate()
	-- upvalues: LuaAppVideoAutoplayScrollUpdateIntervalMs (copy)
	if self.scrollUpdateTask == nil and self.isScrolling and self:isUserIntentWithSelectiveAutoplay() then
		self.scrollUpdateTask = task.delay(LuaAppVideoAutoplayScrollUpdateIntervalMs / 1000, function()
			-- upvalues: self (copy)
			self.scrollUpdateTask = nil
			
			if self.isScrolling then
				self:_updateWinner("Y", nil, false)
			end
		end)
	end
end

function Module:onScrollStart()
	-- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (copy), FFlagLuaAppTileVideoKeepPlayingOnScroll (copy), FFlagLuaAppSuppressVideoDetectorDuringScroll (copy), FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (copy), VideoEndReason (copy), FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (copy), FFlagLuaAppSuppressOneByTwoVideoDetectorDuringScroll (copy)
	self:_cancelPendingUpdate()
	self.isScrolling = true
	
	if FFlagLuaAppOneByTwoHoverIdleAutoplay and self:isUserIntentWithSelectiveAutoplay() then return end
	if not FFlagLuaAppTileVideoKeepPlayingOnScroll and (not FFlagLuaAppSuppressVideoDetectorDuringScroll and not FFlagLuaAppSduiSuppressVideoDetectorDuringScroll or not self.suppressDetectorsDuringScroll) then
		self.coordinator:reset(VideoEndReason.ScrollStart)
		self.setWinnerState({ instance = nil, shouldUseDwell = false })
		
		if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
			self:_resetAdsPlayback(VideoEndReason.ScrollStart)
		end
	elseif (FFlagLuaAppSuppressVideoDetectorDuringScroll or FFlagLuaAppSduiSuppressVideoDetectorDuringScroll) and self.suppressDetectorsDuringScroll then
		self.coordinator:cancelPendingDwells()
		local AdsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo
		
		if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback and FFlagLuaAppSuppressOneByTwoVideoDetectorDuringScroll and AdsPlaybackCoordinatorInfo then
			AdsPlaybackCoordinatorInfo.coordinator:cancelPendingDwells()
		end
	end
end

function Module:onScrollSettled(p1, _, p2)
	-- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (copy), FFlagLuaAppTileVideoKeepPlayingOnScroll (copy), FFlagLuaAppSuppressVideoDetectorDuringScroll (copy), FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (copy), VideoEndReason (copy), FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (copy)
	self:_cancelPendingUpdate()
	self.isScrolling = false
	
	if FFlagLuaAppOneByTwoHoverIdleAutoplay then
		self:_cancelScrollUpdate()
	end
	if FFlagLuaAppOneByTwoHoverIdleAutoplay and self:isUserIntentWithSelectiveAutoplay() then
		self:_updateWinner(p1, p2, false)
		
		return
	end
	if FFlagLuaAppTileVideoKeepPlayingOnScroll or (FFlagLuaAppSuppressVideoDetectorDuringScroll or FFlagLuaAppSduiSuppressVideoDetectorDuringScroll) and self.suppressDetectorsDuringScroll then
		local _Instance = self.getWinnerState(false).instance
		local SelectWinnerResult = self:_selectWinner(p1, p2)
		
		if (FFlagLuaAppSuppressVideoDetectorDuringScroll or FFlagLuaAppSduiSuppressVideoDetectorDuringScroll) and self.suppressDetectorsDuringScroll and SelectWinnerResult == nil and _Instance ~= nil then
			self.pendingUpdateTask = task.defer(function()
				-- upvalues: self (copy), p1 (copy), p2 (copy), VideoEndReason (upval), FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (upval)
				self.pendingUpdateTask = nil
				
				if self.isScrolling then return end
				local SelectWinnerResult = self:_selectWinner(p1, p2)
				local _Instance = self.getWinnerState(false).instance
				
				if SelectWinnerResult ~= _Instance and _Instance ~= nil then
					self.coordinator:reset(VideoEndReason.ScrollSettled)
				end
				self.setWinnerState({ shouldUseDwell = false, instance = SelectWinnerResult })
				
				if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
					self:_applyAdsWinner(false, VideoEndReason.ScrollSettled)
				end
			end)
			
			return
		end
		if _Instance ~= SelectWinnerResult and _Instance ~= nil then
			self.coordinator:reset(VideoEndReason.ScrollSettled)
		end
		self.setWinnerState({ shouldUseDwell = false, instance = SelectWinnerResult })
		
		if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
			self:_applyAdsWinner(false, VideoEndReason.ScrollSettled)
		end
	else
		self:_updateWinner(p1, p2, false)
	end
end

function Module:_resetPairedPlayback(Coordinator, ExperienceLaunched, p1)
	-- upvalues: VideoEndReason (copy), FFlagMobileGameJoinCardVideo (copy)
	if self.isResettingPairedPlayback or ExperienceLaunched ~= VideoEndReason.TileClicked and ExperienceLaunched ~= VideoEndReason.ExperienceLaunched and (not FFlagMobileGameJoinCardVideo or ExperienceLaunched ~= VideoEndReason.OverlayTakeover) then return end
	self.isResettingPairedPlayback = true
	self:_cancelPendingUpdate()
	self:_cancelPendingAdsUpdate()
	
	if Coordinator == self.coordinator then
		local AdsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo
		
		if AdsPlaybackCoordinatorInfo then
			AdsPlaybackCoordinatorInfo.coordinator:reset(ExperienceLaunched, nil, p1, nil)
		end
	else
		self.coordinator:reset(ExperienceLaunched, nil, p1, nil)
	end
	self.isResettingPairedPlayback = false
end

function Module:reset(ExitViewport)
	-- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (copy), FFlagLuaAppOneByTwoHoverIdleAutoplay (copy), FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (copy)
	if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
		self:_resetOrganicPlayback(ExitViewport)
		self:_cancelPendingAdsUpdate()
		self:_resetAdsPlayback(ExitViewport)
		
		return
	end
	self:_cancelPendingUpdate()
	
	if FFlagLuaAppOneByTwoHoverIdleAutoplay then
		self:_cancelScrollUpdate()
	end
	self.isScrolling = false
	
	if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
		self.setDetectorsUnmounted(false)
	end
	self.coordinator:reset(ExitViewport)
	self.setWinnerState({
		instance = nil,
		shouldUseDwell = false,
		isUserIntentWinner = (not FFlagLuaAppOneByTwoHoverIdleAutoplay or not self:isUserIntentWithSelectiveAutoplay()) and nil
	})
end

function Module:_resetOrganicPlayback(p1)
	-- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (copy), FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (copy)
	self:_cancelPendingUpdate()
	
	if FFlagLuaAppOneByTwoHoverIdleAutoplay then
		self:_cancelScrollUpdate()
	end
	self.isScrolling = false
	
	if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
		self.setDetectorsUnmounted(false)
	end
	self.coordinator:reset(p1)
	self.setWinnerState({
		instance = nil,
		shouldUseDwell = false,
		isUserIntentWinner = (not FFlagLuaAppOneByTwoHoverIdleAutoplay or not self:isUserIntentWithSelectiveAutoplay()) and nil
	})
end

function Module:resetIfActiveInstance(p1, p2)
	-- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (copy)
	if self.getWinnerState(false).instance == p1 then
		if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
			self:_resetOrganicPlayback(p2)
		else
			self:reset(p2)
		end
		self:_maybeScheduleInitialWinnerUpdate()
	elseif FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
		local AdsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo
		
		if AdsPlaybackCoordinatorInfo and AdsPlaybackCoordinatorInfo.getWinnerState(false).instance == p1 then
			self:_resetAdsPlayback(p2)
			
			if not self.isScrolling and self:_hasUsableViewportBounds() then
				self:_deferApplyAdsWinner()
			end
		end
	end
end

function Module:onAdsCandidateRegistered(Object)
	if not self.adsPlaybackCoordinatorInfo then return end
	local Current = if self.feedScopeRef then self.feedScopeRef.current else nil
	
	if not Current or not Object:IsDescendantOf(Current) then return end
	if not self.isScrolling and self:_hasUsableViewportBounds() then
		self:_deferApplyAdsWinner()
	end
end

function Module:scheduleUpdateWinner(p1, p2, ShouldUseDwell)
	if self.pendingUpdateTask == nil then
		self.pendingUpdateTask = task.defer(function()
			-- upvalues: self (copy), p1 (copy), p2 (copy), ShouldUseDwell (copy)
			self.pendingUpdateTask = nil
			
			if not self.isScrolling then
				self:_updateWinner(p1, p2, ShouldUseDwell)
			end
		end)
	end
end

function Module:_updateWinner(p1, p2, ShouldUseDwell)
	-- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (copy), ViewportAutoplayVideoKeyAttributeModule (copy), CollectionService (copy), UserIntentModeAutoplayCandidateTagModule (copy), VideoEndReason (copy), FFlagLuaAppVideoAutoplayFeedElection (copy), FFlagLuaAppVideoAutoplayElectOnNewCandidateModule (copy), FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (copy)
	if FFlagLuaAppOneByTwoHoverIdleAutoplay and self:isUserIntentWithSelectiveAutoplay() then
		local WinnerState = self.getWinnerState(false)
		local WinnerStateInstance = WinnerState.instance
		local SelectUserIntentOrAutoplayWinnerResult, SelectUserIntentOrAutoplayWinnerResult2 = self:_selectUserIntentOrAutoplayWinner(p1, p2)
		
		if SelectUserIntentOrAutoplayWinnerResult == WinnerStateInstance and SelectUserIntentOrAutoplayWinnerResult2 == WinnerState.isUserIntentWinner then return end
		local PlayingVideoKey = self.coordinator.playingVideoKey
		local Attribute = if SelectUserIntentOrAutoplayWinnerResult then SelectUserIntentOrAutoplayWinnerResult:GetAttribute(ViewportAutoplayVideoKeyAttributeModule) else nil
		local Attribute1 = if WinnerStateInstance then WinnerStateInstance:GetAttribute(ViewportAutoplayVideoKeyAttributeModule) else nil
		
		if PlayingVideoKey ~= nil and Attribute ~= PlayingVideoKey and (SelectUserIntentOrAutoplayWinnerResult2 or Attribute1 == PlayingVideoKey) then
			local HasTag = WinnerStateInstance ~= nil and CollectionService:HasTag(WinnerStateInstance, UserIntentModeAutoplayCandidateTagModule)
			self.coordinator:reset(if SelectUserIntentOrAutoplayWinnerResult2 then VideoEndReason.HoverTakeover elseif WinnerStateInstance and (not HasTag or typeof(Attribute1) == "string" and self.playedVideoKeys[Attribute1]) then VideoEndReason.Unhovered else VideoEndReason.ExitViewport)
		end
		self.setWinnerState({
			shouldUseDwell = false,
			instance = SelectUserIntentOrAutoplayWinnerResult,
			isUserIntentWinner = SelectUserIntentOrAutoplayWinnerResult2
		})
	elseif FFlagLuaAppVideoAutoplayFeedElection then
		local _Instance = self.getWinnerState(false).instance
		local SelectWinnerResult = self:_selectWinner(p1, p2)
		
		if (self.electOnNewCandidate or FFlagLuaAppVideoAutoplayElectOnNewCandidateModule) and (_Instance ~= nil and SelectWinnerResult ~= _Instance) then
			self.coordinator:reset(VideoEndReason.ExitViewport)
		end
		self.setWinnerState({
			instance = SelectWinnerResult,
			shouldUseDwell = ShouldUseDwell
		})
		
		if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
			self:_applyAdsWinner(ShouldUseDwell, VideoEndReason.ExitViewport)
		end
	else
		self.setWinnerState({
			instance = self:_selectWinner(p1, p2),
			shouldUseDwell = ShouldUseDwell
		})
		
		if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
			self:_applyAdsWinner(ShouldUseDwell, VideoEndReason.ExitViewport)
		end
	end
end

function Module:_resetAdsPlayback(ScrollStart)
	local AdsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo
	
	if AdsPlaybackCoordinatorInfo then
		AdsPlaybackCoordinatorInfo.coordinator:reset(ScrollStart)
		AdsPlaybackCoordinatorInfo.setWinnerState({ instance = nil, shouldUseDwell = false })
	end
end

function Module:_refreshAdsWinnerForViewportChange()
	-- upvalues: VideoEndReason (copy)
	local AdsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo
	
	if not AdsPlaybackCoordinatorInfo or self.isScrolling or not self:_hasUsableViewportBounds() then return end
	local WinnerState = AdsPlaybackCoordinatorInfo.getWinnerState(false)
	local SelectAdsWinnerResult = self:_selectAdsWinner()
	local ShouldUseDwell = WinnerState.shouldUseDwell
	
	if SelectAdsWinnerResult ~= WinnerState.instance and WinnerState.instance ~= nil then
		AdsPlaybackCoordinatorInfo.coordinator:reset(VideoEndReason.ViewportResized)
		ShouldUseDwell = true
	end
	AdsPlaybackCoordinatorInfo.setWinnerState({
		instance = SelectAdsWinnerResult,
		shouldUseDwell = ShouldUseDwell
	})
end

function Module:_applyAdsWinner(ShouldUseDwell, ExitViewport)
	local AdsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo
	
	if not AdsPlaybackCoordinatorInfo then return end
	local _Instance = AdsPlaybackCoordinatorInfo.getWinnerState(false).instance
	local SelectAdsWinnerResult = self:_selectAdsWinner()
	
	if SelectAdsWinnerResult ~= _Instance and _Instance ~= nil then
		AdsPlaybackCoordinatorInfo.coordinator:reset(ExitViewport)
	end
	AdsPlaybackCoordinatorInfo.setWinnerState({
		instance = SelectAdsWinnerResult,
		shouldUseDwell = ShouldUseDwell
	})
end

function Module:_selectAdsWinner()
	-- upvalues: FFlagLuaAppVideoAutoplayPause (copy), FFlagLuaAppSduiSearchResultsVideoPreview (copy), CollectionService (copy), GetIsInstanceVisibleModule (copy), FIntLuaAppOneByTwoTileVideoVisiblePercent (copy), ReadingOrderPositionModule (copy), reportCandidateOverlap (copy)
	local AdsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo
	local ViewPortBounds = self.viewPortBounds
	local Current = if self.feedScopeRef then self.feedScopeRef.current else nil
	
	if not AdsPlaybackCoordinatorInfo or not ViewPortBounds or not Current or FFlagLuaAppVideoAutoplayPause and self.isPaused then
		return nil
	end
	local WinnerLineY = if FFlagLuaAppSduiSearchResultsVideoPreview then self:_getWinnerLineY(ViewPortBounds) else ViewPortBounds.min.Y + self.winnerLineOffsetFromTopBarPx
	local Largest = math.max(ViewPortBounds.max.X - ViewPortBounds.min.X, 1)
	local v1 = nil
	local BestabsoluteWinnerLineY = math.huge
	local X = math.huge
	local Flag = false
	
	for _, Frame in CollectionService:GetTagged(AdsPlaybackCoordinatorInfo.candidateTag) do
		if Frame:IsA("GuiObject") and Frame:IsDescendantOf(Current) and GetIsInstanceVisibleModule(Frame, if FFlagLuaAppSduiSearchResultsVideoPreview then self:_getVisibilityBounds(ViewPortBounds) else ViewPortBounds, FIntLuaAppOneByTwoTileVideoVisiblePercent) then
			local X1 = Frame.AbsolutePosition.X
			local AbsoluteWinnerLineY = math.abs((if FFlagLuaAppSduiSearchResultsVideoPreview then ReadingOrderPositionModule.get(Frame.AbsolutePosition.Y, X1, Frame.AbsoluteSize.Y, Largest) else Frame.AbsolutePosition.Y + X1 / Largest * Frame.AbsoluteSize.Y) - WinnerLineY)
			local Flag1 = false
			
			if AbsoluteWinnerLineY < BestabsoluteWinnerLineY then
				Flag1 = true
			elseif AbsoluteWinnerLineY == BestabsoluteWinnerLineY and X1 < X then
				Flag1 = true
			elseif AbsoluteWinnerLineY == BestabsoluteWinnerLineY and X1 == X and not Flag and v1 then
				Flag = true
				reportCandidateOverlap(v1, Frame, X1)
			end
			if Flag1 then
				BestabsoluteWinnerLineY = AbsoluteWinnerLineY
				X = X1
				v1 = Frame
			end
		end
	end
	return v1
end

function Module:_selectUserIntentOrAutoplayWinner(p1, p2)
	-- upvalues: FFlagLuaAppVideoAutoplayPause (copy), UserIntentModeAutoplayCandidateTagModule (copy)
	if FFlagLuaAppVideoAutoplayPause and self.isPaused then
		return nil, false
	end
	local SelectUserIntentWinnerResult = self:_selectUserIntentWinner()
	
	if SelectUserIntentWinnerResult then
		return SelectUserIntentWinnerResult, true
	end
	local PlayingVideoKey = self.coordinator.playingVideoKey
	
	if PlayingVideoKey ~= nil then
		return self:_selectCurrentIdleWinner(PlayingVideoKey), false
	elseif self.isScrolling then
		return nil, false
	else
		return self:_selectWinner(p1, p2, UserIntentModeAutoplayCandidateTagModule, true), false
	end
end

function Module:_selectUserIntentWinner()
	-- upvalues: CollectionService (copy), ViewportAutoplayCandidateTagModule (copy)
	local CurrentUserIntentCandidate = self.currentUserIntentCandidate
	local Current = if self.feedScopeRef then self.feedScopeRef.current else nil
	
	return if CurrentUserIntentCandidate == nil or Current == nil or not CurrentUserIntentCandidate:IsDescendantOf(Current) or not CollectionService:HasTag(CurrentUserIntentCandidate, ViewportAutoplayCandidateTagModule) then nil else CurrentUserIntentCandidate
end

function Module:_selectCurrentIdleWinner(PlayingVideoKey)
	-- upvalues: CollectionService (copy), UserIntentModeAutoplayCandidateTagModule (copy), ViewportAutoplayVideoKeyAttributeModule (copy), GetTileRowSpanFunction (copy), FIntLuaAppOneByTwoTileVideoVisiblePercent (copy), FIntLuaAppGameTileVideoVisiblePercent (copy), GetIsInstanceVisibleModule (copy), FFlagLuaAppSduiSearchResultsVideoPreview (copy)
	local Current = if self.feedScopeRef then self.feedScopeRef.current else nil
	local ViewPortBounds = self.viewPortBounds
	
	if Current == nil or ViewPortBounds == nil then
		return nil
	end
	for _, Gui in CollectionService:GetTagged(UserIntentModeAutoplayCandidateTagModule) do
		if Gui:IsA("GuiObject") and Gui:GetAttribute(ViewportAutoplayVideoKeyAttributeModule) == PlayingVideoKey and not self.playedVideoKeys[PlayingVideoKey] and Gui:IsDescendantOf(Current) then
			local FIntLuaAppOneByTwoTileVideoVisiblePercent1 = if GetTileRowSpanFunction(Gui) == 2 then FIntLuaAppOneByTwoTileVideoVisiblePercent else FIntLuaAppGameTileVideoVisiblePercent
			
			if GetIsInstanceVisibleModule(Gui, if FFlagLuaAppSduiSearchResultsVideoPreview then self:_getVisibilityBounds(ViewPortBounds) else ViewPortBounds, FIntLuaAppOneByTwoTileVideoVisiblePercent1) then
				return Gui
			end
		end
	end
	return nil
end

function Module:_isCandidateEligibleForSelection(Frame, p1): boolean
	-- upvalues: ViewportAutoplayVideoKeyAttributeModule (copy)
	if p1 then
		local Attribute = Frame:GetAttribute(ViewportAutoplayVideoKeyAttributeModule)
		
		return typeof(Attribute) == "string" and not self.playedVideoKeys[Attribute]
	else
		return true
	end
end

function Module:_selectWinner(p1, p2, UserIntentModeAutoplayCandidateTagModule, p3)
	-- upvalues: FFlagLuaAppVideoAutoplayPause (copy), FFlagLuaAppSduiSearchResultsVideoPreview (copy), LuaAppVideoAutoplayMaxDistanceToWinnerLinePercent (copy), reportCandidateOverlap (copy), CollectionService (copy), FFlagLuaAppOneByTwoHoverIdleAutoplay (copy), ViewportAutoplayCandidateTagModule (copy), ComputeRowAnchorOverridesFunction (copy), GetTileRowSpanFunction (copy), FIntLuaAppOneByTwoTileVideoVisiblePercent (copy), FIntLuaAppGameTileVideoVisiblePercent (copy), GetIsInstanceVisibleModule (copy), FindGridCellFunction (copy), GetTopRowReadingOrderPositionsFunction (copy), ResolveOneByOneHeightFunction (copy), GetReadingOrderPositionsFunction (copy), IsTilePinnedLeftFunction (copy), ReadingOrderPositionModule (copy)
	local ViewPortBounds = self.viewPortBounds
	
	if not ViewPortBounds or FFlagLuaAppVideoAutoplayPause and self.isPaused then
		return nil
	end
	local Current = nil
	
	if p1 == "X" and p2 then
		Current = p2.current
	elseif self.feedScopeRef then
		Current = self.feedScopeRef.current
	end
	if not Current then
		return nil
	end
	local WinnerLineY = if FFlagLuaAppSduiSearchResultsVideoPreview then self:_getWinnerLineY(ViewPortBounds) else ViewPortBounds.min.Y + self.winnerLineOffsetFromTopBarPx
	local Largest = math.max(ViewPortBounds.max.X - ViewPortBounds.min.X, 1)
	local ScaledY = (ViewPortBounds.max.Y - ViewPortBounds.min.Y) * (LuaAppVideoAutoplayMaxDistanceToWinnerLinePercent / 100)
	local Frame = nil
	local Magnitude = math.huge
	local X = math.huge
	local Flag1 = false
	
	local function shouldReplaceByLeftmostX(AbsolutePositionX, Frame1): boolean --[[ Line: 1247 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: X (ref), Flag1 (ref), Frame (ref), reportCandidateOverlap (upval)
		if AbsolutePositionX < X then
			return true
		end
		if AbsolutePositionX == X and not Flag1 and Frame then
			Flag1 = true
			reportCandidateOverlap(Frame, Frame1, AbsolutePositionX)
		end
		return false
	end
	
	local function considerFoldXCandidate(Frame1, X1, p4) --[[ Line: 1257 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: WinnerLineY (copy), Magnitude (ref), X (ref), Frame (ref), Flag1 (ref), reportCandidateOverlap (upval), shouldReplaceByLeftmostX (copy)
		local AbsoluteWinnerLineY = math.abs(p4 - WinnerLineY)
		
		if AbsoluteWinnerLineY < Magnitude then
			Magnitude = AbsoluteWinnerLineY
			X = X1
			Frame = Frame1
			
			return
		end
		if AbsoluteWinnerLineY == Magnitude then
			local ShouldReplaceByLeftmostX: boolean = shouldReplaceByLeftmostX(X1, Frame1)
			if ShouldReplaceByLeftmostX then
				Magnitude = AbsoluteWinnerLineY
				X = X1
				Frame = Frame1
			end
		end
	end
	
	local Tagged = CollectionService:GetTagged(if FFlagLuaAppOneByTwoHoverIdleAutoplay and UserIntentModeAutoplayCandidateTagModule then UserIntentModeAutoplayCandidateTagModule else ViewportAutoplayCandidateTagModule)
	local Guis = {}
	
	for _, Gui in Tagged do
		if Gui:IsA("GuiObject") and Gui:IsDescendantOf(Current) and (not FFlagLuaAppOneByTwoHoverIdleAutoplay or self:_isCandidateEligibleForSelection(Gui, p3)) then
			table.insert(Guis, Gui)
		end
	end
	local RowAnchorOverrides = ComputeRowAnchorOverridesFunction(Guis, Largest)
	
	for _, Frame1 in Tagged do
		if Frame1:IsA("GuiObject") and Frame1:IsDescendantOf(Current) and (not FFlagLuaAppOneByTwoHoverIdleAutoplay or self:_isCandidateEligibleForSelection(Frame1, p3)) then
			local FIntLuaAppOneByTwoTileVideoVisiblePercent1 = if GetTileRowSpanFunction(Frame1) == 2 then FIntLuaAppOneByTwoTileVideoVisiblePercent else FIntLuaAppGameTileVideoVisiblePercent
			
			if GetIsInstanceVisibleModule(Frame1, if FFlagLuaAppSduiSearchResultsVideoPreview then self:_getVisibilityBounds(ViewPortBounds) else ViewPortBounds, FIntLuaAppOneByTwoTileVideoVisiblePercent1) then
				local X1 = Frame1.AbsolutePosition.X
				local TileRowSpan = GetTileRowSpanFunction(Frame1)
				local RowAnchorOverride = RowAnchorOverrides[Frame1]
				local ElectionOptions = self.electionOptions
				local GridCell = if FFlagLuaAppSduiSearchResultsVideoPreview and ElectionOptions and ElectionOptions.scoreWideTilesByTopRow then FindGridCellFunction(Frame1, Current) else nil
				local TopRowReadingOrderPositions = if FFlagLuaAppSduiSearchResultsVideoPreview and GridCell then GetTopRowReadingOrderPositionsFunction(GridCell, Largest) else nil
				
				if TopRowReadingOrderPositions then
					for _, TopRowReadingOrderPosition in TopRowReadingOrderPositions do
						local AbsoluteX = TopRowReadingOrderPosition.absoluteX
						local AbsoluteReadingOrderPosition = math.abs(TopRowReadingOrderPosition.readingOrderPosition - WinnerLineY)
						
						if AbsoluteReadingOrderPosition < Magnitude then
							Magnitude = AbsoluteReadingOrderPosition
							X = AbsoluteX
							Frame = Frame1
						elseif AbsoluteReadingOrderPosition == Magnitude then
							local ShouldReplaceByLeftmostX: boolean = shouldReplaceByLeftmostX(AbsoluteX, Frame1)
							if ShouldReplaceByLeftmostX then
								Magnitude = AbsoluteReadingOrderPosition
								X = AbsoluteX
								Frame = Frame1
							end
						end
					end
				elseif TileRowSpan == 2 then
					local ReadingOrderPositions = GetReadingOrderPositionsFunction(Frame1, X1, Largest, TileRowSpan, (ResolveOneByOneHeightFunction(Frame1, TileRowSpan)))
					
					if RowAnchorOverride ~= nil then
						ReadingOrderPositions[if IsTilePinnedLeftFunction(Frame1) then 1 else TileRowSpan] = RowAnchorOverride
					end
					for _, Value in ReadingOrderPositions do
						local AbsoluteWinnerLineY = math.abs(Value - WinnerLineY)
						
						if AbsoluteWinnerLineY < Magnitude then
							Magnitude = AbsoluteWinnerLineY
							X = X1
							Frame = Frame1
						elseif AbsoluteWinnerLineY == Magnitude then
							local Flag2 = nil
							if X1 < X then
								Flag2 = true
							else
								if X1 == X and (not Flag1 and Frame) then
									Flag1 = true
									reportCandidateOverlap(Frame, Frame1, X1)
								end
								Flag2 = false
							end
							if Flag2 then
								Magnitude = AbsoluteWinnerLineY
								X = X1
								Frame = Frame1
							end
						end
					end
				elseif RowAnchorOverride == nil then
					local AbsoluteWinnerLineY = math.abs((if FFlagLuaAppSduiSearchResultsVideoPreview then ReadingOrderPositionModule.get(Frame1.AbsolutePosition.Y, X1, Frame1.AbsoluteSize.Y, Largest) else Frame1.AbsolutePosition.Y + X1 / Largest * Frame1.AbsoluteSize.Y) - WinnerLineY)
					
					if AbsoluteWinnerLineY < Magnitude then
						Magnitude = AbsoluteWinnerLineY
						X = X1
						Frame = Frame1
					elseif AbsoluteWinnerLineY == Magnitude then
						local Flag = nil
						if X1 < X then
							Flag = true
						else
							if X1 == X and (not Flag1 and Frame) then
								Flag1 = true
								reportCandidateOverlap(Frame, Frame1, X1)
							end
							Flag = false
						end
						if Flag then
							Magnitude = AbsoluteWinnerLineY
							X = X1
							Frame = Frame1
						end
					end
				else
					considerFoldXCandidate(Frame1, X1, RowAnchorOverride)
				end
			end
		end
	end
	return if ScaledY < Magnitude then nil else Frame
end

return Module