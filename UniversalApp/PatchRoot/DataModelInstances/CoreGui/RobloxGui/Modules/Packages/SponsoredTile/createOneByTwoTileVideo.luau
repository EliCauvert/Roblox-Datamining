local Parent = script:FindFirstAncestor("SponsoredTile").Parent
local SignalsModule = require(Parent.Signals)
local OneByTwoTileVideoTelemetryModule = require(script.Parent.Generated.OneByTwoTileVideoTelemetry)
local CreateTileVideoDetectorModule = require(Parent.VideoAutoplay.createTileVideoDetector)
local CreateVideoPlaybackCoordinatorModule = require(Parent.VideoAutoplay.createVideoPlaybackCoordinator)
local VideoAutoplayTagsModule = require(Parent.VideoAutoplay.VideoAutoplayTags)

return function(p1, p2)
	-- upvalues: SignalsModule (copy), CreateVideoPlaybackCoordinatorModule (copy), VideoAutoplayTagsModule (copy), CreateTileVideoDetectorModule (copy), OneByTwoTileVideoTelemetryModule (copy)
	local VideoKey = p2.videoKey
	
	local function _(p3)
		-- upvalues: p2 (copy)
		local PlaybackResult = p2.playback(p3)
		
		return if PlaybackResult then PlaybackResult.viewportVideoAutoplayController else nil
	end
	
	local _ = function(p3): boolean
		-- upvalues: p2 (copy), VideoKey (copy)
		local PlaybackResult = p2.playback(p3)
		local ViewportVideoAutoplayController = if PlaybackResult then PlaybackResult.viewportVideoAutoplayController else nil
		
		return ViewportVideoAutoplayController ~= nil and (ViewportVideoAutoplayController:isPairedPlaybackEnabled() and (not ViewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay() and not ViewportVideoAutoplayController:hasCompletedPairedPlayback(VideoKey, p3)))
	end
	
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: p2 (copy), VideoKey (copy), CreateVideoPlaybackCoordinatorModule (upval), VideoAutoplayTagsModule (upval)
		local PlaybackResult = p2.playback(p3)
		local ViewportVideoAutoplayController = if PlaybackResult then PlaybackResult.viewportVideoAutoplayController else nil
		
		if PlaybackResult ~= nil and ViewportVideoAutoplayController ~= nil then
			local PlaybackResult1 = p2.playback(p3)
			local ViewportVideoAutoplayController1 = if PlaybackResult1 then PlaybackResult1.viewportVideoAutoplayController else nil
			
			if ViewportVideoAutoplayController1 ~= nil and (ViewportVideoAutoplayController1:isPairedPlaybackEnabled() and (not ViewportVideoAutoplayController1:isUserIntentWithSelectiveAutoplay() and not ViewportVideoAutoplayController1:hasCompletedPairedPlayback(VideoKey, p3))) then
				local PairedCoordinator = ViewportVideoAutoplayController:getPairedCoordinator()
				local VideoPlaybackCoordinatorModule = if PairedCoordinator == nil then CreateVideoPlaybackCoordinatorModule() else PairedCoordinator
				
				if PairedCoordinator == nil then
					ViewportVideoAutoplayController:attachPairedCoordinator(VideoPlaybackCoordinatorModule, VideoAutoplayTagsModule.pairedCandidateTag)
				end
				return {
					videoPlaybackCoordinator = VideoPlaybackCoordinatorModule,
					viewportVideoAutoplayController = ViewportVideoAutoplayController,
					isPaused = PlaybackResult.isPaused
				}
			end
		end
		return nil
	end, function(p3, p4): boolean
		return if p3 == nil or p4 == nil then p3 == p4 else p3.videoPlaybackCoordinator == p4.videoPlaybackCoordinator and p3.viewportVideoAutoplayController == p4.viewportVideoAutoplayController and p3.isPaused == p4.isPaused
	end)
	
	local function detect(Playback, HasVideo, PairedCandidateTag)
		-- upvalues: CreateTileVideoDetectorModule (upval), p1 (copy), VideoKey (copy), p2 (copy)
		return CreateTileVideoDetectorModule(p1, {
			isUserIntentCandidate = true,
			videoKey = VideoKey,
			itemIndex = p2.itemIndex,
			playback = Playback,
			frame = p2.frame,
			hasVideo = HasVideo,
			isHovered = p2.isHovered,
			isSelected = p2.isSelected,
			isPlayable = p2.isPlayable,
			canDevicePlay = p2.canDevicePlay,
			analytics = p2.analytics,
			dwellSec = p2.dwellSec,
			span = {
				rowSpan = 2,
				cellVerticalPadding = p2.cellVerticalPadding,
				alignmentType = p2.alignmentType
			},
			pairedCandidateTag = PairedCandidateTag
		})
	end
	
	local DetectResult = detect(Computed, function(p3): boolean
		-- upvalues: p2 (copy), Computed (copy)
		return p2.hasVideo(p3) and Computed(p3) ~= nil
	end, VideoAutoplayTagsModule.pairedCandidateTag)
	local DetectResult1 = detect(p2.playback, function(p3)
		-- upvalues: p2 (copy), VideoKey (copy)
		local HasVideo = p2.hasVideo(p3)
		
		if HasVideo then
			local PlaybackResult = p2.playback(p3)
			local ViewportVideoAutoplayController = if PlaybackResult then PlaybackResult.viewportVideoAutoplayController else nil
			HasVideo = not (ViewportVideoAutoplayController ~= nil and (ViewportVideoAutoplayController:isPairedPlaybackEnabled() and (not ViewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay() and not ViewportVideoAutoplayController:hasCompletedPairedPlayback(VideoKey, p3))))
		end
		return HasVideo
	end, nil)
	
	return table.freeze({
		isPlaying = function(p3)
			-- upvalues: DetectResult (copy), DetectResult1 (copy)
			return DetectResult.isPlaying(p3) or DetectResult1.isPlaying(p3)
		end,
		onVideoCompleted = function()
			-- upvalues: p2 (copy), VideoKey (copy)
			local PlaybackResult = p2.playback(false)
			local ViewportVideoAutoplayController = if PlaybackResult then PlaybackResult.viewportVideoAutoplayController else nil
			local FrameResult = p2.frame(false)
			
			if ViewportVideoAutoplayController == nil or FrameResult == nil then return end
			local PlaybackResult1 = p2.playback(false)
			local ViewportVideoAutoplayController1 = if PlaybackResult1 then PlaybackResult1.viewportVideoAutoplayController else nil
			
			if ViewportVideoAutoplayController1 ~= nil and (ViewportVideoAutoplayController1:isPairedPlaybackEnabled() and (not ViewportVideoAutoplayController1:isUserIntentWithSelectiveAutoplay() and not ViewportVideoAutoplayController1:hasCompletedPairedPlayback(VideoKey, false))) then
				ViewportVideoAutoplayController:completePairedPlayback(FrameResult, VideoKey)
				
				return
			else
				ViewportVideoAutoplayController:onVideoCompleted(FrameResult)
			end
		end,
		onVideoLoaded = function(VideoLengthSec, LoadDurationSec, NativeAdData)
			-- upvalues: OneByTwoTileVideoTelemetryModule (upval)
			OneByTwoTileVideoTelemetryModule.sendOneByTwoTileVideoLoaded({
				videoLengthSec = VideoLengthSec,
				loadDurationSec = LoadDurationSec,
				nativeAdData = NativeAdData
			})
		end
	})
end