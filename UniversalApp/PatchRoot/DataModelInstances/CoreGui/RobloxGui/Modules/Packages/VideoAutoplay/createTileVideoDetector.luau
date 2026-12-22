local Parent = script:FindFirstAncestor("VideoAutoplay").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local VideoAutoplayTagsModule = require(script.Parent.VideoAutoplayTags)
local CollectionService = game:GetService("CollectionService")
local Frozen = table.freeze({
	isWinner = false,
	shouldUseDwell = false,
	isUserIntentWinner = nil
})

local function noCleanup() end

local function verdictEquals(p1, p2): boolean
	return p1.isWinner == p2.isWinner and p1.shouldUseDwell == p2.shouldUseDwell and p1.isUserIntentWinner == p2.isUserIntentWinner
end

return function(p1, p2)
	-- upvalues: SignalsModule (copy), Frozen (copy), verdictEquals (copy), noCleanup (copy), CollectionService (copy), VideoAutoplayTagsModule (copy), GetRuntimeHostFunction (copy)
	local VideoKey = p2.videoKey
	local Computed = SignalsModule.createComputed(function(p3): boolean
		-- upvalues: p2 (copy), VideoKey (copy)
		local PlaybackResult = p2.playback(p3)
		
		return PlaybackResult ~= nil and PlaybackResult.videoPlaybackCoordinator.state(p3).playingVideoKey == VideoKey
	end)
	
	local function _(p3, p4)
		-- upvalues: VideoKey (copy), p2 (copy)
		p3.videoPlaybackCoordinator:cancelPlayback(VideoKey, p4, p2.itemIndex, p2.analytics)
	end
	
	local function request(PlaybackResult, ShouldUseDwell, IsPlayable)
		-- upvalues: p2 (copy), VideoKey (copy)
		local OnPlaybackCandidateFunction: () -> () = p2.onPlaybackCandidate
		
		if OnPlaybackCandidateFunction ~= nil then
			OnPlaybackCandidateFunction()
		end
		if IsPlayable and p2.canDevicePlay() then
			PlaybackResult.videoPlaybackCoordinator:requestPlayback(VideoKey, ShouldUseDwell, p2.dwellSec, p2.itemIndex, p2.analytics)
			
			return
		end
		local PlaybackResult1 = p2.playback(false)
		
		if PlaybackResult1 ~= nil and PlaybackResult1.videoPlaybackCoordinator.state(false).playingVideoKey == VideoKey then
			PlaybackResult.videoPlaybackCoordinator:cancelPlayback(VideoKey, "playabilityCheckFailed", p2.itemIndex, p2.analytics)
			
			return
		end
		if p2.onVideoIneligible ~= nil then
			p2.onVideoIneligible()
		end
	end
	
	local v1 = nil
	
	local _ = function()
		-- upvalues: v1 (ref), SignalsModule (upval), p2 (copy), Frozen (upval), verdictEquals (upval)
		local v2 = v1
		
		if v2 == nil then
			local Computed = SignalsModule.createComputed(function(p3)
				-- upvalues: p2 (upval), Frozen (upval)
				local PlaybackResult = p2.playback(p3)
				local ViewportVideoAutoplayController = if PlaybackResult then PlaybackResult.viewportVideoAutoplayController else nil
				
				if PlaybackResult == nil or ViewportVideoAutoplayController == nil then
					return Frozen
				else
					local v3 = ViewportVideoAutoplayController:getWinnerStateForCoordinator(PlaybackResult.videoPlaybackCoordinator)(p3)
					local FrameResult = p2.frame(p3)
					
					return if FrameResult == nil or v3.instance ~= FrameResult then Frozen else {
						isWinner = true,
						shouldUseDwell = v3.shouldUseDwell,
						isUserIntentWinner = v3.isUserIntentWinner
					}
				end
			end, verdictEquals)
			v1 = Computed
			
			return Computed
		else
			return v2
		end
	end
	
	local Callback = nil
	p1.whileAttached(function(p3)
		-- upvalues: Callback (ref), p2 (copy), noCleanup (upval), CollectionService (upval), VideoAutoplayTagsModule (upval), VideoKey (copy), request (copy), v1 (ref), SignalsModule (upval), Frozen (upval), verdictEquals (upval), GetRuntimeHostFunction (upval)
		if Callback ~= nil then
			Callback()
			Callback = nil
		end
		p3.effect(function(p4)
			-- upvalues: p2 (upval), noCleanup (upval), CollectionService (upval), VideoAutoplayTagsModule (upval), VideoKey (upval)
			local PlaybackResult = p2.playback(p4)
			local ViewportVideoAutoplayController = if PlaybackResult then PlaybackResult.viewportVideoAutoplayController else nil
			local FrameResult = p2.frame(p4)
			
			if ViewportVideoAutoplayController == nil or FrameResult == nil or not p2.hasVideo(p4) then
				return noCleanup
			end
			local PairedCandidateTag = p2.pairedCandidateTag
			local Span = p2.span
			
			if PairedCandidateTag == nil then
				FrameResult:SetAttribute(VideoAutoplayTagsModule.videoKeyAttribute, VideoKey)
				
				if Span ~= nil then
					FrameResult:SetAttribute(VideoAutoplayTagsModule.rowSpanAttribute, Span.rowSpan)
					FrameResult:SetAttribute(VideoAutoplayTagsModule.cellVerticalPaddingAttribute, Span.cellVerticalPadding)
					FrameResult:SetAttribute(VideoAutoplayTagsModule.alignmentTypeAttribute, Span.alignmentType)
				end
				CollectionService:AddTag(FrameResult, VideoAutoplayTagsModule.candidateTag)
				
				if p2.isUserIntentCandidate then
					CollectionService:AddTag(FrameResult, VideoAutoplayTagsModule.userIntentCandidateTag)
				end
				ViewportVideoAutoplayController:onCandidateRegistered(FrameResult)
			else
				CollectionService:AddTag(FrameResult, PairedCandidateTag)
				ViewportVideoAutoplayController:onPairedCandidateRegistered(FrameResult)
			end
			return function()
				-- upvalues: PairedCandidateTag (copy), CollectionService (upval), FrameResult (copy), VideoAutoplayTagsModule (upval), Span (copy), ViewportVideoAutoplayController (copy)
				if PairedCandidateTag == nil then
					CollectionService:RemoveTag(FrameResult, VideoAutoplayTagsModule.candidateTag)
					CollectionService:RemoveTag(FrameResult, VideoAutoplayTagsModule.userIntentCandidateTag)
					FrameResult:SetAttribute(VideoAutoplayTagsModule.videoKeyAttribute, nil)
					
					if Span ~= nil then
						FrameResult:SetAttribute(VideoAutoplayTagsModule.rowSpanAttribute, nil)
						FrameResult:SetAttribute(VideoAutoplayTagsModule.cellVerticalPaddingAttribute, nil)
						FrameResult:SetAttribute(VideoAutoplayTagsModule.alignmentTypeAttribute, nil)
					end
				else
					CollectionService:RemoveTag(FrameResult, PairedCandidateTag)
				end
				ViewportVideoAutoplayController:resetIfActiveInstance(FrameResult, "unmounted")
			end
		end)
		p3.effect(function(p4)
			-- upvalues: p2 (upval), noCleanup (upval)
			local PlaybackResult = p2.playback(p4)
			local ViewportVideoAutoplayController = if PlaybackResult then PlaybackResult.viewportVideoAutoplayController else nil
			local FrameResult = p2.frame(p4)
			
			if ViewportVideoAutoplayController == nil or FrameResult == nil or not ViewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay() then
				return noCleanup
			else
				ViewportVideoAutoplayController:setCandidateUserIntent(FrameResult, p2.isHovered(p4))
				
				return function()
					-- upvalues: ViewportVideoAutoplayController (copy), FrameResult (copy)
					ViewportVideoAutoplayController:setCandidateUserIntent(FrameResult, false)
				end
			end
		end)
		p3.effect(function(p4)
			-- upvalues: p2 (upval), request (upval), VideoKey (upval), v1 (upval), SignalsModule (upval), Frozen (upval), verdictEquals (upval)
			local PlaybackResult = p2.playback(p4)
			
			if PlaybackResult == nil then return end
			local ViewportVideoAutoplayController = PlaybackResult.viewportVideoAutoplayController
			local IsPaused = PlaybackResult.isPaused(p4)
			local IsPlayable = p2.isPlayable(p4)
			
			if ViewportVideoAutoplayController ~= nil then
				local v2 = v1
				local Callback = nil
				
				if v2 == nil then
					local Computed = SignalsModule.createComputed(function(p5)
						-- upvalues: p2 (upval), Frozen (upval)
						local PlaybackResult = p2.playback(p5)
						local ViewportVideoAutoplayController = if PlaybackResult then PlaybackResult.viewportVideoAutoplayController else nil
						
						if PlaybackResult == nil or ViewportVideoAutoplayController == nil then
							return Frozen
						else
							local v3 = ViewportVideoAutoplayController:getWinnerStateForCoordinator(PlaybackResult.videoPlaybackCoordinator)(p5)
							local FrameResult = p2.frame(p5)
							
							return if FrameResult == nil or v3.instance ~= FrameResult then Frozen else {
								isWinner = true,
								shouldUseDwell = v3.shouldUseDwell,
								isUserIntentWinner = v3.isUserIntentWinner
							}
						end
					end, verdictEquals)
					v1 = Computed
					Callback = Computed
				else
					Callback = v2
				end
				local CallbackResult = Callback(p4)
				
				if CallbackResult.isWinner then
					if IsPaused then
						PlaybackResult.videoPlaybackCoordinator:cancelPlayback(VideoKey, "exitViewport", p2.itemIndex, p2.analytics)
						
						return
					end
					if p2.pairedCandidateTag ~= nil then
						request(PlaybackResult, CallbackResult.shouldUseDwell, IsPlayable)
						
						return
					end
					local FrameResult = p2.frame(false)
					
					if FrameResult ~= nil then
						ViewportVideoAutoplayController:requestWinnerPlayback(FrameResult, function(p5)
							-- upvalues: request (upval), PlaybackResult (copy), IsPlayable (copy)
							request(PlaybackResult, p5, IsPlayable)
						end)
					end
					return
				elseif ViewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay() then
					local PlaybackResult1 = p2.playback(false)
					
					if PlaybackResult1 ~= nil and PlaybackResult1.videoPlaybackCoordinator.state(false).playingVideoKey == VideoKey then
						PlaybackResult.videoPlaybackCoordinator:cancelPlayback(VideoKey, "exitViewport", p2.itemIndex, p2.analytics)
					end
				end
				return
			elseif p2.isSelected(p4) and not IsPaused and p2.hasVideo(p4) then
				request(PlaybackResult, false, IsPlayable)
				
				return
			else
				PlaybackResult.videoPlaybackCoordinator:cancelPlayback(VideoKey, if IsPaused then "exitViewport" else "unselected", p2.itemIndex, p2.analytics)
			end
		end)
		p3.onDispose(function()
			-- upvalues: p2 (upval), Callback (upval), GetRuntimeHostFunction (upval), VideoKey (upval)
			local PlaybackResult = p2.playback(false)
			
			if PlaybackResult ~= nil and PlaybackResult.viewportVideoAutoplayController == nil then
				Callback = GetRuntimeHostFunction().clock.delay(0, function()
					-- upvalues: Callback (upval), PlaybackResult (copy), VideoKey (upval), p2 (upval)
					Callback = nil
					PlaybackResult.videoPlaybackCoordinator:cancelPlayback(VideoKey, if PlaybackResult.isPaused(false) then "exitViewport" else "unmounted", p2.itemIndex, p2.analytics)
				end)
			end
		end)
	end)
	
	return table.freeze({ isPlaying = Computed })
end