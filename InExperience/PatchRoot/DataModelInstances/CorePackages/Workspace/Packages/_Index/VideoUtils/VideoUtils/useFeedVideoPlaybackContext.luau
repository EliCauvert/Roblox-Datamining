-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local ExperienceService = game:GetService("ExperienceService")
local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local UseNavigationFocusFunction = require(Parent.Navigation).useNavigationFocus
local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason
local FeedVideoPlaybackContextModule = require(script.Parent.FeedVideoPlaybackContext)
local VideoPlaybackCoordinatorModule = require(script.Parent.VideoPlaybackCoordinator)
local _ = require(script.Parent.VideoPlaybackDetectionMethod)
local _ = require(script.Parent.ViewportVideoAutoplayController)
local FFlagLuaAppSuppressVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSuppressVideoDetectorDuringScroll
local FFlagLuaAppVideoAutoplayFeedElection = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayFeedElection
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppSduiSearchResultsVideoPreview = require(Parent.SharedFlags).FFlagLuaAppSduiSearchResultsVideoPreview
local FFlagLuaAppVideoAutoplayPause = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayPause
local FFlagPromptsVideoSheetSupport = require(Parent.SharedFlags).FFlagPromptsVideoSheetSupport
local FFlagEnableOnScreenAPIIntegration = require(Parent.SharedFlags).FFlagEnableOnScreenAPIIntegration
local UseIsRouteOnScreen = if FFlagEnableOnScreenAPIIntegration then require(Parent.RobloxAppNavigation).useIsRouteOnScreen else nil

