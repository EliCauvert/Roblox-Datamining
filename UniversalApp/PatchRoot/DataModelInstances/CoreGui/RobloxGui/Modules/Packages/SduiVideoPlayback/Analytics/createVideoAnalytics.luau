local SduiVideoPlayback = script:FindFirstAncestor("SduiVideoPlayback")
local _ = SduiVideoPlayback.Parent
local SduiVideoPlaybackErrorsModule = require(SduiVideoPlayback.Generated.SduiVideoPlaybackErrors)
local VideoPlaybackTelemetryModule = require(SduiVideoPlayback.Generated.VideoPlaybackTelemetry)

return function(p1)
	-- upvalues: SduiVideoPlaybackErrorsModule (copy), VideoPlaybackTelemetryModule (copy)
	local function entryWithAsset(p2, Index)
		-- upvalues: p1 (copy), SduiVideoPlaybackErrorsModule (upval)
		if Index == nil and p1.isIndexIgnored ~= true then
			return nil, nil
		end
		local EntryAtResult = p1.entryAt(Index)
		
		if EntryAtResult == nil then
			SduiVideoPlaybackErrorsModule.report("missingAnalyticsEntry", `{p2} requires a valid entry`, { index = Index })
			
			return nil, nil
		end
		local VideoAssetId = EntryAtResult.videoAssetId
		
		if VideoAssetId == nil then
			SduiVideoPlaybackErrorsModule.report("missingAnalyticsVideoAssetId", `{p2} requires a valid videoAssetId`, { index = Index })
			
			return nil, nil
		else
			return EntryAtResult, VideoAssetId
		end
	end
	
	return {
		reportVideoPlay = function(Index, p2)
			-- upvalues: entryWithAsset (copy), VideoPlaybackTelemetryModule (upval), p1 (copy)
			local ReportVideoPlay, ReportVideoPlay2 = entryWithAsset("reportVideoPlay", Index)
			
			if ReportVideoPlay ~= nil and ReportVideoPlay2 ~= nil then
				VideoPlaybackTelemetryModule.sendDiscoveryVideoPlay(p1.pageContext, {
					videoAssetId = ReportVideoPlay2,
					videoPlaybackSessionId = p2 or "INVALID_SESSION_ID",
					universeId = ReportVideoPlay.universeId,
					rootPlaceId = ReportVideoPlay.rootPlaceId,
					gameSetTypeId = ReportVideoPlay.gameSetTypeId or p1.gameSetTypeId,
					sortPos = ReportVideoPlay.sortPos or p1.sortPos,
					nativeAdData = ReportVideoPlay.nativeAdData,
					tileType = ReportVideoPlay.tileType,
					contentType = ReportVideoPlay.contentType,
					isMoment = ReportVideoPlay.isMoment
				})
				
				return
			end
		end,
		reportVideoLoad = function(Index, p2, TotalDuration, LoadTime)
			-- upvalues: entryWithAsset (copy), SduiVideoPlaybackErrorsModule (upval), p1 (copy), VideoPlaybackTelemetryModule (upval)
			local ReportVideoLoad, ReportVideoLoad2 = entryWithAsset("reportVideoLoad", Index)
			
			if ReportVideoLoad == nil or ReportVideoLoad2 == nil then return end
			local IsAdLink = ReportVideoLoad.contentType == "AdLink"
			
			if ReportVideoLoad.universeId == nil and not IsAdLink then
				SduiVideoPlaybackErrorsModule.report("missingVideoUniverse", `reportVideoLoad: entry at index {Index} is missing universeId for unified "load" on page "{p0.pageContext}"`, { index = Index, pageContext = p1.pageContext })
			end
			local P6 = p2 or "INVALID_SESSION_ID"
			VideoPlaybackTelemetryModule.sendDiscoveryVideoLoadEvent(p1.pageContext, {
				videoAssetId = ReportVideoLoad2,
				videoPlaybackSessionId = P6,
				totalDuration = TotalDuration,
				loadTime = LoadTime,
				universeId = ReportVideoLoad.universeId,
				rootPlaceId = ReportVideoLoad.rootPlaceId,
				gameSetTypeId = ReportVideoLoad.gameSetTypeId or p1.gameSetTypeId,
				sortPos = ReportVideoLoad.sortPos or p1.sortPos,
				nativeAdData = ReportVideoLoad.nativeAdData,
				tileType = ReportVideoLoad.tileType,
				contentType = ReportVideoLoad.contentType,
				isMoment = ReportVideoLoad.isMoment
			})
			
			if IsAdLink or ReportVideoLoad.universeId ~= nil then
				VideoPlaybackTelemetryModule.sendVideoEngagementEvent(p1.pageContext, {
					videoEngagementEventType = "VIDEO_ACTION",
					actionType = "load",
					videoAssetId = ReportVideoLoad2,
					source = if IsAdLink then "adLink" else "universe",
					sourceId = if IsAdLink then tostring(ReportVideoLoad.clickoutUrl) else tostring(ReportVideoLoad.universeId),
					playbackSessionId = P6,
					loadTime = LoadTime
				})
			end
		end,
		reportVideoLoop = function(Index, p3)
			-- upvalues: entryWithAsset (copy), VideoPlaybackTelemetryModule (upval), p1 (copy)
			local ReportVideoLoop, ReportVideoLoop2 = entryWithAsset("reportVideoLoop", Index)
			
			if ReportVideoLoop ~= nil and ReportVideoLoop2 ~= nil then
				VideoPlaybackTelemetryModule.sendDiscoveryVideoLoop(p1.pageContext, {
					videoAssetId = ReportVideoLoop2,
					videoPlaybackSessionId = p3 or "INVALID_SESSION_ID",
					universeId = ReportVideoLoop.universeId,
					rootPlaceId = ReportVideoLoop.rootPlaceId,
					gameSetTypeId = ReportVideoLoop.gameSetTypeId or p1.gameSetTypeId,
					sortPos = ReportVideoLoop.sortPos or p1.sortPos,
					nativeAdData = ReportVideoLoop.nativeAdData,
					tileType = ReportVideoLoop.tileType,
					contentType = ReportVideoLoop.contentType,
					isMoment = ReportVideoLoop.isMoment
				})
				
				return
			end
		end,
		reportVideoEnd = function(Index, EndReason, p3, PlaybackTime, TargetUniverseId)
			-- upvalues: entryWithAsset (copy), VideoPlaybackTelemetryModule (upval), p1 (copy)
			local ReportVideoEnd, ReportVideoEnd2 = entryWithAsset("reportVideoEnd", Index)
			
			if ReportVideoEnd ~= nil and ReportVideoEnd2 ~= nil then
				VideoPlaybackTelemetryModule.sendDiscoveryVideoEnd(p1.pageContext, {
					videoAssetId = ReportVideoEnd2,
					videoPlaybackSessionId = p3 or "INVALID_SESSION_ID",
					endReason = EndReason,
					playbackTime = PlaybackTime,
					universeId = ReportVideoEnd.universeId,
					rootPlaceId = ReportVideoEnd.rootPlaceId,
					gameSetTypeId = ReportVideoEnd.gameSetTypeId or p1.gameSetTypeId,
					sortPos = ReportVideoEnd.sortPos or p1.sortPos,
					targetUniverseId = TargetUniverseId,
					nativeAdData = ReportVideoEnd.nativeAdData,
					tileType = ReportVideoEnd.tileType,
					contentType = ReportVideoEnd.contentType,
					isMoment = ReportVideoEnd.isMoment
				})
				
				return
			end
		end
	}
end