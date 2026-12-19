local VideoPlaybackTelemetryModule = require(script:FindFirstAncestor("SduiVideoPlayback").Generated.VideoPlaybackTelemetry)

return function(PageContext, UniverseId)
	-- upvalues: VideoPlaybackTelemetryModule (copy)
	return function(p1)
		-- upvalues: VideoPlaybackTelemetryModule (upval), PageContext (copy), UniverseId (copy)
		VideoPlaybackTelemetryModule.sendEdpVideoPreviewBlockingStatus({
			pageContext = PageContext,
			universeId = UniverseId,
			isBlockedByManufacturer = p1.isBlockedByManufacturer,
			isBlockedByDevice = p1.isBlockedByDevice,
			isBlockedByMaxMemory = p1.isBlockedByMaxMemory,
			isBlockedByAvailableRam = p1.isBlockedByAvailableRam,
			availableRam = p1.availableRam
		})
	end
end