local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local CreateVideoBlockingReportModule = require(Parent.SduiVideoPlayback.Analytics.createVideoBlockingReport)
local ShouldAutoplayVideoModule = require(Parent.SduiVideoPlayback.DevicePlayback.shouldAutoplayVideo)
local CreateGameTileVideoAnalyticsModule = require(DiscoverySdui.Analytics.createGameTileVideoAnalytics)

return table.freeze({
	build = function(p1, p2, VideoKey)
		-- upvalues: CreateVideoBlockingReportModule (copy), HostFlagsModule (copy), CreateGameTileVideoAnalyticsModule (copy), ShouldAutoplayVideoModule (copy)
		local PropsResult = p1.props(p2)
		local SduiContextResult = p1.sduiContext(p2)
		local AppPage = SduiContextResult.appPage or "Unknown"
		local VideoBlockingReportModule = CreateVideoBlockingReportModule(AppPage, PropsResult.universeId)
		
		return {
			itemIndex = nil,
			isUserIntentCandidate = false,
			videoKey = VideoKey,
			playback = SduiContextResult.videoPlaybackContext,
			dwellSec = HostFlagsModule().FIntLuaAppGameTileVideoDwellTimeInSec,
			analytics = CreateGameTileVideoAnalyticsModule(PropsResult.analyticsContext, {
				pageContext = AppPage,
				universeId = PropsResult.universeId,
				placeId = PropsResult.placeId
			}),
			canDevicePlay = function()
				-- upvalues: ShouldAutoplayVideoModule (upval), VideoBlockingReportModule (copy)
				return ShouldAutoplayVideoModule(VideoBlockingReportModule)
			end
		}
	end,
	playerInputs = function(p1, p2, Config, IsPlaybackEnabledByClient, OnVideoEnded)
		-- upvalues: CreateGameTileVideoAnalyticsModule (copy), GetStoreModule (copy)
		local PropsResult = p1.props(p2)
		local GameTileVideoAnalyticsModule = CreateGameTileVideoAnalyticsModule(PropsResult.analyticsContext, {
			pageContext = p1.sduiContext(p2).appPage or "Unknown",
			universeId = PropsResult.universeId,
			placeId = PropsResult.placeId
		})
		
		local function _()
			-- upvalues: p1 (copy)
			local VideoPlaybackContext = p1.sduiContext(false).videoPlaybackContext
			
			return if VideoPlaybackContext then VideoPlaybackContext.videoPlaybackCoordinator:currentPlaybackSessionId() else nil
		end
		
		return {
			debugName = "SduiGameVideoThumbnail.VideoPlayer",
			config = Config,
			sduiContext = p1.sduiContext(p2),
			extraLocalProps = {
				cornerRadius = PropsResult.cornerRadius or GetStoreModule().getTokens(p2).Radius.Medium,
				onVideoLoaded = function(p3, p4)
					-- upvalues: GameTileVideoAnalyticsModule (copy), p1 (copy)
					local VideoPlaybackContext = p1.sduiContext(false).videoPlaybackContext
					GameTileVideoAnalyticsModule.reportVideoLoad(nil, if VideoPlaybackContext then VideoPlaybackContext.videoPlaybackCoordinator:currentPlaybackSessionId() else nil, p3, p4)
				end,
				onVideoEnded = OnVideoEnded,
				onVideoLooped = function()
					-- upvalues: GameTileVideoAnalyticsModule (copy), p1 (copy)
					local ReportVideoLoopFunction: (any, any) -> () = GameTileVideoAnalyticsModule.reportVideoLoop
					
					if ReportVideoLoopFunction ~= nil then
						local VideoPlaybackContext = p1.sduiContext(false).videoPlaybackContext
						ReportVideoLoopFunction(nil, if VideoPlaybackContext then VideoPlaybackContext.videoPlaybackCoordinator:currentPlaybackSessionId() else nil)
					end
				end
			},
			extraLocalPropSignals = { isPlaybackEnabledByClient = IsPlaybackEnabledByClient }
		}
	end
})