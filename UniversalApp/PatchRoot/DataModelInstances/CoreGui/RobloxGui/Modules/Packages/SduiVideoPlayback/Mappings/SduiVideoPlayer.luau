local FindAnalyticsFieldInAncestorsModule = require(script:FindFirstAncestor("SduiVideoPlayback").Parent.SduiBuilder.findAnalyticsFieldInAncestors)

local function _(p1, p2): string
	-- upvalues: FindAnalyticsFieldInAncestorsModule (copy)
	local AnalyticsFieldInAncestorsModule = FindAnalyticsFieldInAncestorsModule(p1, p2)
	
	return if AnalyticsFieldInAncestorsModule == nil then "" else tostring(AnalyticsFieldInAncestorsModule)
end

return table.freeze({
	inputs = function(p1, p2)
		-- upvalues: FindAnalyticsFieldInAncestorsModule (copy)
		local PropsResult = p1.props(p2)
		local AnalyticsContext = PropsResult.analyticsContext
		local Source = FindAnalyticsFieldInAncestorsModule("source", AnalyticsContext)
		local Text: string = if Source == nil then "" else tostring(Source)
		local SourceId = FindAnalyticsFieldInAncestorsModule("sourceId", AnalyticsContext)
		
		return {
			videoAssetId = PropsResult.videoAssetId,
			accessContext = PropsResult.accessContext,
			trimStartTime = PropsResult.trimStartTime,
			trimEndTime = PropsResult.trimEndTime,
			musicAssetId = PropsResult.musicAssetId,
			musicStartTime = PropsResult.musicStartTime,
			loop = PropsResult.loop,
			muted = PropsResult.muted,
			playbackBehavior = PropsResult.playbackBehavior,
			disableControls = PropsResult.disableControls,
			loadingImage = PropsResult.loadingImage,
			scaleType = PropsResult.scaleType,
			cornerRadius = PropsResult.cornerRadius,
			isPlaybackEnabledByClient = PropsResult.isPlaybackEnabledByClient,
			appPage = p1.sduiContext(false).appPage,
			onVideoLoaded = PropsResult.onVideoLoaded,
			onVideoEnded = PropsResult.onVideoEnded,
			onVideoLooped = PropsResult.onVideoLooped,
			source = Text,
			sourceId = if SourceId == nil then "" else tostring(SourceId)
		}
	end
})