return function(p1, p2, p3, p4, Enabled, Enabled2)
	-- upvalues: FFlagEnableOnScreenAPIIntegration (copy), UseIsRouteOnScreen (copy), UseNavigationFocusFunction (copy), FFlagLuaAppSuppressVideoDetectorDuringScroll (copy), ResponsiveModule (copy), ReactModule (copy), FFlagLuaAppVideoAutoplayPause (copy), FeedVideoPlaybackContextModule (copy), FFlagLuaAppOneByTwoHoverIdleAutoplay (copy), FFlagLuaAppVideoAutoplayFeedElection (copy), FFlagLuaAppSduiSearchResultsVideoPreview (copy), FFlagPromptsVideoSheetSupport (copy), VideoPlaybackCoordinatorModule (copy), VideoEndReason (copy), AppLifecycleObserverService (copy), ExperienceService (copy)
	local UseIsRouteOnScreenResult = if FFlagEnableOnScreenAPIIntegration then UseIsRouteOnScreen() else UseNavigationFocusFunction()
	local IsUsePreferredInputResultMatch = if FFlagLuaAppSuppressVideoDetectorDuringScroll then ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Touch else nil
	local Enabled1 = nil
	local Callback = nil
	
	if FFlagLuaAppSuppressVideoDetectorDuringScroll then
		Enabled1, Callback = ReactModule.useState(false)
	end
	local IsEnabled = FFlagLuaAppVideoAutoplayPause and Enabled == true or nil
	local NoUseIsRouteOnScreenResult: boolean = (not FFlagLuaAppVideoAutoplayPause or not IsEnabled) and not UseIsRouteOnScreenResult
	local IsEnabled1: boolean = FFlagLuaAppSuppressVideoDetectorDuringScroll and Enabled1 == true
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FeedVideoPlaybackContextModule (upval), FFlagLuaAppOneByTwoHoverIdleAutoplay (upval), p1 (copy), FFlagLuaAppVideoAutoplayFeedElection (upval), p2 (copy), p3 (copy), FFlagLuaAppSduiSearchResultsVideoPreview (upval), p4 (copy)
		return FeedVideoPlaybackContextModule.new(if FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else p1, if FFlagLuaAppVideoAutoplayFeedElection then p2 else nil, if FFlagLuaAppOneByTwoHoverIdleAutoplay then p3 else nil, if FFlagLuaAppSduiSearchResultsVideoPreview then p4 else nil)
	end, {
		if FFlagLuaAppOneByTwoHoverIdleAutoplay then p3 else p1,
		if FFlagLuaAppVideoAutoplayFeedElection then p2 else nil,
		if FFlagLuaAppSduiSearchResultsVideoPreview then p4 else nil
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: NoUseIsRouteOnScreenResult (copy), FFlagLuaAppSuppressVideoDetectorDuringScroll (upval), IsEnabled1 (copy), UseMemoResult (copy), FeedVideoPlaybackContextModule (upval)
		return if NoUseIsRouteOnScreenResult or FFlagLuaAppSuppressVideoDetectorDuringScroll and IsEnabled1 then setmetatable({
			videoPlaybackCoordinator = UseMemoResult.videoPlaybackCoordinator,
			viewportVideoAutoplayController = UseMemoResult.viewportVideoAutoplayController,
			disablePlayback = not FFlagLuaAppSuppressVideoDetectorDuringScroll or NoUseIsRouteOnScreenResult or nil,
			disableDetectors = if FFlagLuaAppSuppressVideoDetectorDuringScroll and IsEnabled1 then true else nil
		}, FeedVideoPlaybackContextModule) else UseMemoResult
	end, {
		UseMemoResult,
		NoUseIsRouteOnScreenResult,
		if FFlagLuaAppSuppressVideoDetectorDuringScroll then IsEnabled1 else nil
	})
	
	if FFlagLuaAppVideoAutoplayPause then
		local IsEnabled2: boolean = Enabled2 == true or IsEnabled == true and not UseIsRouteOnScreenResult
		local UseRefResult = if FFlagPromptsVideoSheetSupport then ReactModule.useRef(IsEnabled2) else nil
		
		if FFlagPromptsVideoSheetSupport and UseRefResult then
			UseRefResult.current = IsEnabled2
		end
		ReactModule.useEffect(function()
			-- upvalues: UseMemoResult (copy), FFlagPromptsVideoSheetSupport (upval), IsEnabled2 (copy), VideoPlaybackCoordinatorModule (upval)
			local ViewportVideoAutoplayController = UseMemoResult.viewportVideoAutoplayController
			
			if ViewportVideoAutoplayController then
				ViewportVideoAutoplayController:setPaused(if FFlagPromptsVideoSheetSupport then IsEnabled2 or VideoPlaybackCoordinatorModule.isExclusiveHeld() else IsEnabled2)
			end
		end, {
			UseMemoResult.viewportVideoAutoplayController,
			IsEnabled2
		})
		
		if FFlagPromptsVideoSheetSupport then
			ReactModule.useEffect(function()
				-- upvalues: UseMemoResult (copy), UseRefResult (copy), VideoPlaybackCoordinatorModule (upval), VideoEndReason (upval)
				local ViewportVideoAutoplayController = UseMemoResult.viewportVideoAutoplayController
				
				return VideoPlaybackCoordinatorModule.registerFeedPauseHandler(function(p5)
					-- upvalues: UseRefResult (copy), ViewportVideoAutoplayController (copy), UseMemoResult (upval), VideoEndReason (upval)
					local Current = UseRefResult.current or p5
					
					if ViewportVideoAutoplayController then
						ViewportVideoAutoplayController:setPaused(Current)
						
						return
					end
					if Current then
						UseMemoResult.videoPlaybackCoordinator:reset(VideoEndReason.OverlayTakeover)
					end
				end)
			end, { UseMemoResult })
		end
	end
	if FFlagLuaAppOneByTwoHoverIdleAutoplay then
		ReactModule.useEffect(function()
			-- upvalues: UseMemoResult (copy), UseIsRouteOnScreenResult (copy)
			local ViewportVideoAutoplayController = UseMemoResult.viewportVideoAutoplayController
			
			if UseIsRouteOnScreenResult and ViewportVideoAutoplayController and ViewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay() then
				ViewportVideoAutoplayController:scheduleUpdateWinner("Y", nil, true)
			end
		end, {
			UseMemoResult.viewportVideoAutoplayController,
			UseIsRouteOnScreenResult
		})
	end
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult1 (copy), FFlagLuaAppSuppressVideoDetectorDuringScroll (upval), IsUsePreferredInputResultMatch (copy), Callback (ref)
		if UseMemoResult1.viewportVideoAutoplayController then
			if FFlagLuaAppSuppressVideoDetectorDuringScroll then
				UseMemoResult1.viewportVideoAutoplayController:setSuppressDetectorsDuringScroll(IsUsePreferredInputResultMatch == true)
			end
			UseMemoResult1.viewportVideoAutoplayController:onScrollStart()
		end
		if FFlagLuaAppSuppressVideoDetectorDuringScroll and IsUsePreferredInputResultMatch and Callback then
			Callback(true)
		end
	end, {
		UseMemoResult1.viewportVideoAutoplayController,
		if FFlagLuaAppSuppressVideoDetectorDuringScroll then IsUsePreferredInputResultMatch else nil
	})
	local UseResult1 = ReactModule.useCallback(function(p5)
		-- upvalues: FFlagLuaAppSuppressVideoDetectorDuringScroll (upval), Callback (ref), UseMemoResult1 (copy)
		if FFlagLuaAppSuppressVideoDetectorDuringScroll and Callback then
			Callback(false)
		end
		if UseMemoResult1.viewportVideoAutoplayController then
			UseMemoResult1.viewportVideoAutoplayController:onScrollSettled("Y", p5, nil)
		end
	end, { UseMemoResult1.viewportVideoAutoplayController })
	
	if FFlagLuaAppSuppressVideoDetectorDuringScroll then
		ReactModule.useEffect(function()
			-- upvalues: UseMemoResult1 (copy), IsUsePreferredInputResultMatch (copy), AppLifecycleObserverService (upval), VideoEndReason (upval), ExperienceService (upval)
			local ViewportVideoAutoplayController = UseMemoResult1.viewportVideoAutoplayController
			
			if not ViewportVideoAutoplayController or not IsUsePreferredInputResultMatch then return end
			local OnHideConnection = AppLifecycleObserverService.OnHide:Connect(function()
				-- upvalues: ViewportVideoAutoplayController (copy), VideoEndReason (upval)
				ViewportVideoAutoplayController:reset(VideoEndReason.AppBackgrounded)
			end)
			local RegisterForExperienceJoinResult = ExperienceService:RegisterForExperienceJoin(function()
				-- upvalues: ViewportVideoAutoplayController (copy), VideoEndReason (upval)
				ViewportVideoAutoplayController:reset(VideoEndReason.ExperienceLaunched)
			end)
			
			return function()
				-- upvalues: OnHideConnection (copy), RegisterForExperienceJoinResult (copy)
				OnHideConnection:Disconnect()
				RegisterForExperienceJoinResult:Disconnect()
			end
		end, {
			UseMemoResult1.viewportVideoAutoplayController,
			IsUsePreferredInputResultMatch
		})
	end
	return UseMemoResult1, UseResult, UseResult1
end