-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local FindAnalyticsFieldInAncestorsFunction = SduiCoreSystemModule.findAnalyticsFieldInAncestors
local VideoUtilsModule = require(Parent.VideoUtils)
local FFlagLuaAppHomeMomentVideoFallback = require(Parent.SharedFlags).FFlagLuaAppHomeMomentVideoFallback
local FFlagLuaAppVideoPlayerTrimAndMusic = require(Parent.SharedFlags).FFlagLuaAppVideoPlayerTrimAndMusic
local FFlagPromptsVideoSheetSupport = require(Parent.SharedFlags).FFlagPromptsVideoSheetSupport
local Config = { PlayWhenReady = "PlayWhenReady" }

local function resolvePlaybackState(p1, p2)
	if p2 ~= nil then
		return p2, true
	elseif (p1 or "PlayWhenReady") == "PlayWhenReady" then
		return true, true
	else
		return false, false
	end
end

local function asString(Source): string --[[ Line: 78 | Recovered 2 calls inlined by the compiler ]]
	return if Source == nil then "" else tostring(Source)
end

local function normalizeAssetId(Text: string) --[[ Line: 82 | Recovered 2 calls inlined by the compiler ]]
	return if Text == nil or Text == "" then nil elseif string.find(Text, "://", 1, true) then Text else `rbxassetid://{Text}`
end

local function SduiVideoPlayer(p1)
	-- upvalues: Config (copy), FFlagPromptsVideoSheetSupport (copy), FindAnalyticsFieldInAncestorsFunction (copy), ReactModule (copy), SduiCoreSystemModule (copy), VideoUtilsModule (copy), FFlagLuaAppHomeMomentVideoFallback (copy), FFlagLuaAppVideoPlayerTrimAndMusic (copy), normalizeAssetId (copy), asString (copy)
	local VideoAssetId: string = p1.videoAssetId
	local NormalizeAssetIdResult = normalizeAssetId(VideoAssetId)
	local Loop = p1.loop ~= nil and p1.loop
	local NoMuted = p1.muted == nil or p1.muted
	local NoDisableControls = p1.disableControls == nil or p1.disableControls
	local ScaleType = p1.scaleType or Enum.ScaleType.Crop
	local PlaybackBehavior = p1.playbackBehavior
	local IsPlaybackEnabledByClient = p1.isPlaybackEnabledByClient
	local Flag = nil
	local Flag1 = nil
	
	if IsPlaybackEnabledByClient == nil then
		if (PlaybackBehavior or Config.PlayWhenReady) == Config.PlayWhenReady then
			Flag = true
			Flag1 = true
		else
			Flag = false
			Flag1 = false
		end
	else
		Flag = IsPlaybackEnabledByClient
		Flag1 = true
	end
	local v1 = if FFlagPromptsVideoSheetSupport then p1 else nil
	local ExclusivePlaybackEnabled = if FFlagPromptsVideoSheetSupport and v1 ~= nil and v1.exclusivePlaybackEnabled ~= nil then v1.exclusivePlaybackEnabled else Flag
	local Source = FindAnalyticsFieldInAncestorsFunction("source", p1.analyticsContext)
	local AsStringResult: string = asString(Source)
	local SourceId = FindAnalyticsFieldInAncestorsFunction("sourceId", p1.analyticsContext)
	local AsStringResult1: string = asString(SourceId)
	local VideoPlaybackContext = p1.sduiContext.videoPlaybackContext
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: AsStringResult (copy), AsStringResult1 (copy), VideoPlaybackContext (copy)
		return {
			videoAnalyticsData = { source = AsStringResult, sourceId = AsStringResult1 },
			getPlaybackSessionId = function()
				-- upvalues: VideoPlaybackContext (upval)
				return if VideoPlaybackContext then VideoPlaybackContext.videoPlaybackCoordinator.currentPlaybackSessionId else nil
			end
		}
	end, { AsStringResult, AsStringResult1, VideoPlaybackContext })
	local DefaultLoadingImageComponent = if p1.loadingImage == nil or p1.loadingImage == "" then p1.defaultLoadingImageComponent else nil
	ReactModule.useEffect(function()
		-- upvalues: NormalizeAssetIdResult (copy), p1 (copy), SduiCoreSystemModule (upval), Flag1 (copy), AsStringResult (copy), AsStringResult1 (copy)
		if not NormalizeAssetIdResult then
			p1.sduiContext.dependencies.logger.reportError(SduiCoreSystemModule.SduiErrors.SduiErrorType.InvalidProps, {
				propName = "videoAssetId",
				message = "Missing videoAssetId for video player",
				componentType = SduiCoreSystemModule.SduiComponentType.VideoPlayer,
				value = p1.videoAssetId or ""
			}, p1.sduiContext.appPage)
		end
		if not Flag1 then
			p1.sduiContext.dependencies.logger.reportError(SduiCoreSystemModule.SduiErrors.SduiErrorType.InvalidProps, {
				propName = "playbackBehavior",
				message = "Unsupported playbackBehavior for video player",
				componentType = SduiCoreSystemModule.SduiComponentType.VideoPlayer,
				value = p1.playbackBehavior
			}, p1.sduiContext.appPage)
		end
		if AsStringResult == "" or AsStringResult1 == "" then
			p1.sduiContext.dependencies.logger.reportError(SduiCoreSystemModule.SduiErrors.SduiErrorType.InvalidProps, {
				propName = "analyticsData",
				value = "",
				message = "Missing source or sourceId for video player analytics",
				componentType = SduiCoreSystemModule.SduiComponentType.VideoPlayer
			}, p1.sduiContext.appPage)
		end
	end, {
		Flag1, p1.playbackBehavior, p1.sduiContext, p1.videoAssetId, AsStringResult,
		AsStringResult1, NormalizeAssetIdResult
	})
	
	if NormalizeAssetIdResult then
		return ReactModule.createElement(VideoUtilsModule.VideoPlayer, {
			video = NormalizeAssetIdResult,
			accessContext = if FFlagLuaAppHomeMomentVideoFallback then p1.accessContext else nil,
			trimStartTime = if FFlagLuaAppVideoPlayerTrimAndMusic then p1.trimStartTime else nil,
			trimEndTime = if FFlagLuaAppVideoPlayerTrimAndMusic then p1.trimEndTime else nil,
			musicAssetId = if FFlagLuaAppVideoPlayerTrimAndMusic then p1.musicAssetId else nil,
			musicStartTime = if FFlagLuaAppVideoPlayerTrimAndMusic then p1.musicStartTime else nil,
			thumbnail = p1.loadingImage,
			thumbnailComponentOverride = DefaultLoadingImageComponent,
			shouldStartPlayback = ExclusivePlaybackEnabled,
			muted = NoMuted,
			looped = Loop,
			disableActivation = NoDisableControls,
			hideCenterPlayButton = NoDisableControls,
			Size = UDim2.fromScale(1, 1),
			ScaleType = ScaleType,
			cornerRadius = p1.cornerRadius,
			onVideoLoaded = p1.onVideoLoaded,
			onVideoLooped = p1.onVideoLooped,
			onExclusiveVideoEnded = if FFlagPromptsVideoSheetSupport and v1 ~= nil then v1.onExclusiveVideoEnded else nil,
			onVideoLoadFailed = if FFlagPromptsVideoSheetSupport and v1 ~= nil then v1.onExclusiveVideoLoadFailed else nil,
			videoAnalyticsContext = UseMemoResult
		})
	else
		return nil
	end
