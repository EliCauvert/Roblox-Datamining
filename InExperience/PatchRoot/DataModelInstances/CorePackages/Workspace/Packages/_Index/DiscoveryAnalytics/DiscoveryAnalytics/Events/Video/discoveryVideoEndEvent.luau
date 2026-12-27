local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local TModule = require(Parent.t)
local GetVideoEventParamsValidatorModule = require(script.Parent.getVideoEventParamsValidator)
local VideoEventInterfaceKeyModule = require(script.Parent.VideoEventInterfaceKey)
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local StrictInterfaceResult = if FFlagLuaAppEnableNxMRoduxApportioning then TModule.strictInterface({
	videoAssetId = TModule.string,
	videoPlaybackSessionId = TModule.string,
	endReason = TModule.string,
	playbackTime = TModule.number,
	gameSetTypeId = TModule.optional(TModule.string),
	sortPos = TModule.optional(TModule.number),
	targetUniverseId = TModule.optional(TModule.string),
	nativeAdData = TModule.string,
	tileType = TModule.string,
	contentType = TModule.optional(TModule.string)
}) else nil
local StrictInterfaceResult1 = if FFlagLuaAppEnableNxMRoduxApportioning then TModule.strictInterface({
	videoAssetId = TModule.string,
	videoPlaybackSessionId = TModule.string,
	endReason = TModule.string,
	playbackTime = TModule.number,
	universeId = TModule.string,
	rootPlaceId = TModule.string,
	gameSetTypeId = TModule.optional(TModule.string),
	sortPos = TModule.optional(TModule.number),
	targetUniverseId = TModule.optional(TModule.string),
	nativeAdData = TModule.string,
	tileType = TModule.string,
	contentType = TModule.optional(TModule.string)
}) else nil
local config = {
	[VideoEventInterfaceKeyModule.DefaultGameTile] = TModule.strictInterface({
		videoAssetId = TModule.string,
		videoPlaybackSessionId = TModule.string,
		endReason = TModule.string,
		playbackTime = TModule.number,
		universeId = TModule.string,
		rootPlaceId = TModule.string,
		gameSetTypeId = TModule.optional(TModule.string),
		sortPos = TModule.optional(TModule.number),
		targetUniverseId = TModule.optional(TModule.string),
		nativeAdData = TModule.optional(TModule.string),
		tileType = TModule.optional(TModule.string),
		contentType = TModule.optional(TModule.string),
		isMoment = if require(Parent.SharedFlags).FFlagLuaAppDiscoveryMomentVideoTelemetry then TModule.optional(TModule.boolean) else nil
	}),
	[VideoEventInterfaceKeyModule.OneByTwoTileAdLink] = if FFlagLuaAppEnableNxMRoduxApportioning then StrictInterfaceResult else nil,
	[VideoEventInterfaceKeyModule.OneByTwoTileGame] = if FFlagLuaAppEnableNxMRoduxApportioning then StrictInterfaceResult1 else nil
}
local config1 = {
	eventName = "discoveryVideoEnd",
	description = "Fire when discovery video stops playing",
	links = "",
	backends = {
		LoggingProtocolModule.TelemetryBackends.Points,
		LoggingProtocolModule.TelemetryBackends.EventIngest
	},
	throttlingPercentage = game:DefineFastInt("DiscoveryVideoEndEventHundredthsPercent", 0),
	lastUpdated = { 25, 4, 23 }
}

return function(p1, p2)
	-- upvalues: GetVideoEventParamsValidatorModule (copy), config (copy), DiscoveryEventErrorLogger (copy), LoggingProtocolModule (copy), config1 (copy)
	local VideoEventParamsValidatorModule = GetVideoEventParamsValidatorModule(p2)
	local Entry = config[VideoEventParamsValidatorModule]
	
	if Entry == nil then
		DiscoveryEventErrorLogger.reportError("DiscoveryVideoEndEventMissingInterface", "No validator registered for video event interface key", { interfaceKey = VideoEventParamsValidatorModule })
	else
		local EntryResult, EntryResult2 = Entry(p2)
		
		if not EntryResult then
			DiscoveryEventErrorLogger.reportError("DiscoveryVideoEndEventInvalidInterface", EntryResult2)
		end
	end
	LoggingProtocolModule.default:logRobloxTelemetryEvent(config1, {
		Enum.TelemetryStandardizedField.AddSessionInfo,
		Enum.TelemetryStandardizedField.AddOsInfo
	}, p2, p1)
end