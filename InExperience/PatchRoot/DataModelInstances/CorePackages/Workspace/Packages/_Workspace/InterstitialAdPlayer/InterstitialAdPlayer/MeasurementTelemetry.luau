-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script.Parent
local _ = require(Parent.types)
local FFlagLuaAppInterstitialAdEndCardModule = require(Parent.Flags.FFlagLuaAppInterstitialAdEndCard)
local FFlagLuaAppInterstitialAdMeasurementSentCounterModule = require(Parent.Flags.FFlagLuaAppInterstitialAdMeasurementSentCounter)
local LuaAppInterstitialAdMeasurementThrottleHundredthsPercent = game:DefineFastInt("LuaAppInterstitialAdMeasurementThrottleHundredthsPercent", 10000)
local StandardizedFields = { Enum.TelemetryStandardizedField.AddOsInfo }
local ImmersiveAdInfo = {
	ImmersiveAdLoad = "An interstitial ad's video is downloaded and ready to play.",
	ImmersiveAdVideoProgress = "An interstitial ad reached 0 (impression), 25, 50, 75 or 100 percent of its video.",
	ImmersiveAdViewableImpression = "An interstitial ad played on screen for 2 continuous seconds.",
	ImmersiveAdVideoMute = "The user muted an interstitial ad.",
	ImmersiveAdVideoUnmute = "The user unmuted an interstitial ad.",
	ImmersiveAdVideoPause = "The user paused an interstitial ad.",
	ImmersiveAdVideoResume = "The user resumed an interstitial ad.",
	ImmersiveAdClickCTA = "The user tapped a clickable element of an interstitial ad.",
	ImmersiveAdVideoGenericError = "An interstitial ad failed to load, render or play.",
	ImmersiveAdUnload = "An interstitial ad left the screen.",
	ImmersiveAdEndCardClose = if FFlagLuaAppInterstitialAdEndCardModule then "An interstitial ad's end card closed: the user left it, or it joined the game by itself." else nil
}

local function makeConfig(EventName, Description)
	-- upvalues: LuaAppInterstitialAdMeasurementThrottleHundredthsPercent (copy)
	return {
		eventName = EventName,
		backends = { "EventIngest" },
		throttlingPercentage = LuaAppInterstitialAdMeasurementThrottleHundredthsPercent,
		lastUpdated = { 26, 11, 10 },
		description = Description
	}
end

local T = {}

for i, Value in ImmersiveAdInfo do
	T[i] = makeConfig(i, Value)
end
local Config = {
	eventName = "InterstitialAdMeasurementSentCounter",
	description = "Counts the interstitial ad's measurement events the player sends, by event name.",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 12, 3 }
}
local Module = {
	fieldsFor = function(p1, p2, p3, Client_event_timestamp)
		local Data = {
			ad_format = "Video2D",
			ad_instance_name = "InterstitialAd",
			universeid = string.format("%d", p3.universeId),
			placeid = string.format("%d", p3.placeId),
			client_event_timestamp = Client_event_timestamp,
			encrypted_ad_tracking_data = p2.trackingData.encryptedAdTrackingData,
			encryption_metadata = p2.trackingData.encryptionMetadata
		}
		
		if p3.playSessionId then
			Data.play_session_id = p3.playSessionId
		end
		for i, Field in p1.fields do
			Data[i] = Field
		end
		return Data
	end
}

function Module.createSink(TelemetryService, Callback)
	-- upvalues: T (copy), makeConfig (copy), StandardizedFields (copy), Module (copy), FFlagLuaAppInterstitialAdMeasurementSentCounterModule (copy), Config (copy)
	return function(p4, p5, p6)
		-- upvalues: TelemetryService (copy), T (upval), makeConfig (upval), StandardizedFields (upval), Module (upval), Callback (copy), FFlagLuaAppInterstitialAdMeasurementSentCounterModule (upval), Config (upval)
		TelemetryService:LogEvent(T[p4.name] or makeConfig(p4.name, p4.name), {
			standardizedFields = StandardizedFields,
			customFields = Module.fieldsFor(p4, p5, p6, Callback())
		})
		
		if FFlagLuaAppInterstitialAdMeasurementSentCounterModule then
			TelemetryService:LogCounter(Config, { customFields = { event_name = p4.name } }, 1)
		end
	end
end

return Module