end

local function StandaloneSduiVideoPlayer(Tbl)
	-- upvalues: Config (copy), VideoUtilsModule (copy), ReactModule (copy), SduiVideoPlayer (copy), normalizeAssetId (copy)
	local VideoAssetId: string = Tbl.videoAssetId
	local NormalizeAssetIdResult = normalizeAssetId(VideoAssetId)
	local NoDisableControls = Tbl.disableControls == nil or Tbl.disableControls
	local PlaybackBehavior = Tbl.playbackBehavior
	local IsPlaybackEnabledByClient = Tbl.isPlaybackEnabledByClient
	local UseExclusiveVideoPlaybackResult, UseExclusiveVideoPlaybackResult2 = VideoUtilsModule.useExclusiveVideoPlayback((if IsPlaybackEnabledByClient == nil then (PlaybackBehavior or Config.PlayWhenReady) == Config.PlayWhenReady else IsPlaybackEnabledByClient) and NormalizeAssetIdResult ~= nil, Tbl.sduiContext.appPage, if Tbl.loadingImage == nil then Tbl.defaultLoadingImageComponent ~= nil else Tbl.loadingImage ~= "" or Tbl.defaultLoadingImageComponent ~= nil, NormalizeAssetIdResult)
	local Copy = table.clone(Tbl)
	Copy.exclusivePlaybackEnabled = UseExclusiveVideoPlaybackResult
	Copy.onExclusiveVideoEnded = if NoDisableControls then UseExclusiveVideoPlaybackResult2 else nil
	Copy.onExclusiveVideoLoadFailed = UseExclusiveVideoPlaybackResult2
	
	return ReactModule.createElement(SduiVideoPlayer, Copy)
end

local function SduiVideoPlayerWithExclusivePlayback(p1)
	-- upvalues: ReactModule (copy), StandaloneSduiVideoPlayer (copy), SduiVideoPlayer (copy)
	if p1.isPlaybackEnabledByClient == nil then
		return ReactModule.createElement(StandaloneSduiVideoPlayer, p1)
	else
		return ReactModule.createElement(SduiVideoPlayer, p1)
	end
end

return if FFlagPromptsVideoSheetSupport then SduiVideoPlayerWithExclusivePlayback else SduiVideoPlayer