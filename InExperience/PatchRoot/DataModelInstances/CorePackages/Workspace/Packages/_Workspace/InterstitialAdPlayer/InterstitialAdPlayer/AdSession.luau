-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 27.2ms ]]

local Parent = script.Parent
local _ = require(Parent.types)
local FFlagLuaAppInterstitialAdViewableFrameCapModule = require(Parent.Flags.FFlagLuaAppInterstitialAdViewableFrameCap)
local FFlagLuaAppInterstitialAdPlusUpsellModule = require(Parent.Flags.FFlagLuaAppInterstitialAdPlusUpsell)
local LuaAppInterstitialAdPlusUpsellChipSeconds = game:DefineFastInt("LuaAppInterstitialAdPlusUpsellChipSeconds", 5)
local FFlagLuaAppInterstitialAdEndCardModule = require(Parent.Flags.FFlagLuaAppInterstitialAdEndCard)
local FFlagLuaAppInterstitialAdEndCardImageModule = require(Parent.Flags.FFlagLuaAppInterstitialAdEndCardImage)
local FFlagLuaAppInterstitialAdPlayerR1Module = require(Parent.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdPlayerR5Module = require(Parent.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local FFlagLuaAppInterstitialAdPlayerEventsModule = require(Parent.Flags.FFlagLuaAppInterstitialAdPlayerEvents)
local LuaAppInterstitialAdEndCardAutoJoinSeconds = game:DefineFastInt("LuaAppInterstitialAdEndCardAutoJoinSeconds", 5)
local LuaAppInterstitialAdBackButtonSeconds = game:DefineFastInt("LuaAppInterstitialAdBackButtonSeconds", 3)
local LuaAppInterstitialAdStartControlsSeconds = game:DefineFastInt("LuaAppInterstitialAdStartControlsSeconds", 2)
local Frozen = table.freeze({
	Completed = "Completed",
	Skipped = "Skipped",
	Failed = "Failed",
	Cancelled = "Cancelled",
	Subscribed = if FFlagLuaAppInterstitialAdPlusUpsellModule then "Subscribed" else nil
})
local Frozen1 = table.freeze({
	LoadFailed = 401,
	LoadTimeout = 402,
	RenderTimeout = 405,
	PlaybackFailed = 400
})
local Data = {
	WhyThisAd = true,
	ReportAd = true,
	Browser = true,
	PlusUpsell = if FFlagLuaAppInterstitialAdPlusUpsellModule then true else nil
}
local Video_progresses = { 25, 50, 75 }
local Module = {}
Module.__index = Module
Module.Result = Frozen
Module.StartTimeoutSeconds = 8
Module.StallTimeoutSeconds = game:DefineFastInt("LuaAppInterstitialAdStallTimeoutMs", 8000) / 1000
Module.MaxFrameSeconds = 1
Module.JoiningServerSeconds = 3
Module.JoiningServerAfterResumeSeconds = 3
Module.ViewableSeconds = 2
Module.MaxViewableFrameSeconds = 0.2
Module.EnterFadeSeconds = 0.6
Module.BackButtonSeconds = if FFlagLuaAppInterstitialAdPlayerR5Module then LuaAppInterstitialAdStartControlsSeconds else LuaAppInterstitialAdBackButtonSeconds
Module.PlusUpsellChipSeconds = LuaAppInterstitialAdPlusUpsellChipSeconds
Module.EndCardSeconds = LuaAppInterstitialAdEndCardAutoJoinSeconds
Module.EndCardBrowserReopenSeconds = 1
Module.PlusGrantWaitSeconds = if FFlagLuaAppInterstitialAdPlayerR1Module then 10 else nil
Module.MaxCarriedAdvanceSeconds = 0.1

function Module.new(Config)
	-- upvalues: Module (copy), FFlagLuaAppInterstitialAdPlusUpsellModule (copy), FFlagLuaAppInterstitialAdEndCardModule (copy)
	return (setmetatable({
		config = Config,
		phase = "Loading",
		result = nil,
		loaded = false,
		shown = false,
		endedBeforeShown = false,
		position = 0,
		length = 0,
		carriedAdvance = 0,
		watchedSeconds = 0,
		loadingSeconds = 0,
		stalledSeconds = 0,
		userPaused = false,
		overlay = nil,
		muted = false,
		backgrounded = false,
		toggleCount = 0,
		joiningServerUntil = Config.joiningServerSeconds or Module.JoiningServerSeconds,
		playSeconds = 0,
		audibleSeconds = 0,
		viewableRun = 0,
		viewableSent = false,
		quartilesSent = {},
		completeSent = false,
		backgroundCount = 0,
		backgroundSeconds = 0,
		backgroundedAtMs = nil,
		returnedAtMs = nil,
		clock = 0,
		loadedAt = nil,
		audioLevel = 0,
		maxAudioLevel = 0,
		audibleInViewSeconds = 0,
		fullScreenSeconds = 0,
		enterFade = nil,
		readySent = false,
		offersPlusUpsell = not FFlagLuaAppInterstitialAdPlusUpsellModule and nil,
		endCardSeconds = if FFlagLuaAppInterstitialAdEndCardModule then 0 else nil,
		showedEndCard = not FFlagLuaAppInterstitialAdEndCardModule and nil,
		browserOpenedAt = nil,
		endCardShownSeconds = if FFlagLuaAppInterstitialAdEndCardModule then 0 else nil,
		plusGrantAwaitedSince = nil,
		closeReason = nil
	}, Module))
end

local function ms(ViewableRun: number): number --[[ Line: 307 | Recovered 11 calls inlined by the compiler ]]
	return (math.round(ViewableRun * 1000))
end

function Module:isActive(): boolean
	return self.phase == "Loading" or self.phase == "Playing"
end

local function isCovered(p1) --[[ Line: 316 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: Data (copy)
	return p1.backgrounded or p1.overlay ~= nil and Data[p1.overlay] == true
end

function Module:isHeld()
	-- upvalues: Data (copy), isCovered (copy)
	return self.userPaused or isCovered(self)
end

local function hasClickThrough(p1): boolean --[[ Line: 326 | Recovered 6 calls inlined by the compiler ]]
	local ClickThroughUrl: string = p1.config.clickThroughUrl
	
	return ClickThroughUrl ~= nil and (string.match(ClickThroughUrl, "^https://") ~= nil and (string.find(ClickThroughUrl, "[<>]") == nil and #ClickThroughUrl <= 4096))
end

local function showsEndCardAfterVideo(p1): boolean --[[ Line: 336 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagLuaAppInterstitialAdEndCardModule (copy), hasClickThrough (copy)
	local FFlagLuaAppInterstitialAdEndCardModule1: boolean = FFlagLuaAppInterstitialAdEndCardModule
	
	if FFlagLuaAppInterstitialAdEndCardModule1 then
		FFlagLuaAppInterstitialAdEndCardModule1 = hasClickThrough(p1)
	end
	return FFlagLuaAppInterstitialAdEndCardModule1
end

local function progressPercent(p1): number --[[ Line: 340 | Recovered 3 calls inlined by the compiler ]]
	return if p1.length <= 0 then 0 else math.clamp(p1.position / p1.length * 100, 0, 100)
end

local function measure(p1, ImmersiveAdVideoProgressInfo)
	-- upvalues: progressPercent (copy), ms (copy)
	local Fields = {
		video_progress = progressPercent(p1),
		video_length_ms = ms(p1.length),
		video_cumulative_playtime_ms = ms(p1.playSeconds),
		cumulative_audio_playback_duration_ms = ms(p1.audibleSeconds),
		background_count = p1.backgroundCount,
		cumulative_background_duration_ms = ms(p1.backgroundSeconds),
		max_audio_level = p1.maxAudioLevel,
		cumulative_ad_full_screen_duration_ms = ms(p1.fullScreenSeconds),
		dwell_duration_ms = if p1.loadedAt then ms(p1.clock - p1.loadedAt) else 0
	}
	local Fields1 = ImmersiveAdVideoProgressInfo.fields
	
	if Fields1 then
		for i, Value in Fields1 do
			Fields[i] = Value
		end
	end
	return {
		kind = "Measure",
		event = {
			name = ImmersiveAdVideoProgressInfo.name,
			fields = Fields
		}
	}
end

local function resumed(p2) --[[ Line: 444 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: Module (copy)
	p2.joiningServerUntil = p2.watchedSeconds + Module.JoiningServerAfterResumeSeconds
end

local function unload(p2, Unload_reason)
	-- upvalues: measure (copy), ms (copy)
	local MsResult: number = ms(if p2.length > 0 then math.min(p2.playSeconds, p2.length) else p2.playSeconds)
	
	return (measure(p2, {
		name = "ImmersiveAdUnload",
		fields = {
			is_viewability_measurable = true,
			unload_reason = Unload_reason,
			video_cumulative_playtime_ms = MsResult,
			cumulative_50_percent_in_view_duration_ms = MsResult
		}
	}))
end

local function finish(p2, Failed, Unload_reason, List)
	-- upvalues: FFlagLuaAppInterstitialAdPlayerEventsModule (copy), Frozen (copy), FFlagLuaAppInterstitialAdPlusUpsellModule (copy), FFlagLuaAppInterstitialAdEndCardModule (copy), unload (copy), measure (copy), ms (copy)
	if p2.result ~= nil then
		return {}
	end
	p2.result = Failed
	
	if FFlagLuaAppInterstitialAdPlayerEventsModule and p2.closeReason == nil then
		p2.closeReason = Unload_reason
	end
	p2.phase = if Failed == Frozen.Cancelled then "Finished" else "Entering"
	local List1 = {}
	
	if p2.overlay == "Browser" then
		table.insert(List1, { kind = "CloseBrowser" })
	end
	if FFlagLuaAppInterstitialAdPlusUpsellModule and p2.overlay == "PlusUpsell" then
		table.insert(List1, { kind = "ClosePlusUpsell" })
	end
	p2.overlay = nil
	p2.userPaused = false
	
	if List then
		for _, Value in List do
			table.insert(List1, Value)
		end
	end
	if FFlagLuaAppInterstitialAdEndCardModule then
		if p2.loaded and Unload_reason ~= nil then
			table.insert(List1, (unload(p2, Unload_reason)))
		end
	elseif p2.loaded then
		local MsResult: number = ms(if p2.length > 0 then math.min(p2.playSeconds, p2.length) else p2.playSeconds)
		table.insert(List1, (measure(p2, {
			name = "ImmersiveAdUnload",
			fields = {
				is_viewability_measurable = true,
				unload_reason = Unload_reason,
				video_cumulative_playtime_ms = MsResult,
				cumulative_50_percent_in_view_duration_ms = MsResult
			}
		})))
	end
	table.insert(List1, {
		kind = "Result",
		result = Failed,
		watchedSeconds = p2.watchedSeconds
	})
	
	return List1
end

local function closeEndCard(p3, Completed, CloseReason)
	-- upvalues: FFlagLuaAppInterstitialAdPlayerEventsModule (copy), finish (copy), measure (copy)
	if FFlagLuaAppInterstitialAdPlayerEventsModule and p3.result == nil then
		p3.closeReason = CloseReason
	end
	return (finish(p3, Completed, nil, {
		(measure(p3, {
			name = "ImmersiveAdEndCardClose",
			fields = { end_card_close_reason = CloseReason }
		}))
	}))
end

local function errorEvent(p3, Error_stage, PlaybackFailed, Error_message)
	-- upvalues: measure (copy)
	return (measure(p3, {
		name = "ImmersiveAdVideoGenericError",
		fields = {
			error_stage = Error_stage,
			error_code = PlaybackFailed,
			error_message = Error_message
		}
	}))
end

function Module:videoLoaded()
	-- upvalues: measure (copy)
	if self.phase == "Loading" and not self.loaded then
		self.loaded = true
		self.loadedAt = self.clock
		
		return { (measure(self, { name = "ImmersiveAdLoad" })) }
	else
		return {}
	end
end

local function completion(p3)
	-- upvalues: measure (copy), ms (copy)
	return (measure(p3, {
		name = "ImmersiveAdVideoProgress",
		fields = {
			video_progress = 100,
			average_percent_seen_pre_event = 100,
			quartile_4_audible = p3.audioLevel,
			cumulative_100_percent_audible_time_ms = ms(p3.audibleInViewSeconds)
		}
	}))
end

local function reportProgress(p3, List)
	-- upvalues: Video_progresses (copy), measure (copy), completion (copy), progressPercent (copy)
	local ProgressPercentResult: number = progressPercent(p3)
	
	for _, VideoProgress in Video_progresses do
		if VideoProgress <= ProgressPercentResult and not p3.quartilesSent[VideoProgress] then
			p3.quartilesSent[VideoProgress] = true
			table.insert(List, (measure(p3, {
				name = "ImmersiveAdVideoProgress",
				fields = {
					average_percent_seen_pre_event = 100,
					video_progress = VideoProgress
				}
			})))
		end
	end
	if ProgressPercentResult >= 99 and not p3.completeSent then
		p3.completeSent = true
		table.insert(List, (completion(p3)))
	end
end

local function advancePlaying(p4, p5, Smallest, Smallest1: number, IsPositionBelow, List)
	-- upvalues: Data (copy), reportProgress (copy), FFlagLuaAppInterstitialAdViewableFrameCapModule (copy), Module (copy), measure (copy), isCovered (copy), ms (copy)
	p4.watchedSeconds = math.max(p4.watchedSeconds, p5.position)
	local Inverted = not p4:isHeld()
	local Inverted1 = not isCovered(p4)
	local IsAudioLevelAbove: boolean = Inverted and p5.audioLevel > 0
	
	if Inverted then
		p4.playSeconds += Smallest1
		p4.maxAudioLevel = math.max(p4.maxAudioLevel, p5.audioLevel)
	end
	if IsAudioLevelAbove then
		p4.audibleSeconds += Smallest1
		
		if Inverted1 then
			p4.audibleInViewSeconds += Smallest1
		end
	end
	if Inverted1 then
		p4.fullScreenSeconds += Smallest
	end
	reportProgress(p4, List)
	
	if Inverted and Inverted1 and IsPositionBelow then
		if FFlagLuaAppInterstitialAdViewableFrameCapModule then
			p4.viewableRun += math.min(Smallest1, Module.MaxViewableFrameSeconds)
		else
			p4.viewableRun += Smallest1
		end
	else
		p4.viewableRun = 0
	end
	if not p4.viewableSent and Module.ViewableSeconds <= p4.viewableRun then
		p4.viewableSent = true
		table.insert(List, (measure(p4, {
			name = "ImmersiveAdViewableImpression",
			fields = {
				average_percent_seen = 100,
				is_viewability_measurable = true,
				max_50_percent_in_view_duration_ms = ms(p4.viewableRun),
				impression_start_timestamp_ms = p5.nowMs - ms(p4.viewableRun),
				impression_end_timestamp_ms = p5.nowMs
			}
		})))
	end
end

function Module:advance(p4)
	-- upvalues: Module (copy), FFlagLuaAppInterstitialAdEndCardModule (copy), FFlagLuaAppInterstitialAdPlayerR1Module (copy), Data (copy), closeEndCard (copy), Frozen (copy), measure (copy), errorEvent (copy), Frozen1 (copy), finish (copy), advancePlaying (copy), isCovered (copy)
	local List = {}
	
	if self.phase == "Entering" then
		if self.enterFade == nil then
			self.enterFade = 0
		else
			self.enterFade = math.min(Module.EnterFadeSeconds, self.enterFade + p4.dt)
		end
		if not self.readySent and Module.EnterFadeSeconds <= self.enterFade then
			self.readySent = true
			table.insert(List, { kind = "ReadyToEnter" })
		end
		return List
	elseif FFlagLuaAppInterstitialAdEndCardModule and self.phase == "EndCard" then
		self.clock += p4.dt
		local Smallest = math.min(p4.dt, Module.MaxFrameSeconds)
		
		if self.returnedAtMs ~= nil then
			Smallest = math.min(Smallest, math.max(0, p4.nowMs - self.returnedAtMs) / 1000)
			self.returnedAtMs = nil
		end
		self.endCardShownSeconds += Smallest
		local EndCardSeconds = self.endCardSeconds
		local IsMenu: boolean = FFlagLuaAppInterstitialAdPlayerR1Module and self.overlay == "Menu"
		local IsClockBelow: boolean = FFlagLuaAppInterstitialAdPlayerR1Module and (self.plusGrantAwaitedSince ~= nil and self.clock - self.plusGrantAwaitedSince < Module.PlusGrantWaitSeconds)
		
		if not self.backgrounded and (self.overlay == nil or Data[self.overlay] ~= true) and not IsMenu and not IsClockBelow then
			EndCardSeconds += Smallest
			self.endCardSeconds = EndCardSeconds
		end
		return if Module.EndCardSeconds > 0 and Module.EndCardSeconds <= EndCardSeconds then closeEndCard(self, Frozen.Completed, "completed_auto_close") else List
	else
		if not self:isActive() then
			return List
		end
		self.clock += p4.dt
		local Smallest = math.min(p4.dt, Module.MaxFrameSeconds)
		
		if self.returnedAtMs ~= nil then
			Smallest = math.min(Smallest, math.max(0, p4.nowMs - self.returnedAtMs) / 1000)
			self.returnedAtMs = nil
		end
		local IsPositionBelow = self.position < p4.position
		local NewLargest = math.max(0, p4.position - self.position) + self.carriedAdvance
		local Smallest1 = math.min(p4.dt, NewLargest)
		self.carriedAdvance = if self:isHeld() then 0 else math.min(NewLargest - Smallest1, Module.MaxCarriedAdvanceSeconds)
		self.position = p4.position
		self.length = p4.length
		self.audioLevel = p4.audioLevel
		
		if isCovered(self) and not self.backgrounded then
			self.backgroundSeconds += Smallest
		end
		if self.phase == "Loading" then
			if self.loaded and p4.position > 0 and not self:isHeld() then
				self.phase = "Playing"
				self.shown = true
				table.insert(List, (measure(self, {
					name = "ImmersiveAdVideoProgress",
					fields = {
						video_progress = 0,
						video_player_state = "autoplayed",
						screen_width = p4.screenSize.X,
						screen_height = p4.screenSize.Y,
						ad_width = p4.adSize.X,
						ad_height = p4.adSize.Y
					}
				})))
			elseif not self:isHeld() then
				self.loadingSeconds += Smallest
				
				if (self.config.startTimeoutSeconds or Module.StartTimeoutSeconds) <= self.loadingSeconds then
					local Render = if self.loaded then errorEvent(self, "render", Frozen1.RenderTimeout, "the video loaded but showed no frame") else errorEvent(self, "load", Frozen1.LoadTimeout, "the video didn't load")
					
					return (finish(self, Frozen.Failed, "error", { Render }))
				end
			end
		end
		if self.phase == "Playing" then
			advancePlaying(self, p4, Smallest, Smallest1, IsPositionBelow, List)
			
			if self.endedBeforeShown then
				for _, Value in self:videoEnded() do
					table.insert(List, Value)
				end
				return List
			else
				self.stalledSeconds = if self:isHeld() or IsPositionBelow then 0 else self.stalledSeconds + Smallest
				
				if Module.StallTimeoutSeconds > 0 and Module.StallTimeoutSeconds <= self.stalledSeconds then
					if self.completeSent then
						return (finish(self, Frozen.Completed, "completed_auto_close", List))
					else
						table.insert(List, (errorEvent(self, "playback", Frozen1.PlaybackFailed, "the video stopped playing")))
						
						return (finish(self, Frozen.Failed, "error", List))
					end
				end
			end
		end
		return List
	end
end

function Module:setVisible(Backgrounded, BackgroundedAtMs)
	-- upvalues: FFlagLuaAppInterstitialAdEndCardModule (copy), Module (copy), Data (copy), resumed (copy)
	local IsActive = if FFlagLuaAppInterstitialAdEndCardModule then self:isActive() or self.phase == "EndCard" else self:isActive()
	
	if Backgrounded ~= self.backgrounded or not IsActive then
		return {}
	end
	if Backgrounded then
		self.backgroundSeconds += math.max(0, BackgroundedAtMs - (self.backgroundedAtMs or BackgroundedAtMs)) / 1000
		self.backgroundedAtMs = nil
		self.backgrounded = false
		self.returnedAtMs = BackgroundedAtMs
		
		if self.phase == "Playing" and not self:isHeld() then
			resumed(self)
		end
	else
		if not self.backgrounded and (self.overlay == nil or Data[self.overlay] ~= true) then
			self.backgroundCount += 1
		end
		self.backgroundedAtMs = BackgroundedAtMs
		self.backgrounded = true
		self.viewableRun = 0
	end
	return {}
end

function Module:videoEnded()
	-- upvalues: reportProgress (copy), completion (copy), FFlagLuaAppInterstitialAdEndCardModule (copy), unload (copy), finish (copy), Frozen (copy), hasClickThrough (copy), showsEndCardAfterVideo (copy)
	if self.phase == "Loading" and self.loaded then
		self.endedBeforeShown = true
		
		return {}
	end
	if self.phase ~= "Playing" then
		return {}
	end
	if self.length > 0 then
		self.position = self.length
	end
	self.watchedSeconds = math.max(self.watchedSeconds, self.position)
	local List = {}
	reportProgress(self, List)
	
	if not self.completeSent then
		self.completeSent = true
		table.insert(List, (completion(self)))
	end
	if showsEndCardAfterVideo(self) then
		self.phase = "EndCard"
		self.showedEndCard = true
		self.overlay = nil
		self.userPaused = false
		table.insert(List, (unload(self, "completed_auto_close")))
		
		return List
	else
		return (finish(self, Frozen.Completed, "completed_auto_close", List))
	end
end

function Module.videoFailed(p5)
	-- upvalues: finish (copy), Frozen (copy), errorEvent (copy), Frozen1 (copy)
	return if p5.phase == "Loading" then finish(p5, Frozen.Failed, "error", {
		(errorEvent(p5, "load", Frozen1.LoadFailed, "the video couldn't load"))
	}) elseif p5.phase == "Playing" then finish(p5, Frozen.Failed, "error", {
		(errorEvent(p5, "playback", Frozen1.PlaybackFailed, "the video failed while playing"))
	}) else {}
end

local function holdsControls(p5): boolean --[[ Line: 855 | Recovered 2 calls inlined by the compiler ]]
	return p5.overlay ~= nil and p5.overlay ~= "Browser"
end

local function closeBrowser(p5) --[[ Line: 860 | Recovered 4 calls inlined by the compiler ]]
	local CloseOverlayResult = p5:closeOverlay()
	table.insert(CloseOverlayResult, { kind = "CloseBrowser" })
	
	return CloseOverlayResult
end

function Module:togglePause()
	-- upvalues: measure (copy), Module (copy), closeBrowser (copy), resumed (copy)
	if self.overlay == "Menu" then
		self.overlay = nil
		
		return {}
	elseif self.overlay == "Browser" then
		return closeBrowser(self)
	elseif self.phase ~= "Playing" or self.overlay ~= nil then
		return {}
	else
		self.userPaused = not self.userPaused
		self.toggleCount += 1
		self.viewableRun = 0
		
		if self.userPaused then
			return { (measure(self, { name = "ImmersiveAdVideoPause" })) }
		else
			resumed(self)
			
			return { (measure(self, { name = "ImmersiveAdVideoResume" })) }
		end
	end
end

function Module:toggleMute()
	-- upvalues: measure (copy)
	if self:isActive() and (self.overlay == nil or self.overlay == "Browser") then
		self.muted = not self.muted
		
		return if self.shown then {
			(measure(self, {
				name = if self.muted then "ImmersiveAdVideoMute" else "ImmersiveAdVideoUnmute"
			}))
		} else {}
	else
		return {}
	end
end

local function browserWentAway(p5): boolean --[[ Line: 903 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Module (copy)
	return p5.overlay == "Browser" and Module.EndCardBrowserReopenSeconds <= p5.clock - (p5.browserOpenedAt or p5.clock)
end

function Module:canOpenOverlay(Overlay): boolean
	-- upvalues: FFlagLuaAppInterstitialAdPlusUpsellModule (copy), FFlagLuaAppInterstitialAdEndCardModule (copy), FFlagLuaAppInterstitialAdPlayerR1Module (copy), Module (copy), hasClickThrough (copy), browserWentAway (copy)
	if FFlagLuaAppInterstitialAdPlusUpsellModule and Overlay == "PlusUpsell" and self.offersPlusUpsell ~= true then
		return false
	end
	if FFlagLuaAppInterstitialAdEndCardModule and self.phase == "EndCard" then
		if FFlagLuaAppInterstitialAdPlayerR1Module and Overlay ~= "Browser" then
			return self.overlay == nil or (browserWentAway(self) or self.overlay == "Menu" and Overlay ~= "Menu")
		end
		local Enabled = false
		
		if Overlay == "Browser" then
			local NoOverlay = self.overlay == nil
			
			if not NoOverlay then
				Enabled = browserWentAway(self)
				NoOverlay = Enabled
			end
			if NoOverlay then
				Enabled = hasClickThrough(self)
			end
		end
		return Enabled
	else
		if not self:isActive() or self.overlay == Overlay or self.overlay ~= nil and self.overlay ~= "Menu" then
			return false
		end
		local Enabled1 = true
		
		if Overlay == "Browser" then
			Enabled1 = hasClickThrough(self)
		end
		return Enabled1
	end
end

function Module:openOverlay(Overlay)
	-- upvalues: FFlagLuaAppInterstitialAdPlayerR1Module (copy), Data (copy), FFlagLuaAppInterstitialAdEndCardModule (copy), measure (copy), closeBrowser (copy)
	if not self:canOpenOverlay(Overlay) then
		return {}
	end
	local IsNotBrowser: boolean = self.overlay == "Browser" and Overlay ~= "Browser"
	
	if FFlagLuaAppInterstitialAdPlayerR1Module and self.phase == "EndCard" and IsNotBrowser then
		local CloseBrowserResult = closeBrowser(self)
		
		for _, Value in self:openOverlay(Overlay) do
			table.insert(CloseBrowserResult, Value)
		end
		return CloseBrowserResult
	else
		if Data[Overlay] then
			if not self.backgrounded then
				self.backgroundCount += 1
			end
			self.viewableRun = 0
		end
		if FFlagLuaAppInterstitialAdEndCardModule and self.phase == "EndCard" and Overlay == "Browser" then
			self.browserOpenedAt = self.clock
		end
		self.overlay = Overlay
		
		return if self.shown then if Overlay == "Browser" then {
			(measure(self, {
				name = "ImmersiveAdClickCTA",
				fields = {
					click_element = "cta_button",
					is_end_card_visible = if FFlagLuaAppInterstitialAdEndCardModule then self.phase == "EndCard" else false
				}
			}))
		} elseif Overlay == "WhyThisAd" then {
			(measure(self, {
				name = "ImmersiveAdClickCTA",
				fields = {
					click_element = "ad_info",
					is_end_card_visible = if FFlagLuaAppInterstitialAdPlayerR1Module then self.phase == "EndCard" else false
				}
			}))
		} else {} else {}
	end
end

function Module:closeOverlay()
	-- upvalues: Data (copy), Module (copy), resumed (copy)
	local Overlay = self.overlay
	
	if Overlay == nil then
		return {}
	end
	self.overlay = nil
	
	if Data[Overlay] and not self.userPaused then
		resumed(self)
	end
	return {}
end

function Module:canSkip(): boolean
	local SkipAfterSeconds = self.config.skipAfterSeconds
	
	return self.phase == "Playing" and (SkipAfterSeconds ~= nil and SkipAfterSeconds <= self.watchedSeconds)
end

function Module.skip(p5)
	-- upvalues: finish (copy), Frozen (copy), holdsControls (copy)
	local HoldsControlsResult: boolean = holdsControls(p5)
	
	return if HoldsControlsResult or not p5:canSkip() then {} else finish(p5, Frozen.Skipped, "skip")
end

function Module:back(p5)
	-- upvalues: FFlagLuaAppInterstitialAdEndCardModule (copy), FFlagLuaAppInterstitialAdPlayerR1Module (copy), FFlagLuaAppInterstitialAdPlusUpsellModule (copy), closeEndCard (copy), Frozen (copy), finish (copy), closeBrowser (copy), holdsControls (copy)
	if FFlagLuaAppInterstitialAdEndCardModule and self.phase == "EndCard" then
		if p5 == "Device" and self.overlay == "Browser" then
			return closeBrowser(self)
		end
		if not FFlagLuaAppInterstitialAdPlayerR1Module or p5 ~= "Device" or self.overlay == nil then
			return (closeEndCard(self, Frozen.Cancelled, if p5 == "Button" then "close_button" else "system_back"))
		end
		local IsPlusUpsell: boolean = FFlagLuaAppInterstitialAdPlusUpsellModule and self.overlay == "PlusUpsell"
		local CloseOverlayResult = self:closeOverlay()
		
		if IsPlusUpsell then
			table.insert(CloseOverlayResult, { kind = "ClosePlusUpsell" })
		end
		return CloseOverlayResult
	elseif not self:isActive() then
		return {}
	elseif FFlagLuaAppInterstitialAdPlusUpsellModule and p5 == "Device" and self.overlay == "PlusUpsell" then
		local CloseOverlayResult = self:closeOverlay()
		table.insert(CloseOverlayResult, { kind = "ClosePlusUpsell" })
		
		return CloseOverlayResult
	elseif p5 ~= "Device" or self.overlay == nil then
		local HoldsControlsResult: boolean = holdsControls(self)
		
		return if HoldsControlsResult then {} else finish(self, Frozen.Cancelled, if p5 == "Button" then "close_button" else "system_back")
	elseif self.overlay == "Browser" then
		return closeBrowser(self)
	else
		return (self:closeOverlay())
	end
end

function Module:setOffersPlusUpsell(OffersPlusUpsell)
	self.offersPlusUpsell = OffersPlusUpsell
	
	return {}
end

function Module:setAwaitingPlusGrant(p5)
	if p5 and self.phase ~= "EndCard" then
		return {}
	else
		self.plusGrantAwaitedSince = if p5 then self.clock else nil
		
		return {}
	end
end

function Module.subscribedToPlus(p5)
	-- upvalues: FFlagLuaAppInterstitialAdPlayerR1Module (copy), closeEndCard (copy), Frozen (copy), finish (copy)
	return if FFlagLuaAppInterstitialAdPlayerR1Module and p5.phase == "EndCard" then closeEndCard(p5, Frozen.Subscribed, "plus_subscribed") elseif p5:isActive() then finish(p5, Frozen.Subscribed, "plus_subscribed") else {}
end

function Module.playFromEndCard(p5)
	-- upvalues: closeEndCard (copy), Frozen (copy)
	return if p5.phase == "EndCard" then closeEndCard(p5, Frozen.Completed, "join_experience") else {}
end

local function showsJoiningServer(p5): boolean --[[ Line: 1082 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Frozen (copy)
	return if p5.phase == "Finished" or p5.phase == "Entering" then p5.result ~= Frozen.Cancelled else p5.phase == "Playing" and (not p5:isHeld() and (not p5:canSkip() and p5.watchedSeconds < p5.joiningServerUntil))
end

function Module:view()
	-- upvalues: FFlagLuaAppInterstitialAdPlayerR1Module (copy), Frozen (copy), FFlagLuaAppInterstitialAdPlusUpsellModule (copy), Module (copy), FFlagLuaAppInterstitialAdEndCardModule (copy), FFlagLuaAppInterstitialAdEndCardImageModule (copy), FFlagLuaAppInterstitialAdPlayerR5Module (copy), hasClickThrough (copy), showsJoiningServer (copy)
	local Data = {
		isActive = self:isActive(),
		isHeld = self:isHeld(),
		userPaused = self.userPaused,
		overlay = self.overlay,
		muted = self.muted,
		hasClickThrough = hasClickThrough(self),
		isSkippable = self.config.skipAfterSeconds ~= nil,
		canSkip = self:canSkip(),
		secondsUntilSkip = math.max(0, (math.ceil((self.config.skipAfterSeconds or 0) - self.watchedSeconds))),
		showsJoiningServer = if FFlagLuaAppInterstitialAdPlayerR1Module then nil else showsJoiningServer(self),
		toggleCount = self.toggleCount,
		showsPlusUpsellChip = if FFlagLuaAppInterstitialAdPlusUpsellModule then self.offersPlusUpsell == true and self.phase == "Playing" and self.watchedSeconds < Module.PlusUpsellChipSeconds else nil,
		offersPlusUpsell = if FFlagLuaAppInterstitialAdPlusUpsellModule then if FFlagLuaAppInterstitialAdPlayerR1Module then self.offersPlusUpsell == true and (self:isActive() or self.phase == "EndCard") else self.offersPlusUpsell == true and self:isActive() else nil,
		showsEndCard = if FFlagLuaAppInterstitialAdEndCardModule then self.phase == "EndCard" or self.phase == "Entering" and self.showedEndCard == true else nil,
		endCardSecondsLeft = if FFlagLuaAppInterstitialAdEndCardModule and self.phase == "EndCard" and Module.EndCardSeconds > 0 then math.max(0, (math.ceil(Module.EndCardSeconds - self.endCardSeconds))) else nil,
		showsBackButton = if FFlagLuaAppInterstitialAdPlayerR1Module then self:isActive() and (self.userPaused or self.watchedSeconds < Module.BackButtonSeconds) else nil,
		videoShown = if FFlagLuaAppInterstitialAdPlayerR1Module or FFlagLuaAppInterstitialAdEndCardImageModule then self.shown else nil
	}
	local ShowsEndCardAfterVideo = nil
	
	if FFlagLuaAppInterstitialAdPlayerR1Module or FFlagLuaAppInterstitialAdEndCardImageModule then
		ShowsEndCardAfterVideo = FFlagLuaAppInterstitialAdEndCardModule
		
		if ShowsEndCardAfterVideo then
			ShowsEndCardAfterVideo = hasClickThrough(self)
		end
	else
		ShowsEndCardAfterVideo = nil
	end
	Data.showsEndCardAfterVideo = ShowsEndCardAfterVideo
	Data.showsPauseButton = if FFlagLuaAppInterstitialAdPlayerR5Module then self.phase == "Playing" and (not self.userPaused and self.watchedSeconds < Module.BackButtonSeconds) else nil
	
	return Data
end

function Module.progress(p5): number
	-- upvalues: progressPercent (copy)
	return progressPercent(p5) / 100
end

function Module:endCardTime()
	return self.endCardShownSeconds or 0
end

function Module.pauseButtonFade(p5): number
	-- upvalues: Module (copy)
	return if Module.BackButtonSeconds <= 0 then 1 else math.clamp(p5.watchedSeconds / Module.BackButtonSeconds, 0, 1) ^ 5
end

function Module.enterFadeProgress(p5)
	-- upvalues: Module (copy)
	return if p5.enterFade then p5.enterFade / Module.EnterFadeSeconds else 0
end

return Module