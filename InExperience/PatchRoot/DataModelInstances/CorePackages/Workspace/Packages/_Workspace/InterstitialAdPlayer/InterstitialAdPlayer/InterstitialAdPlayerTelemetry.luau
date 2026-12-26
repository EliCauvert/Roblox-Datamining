-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.9ms ]]

local TelemetryService = game:GetService("TelemetryService")
local _ = require(script.Parent.types)
local LuaAppInterstitialAdPlayerEventThrottleHundredthsPercent = game:DefineFastInt("LuaAppInterstitialAdPlayerEventThrottleHundredthsPercent", 0)
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}
local Config = { chip = "Chip", menu = "Menu", end_card = "EndCard" }

local function config(EventName, Description)
	-- upvalues: LuaAppInterstitialAdPlayerEventThrottleHundredthsPercent (copy)
	return {
		eventName = EventName,
		backends = { "EventIngest" },
		throttlingPercentage = LuaAppInterstitialAdPlayerEventThrottleHundredthsPercent,
		lastUpdated = { 26, 12, 10 },
		description = Description
	}
end

local InterstitialAdShown = config("InterstitialAdShown", "An interstitial ad's first frame showed.")
local InterstitialAdClosed = config("InterstitialAdClosed", "An interstitial ad ended, and why.")
local InterstitialAdSkip = config("InterstitialAdSkip", "Skip (or the end card's Play) showed or was tapped.")
local InterstitialAdBack = config("InterstitialAdBack", "Back showed, hid or was tapped.")
local InterstitialAdPause = config("InterstitialAdPause", "The user paused or resumed the ad.")
local InterstitialAdMute = config("InterstitialAdMute", "The user muted or unmuted the ad.")
local InterstitialAdOverflowMenu = config("InterstitialAdOverflowMenu", "The menu opened or was dismissed.")
local InterstitialAdWhyThisAd = config("InterstitialAdWhyThisAd", "Why this ad opened or closed.")
local InterstitialAdLearnMore = config("InterstitialAdLearnMore", "The user opened Why this ad's Learn more.")
local InterstitialAdReportAd = config("InterstitialAdReportAd", "Report ad opened, was filed or closed.")
local InterstitialAdPlusUpsell = config("InterstitialAdPlusUpsell", "The Plus upsell showed, opened or closed.")
local InterstitialAdClickout = config("InterstitialAdClickout", "The click-out browser opened or closed.")
local InterstitialAdEndCard = config("InterstitialAdEndCard", "The end card showed.")
local InterstitialAdAppBackgrounded = config("InterstitialAdAppBackgrounded", "The app went to the background during the ad.")
local InterstitialAdAppForegrounded = config("InterstitialAdAppForegrounded", "The app came back during the ad.")

local function sharedFields(p1, p2)
	return {
		playSessionId = p2.playSessionId,
		creativeAssetId = p1.creativeAssetId,
		universeId = string.format("%d", p2.universeId),
		placeId = string.format("%d", p2.placeId),
		clientEventTimestampMs = DateTime.now().UnixTimestampMillis
	}
end

local function send(InterstitialAdAppBackgrounded, p1, p2, Callback) --[[ Line: 77 | Recovered 15 calls inlined by the compiler ]]
	-- upvalues: sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
	local Success, Result = pcall(function()
		-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), Callback (copy), TelemetryService (upval), InterstitialAdAppBackgrounded (copy), StandardizedFields (upval)
		local SharedFieldsResult = sharedFields(p1, p2)
		
		if Callback then
			Callback(SharedFieldsResult)
		end
		TelemetryService:LogEvent(InterstitialAdAppBackgrounded, {
			standardizedFields = StandardizedFields,
			customFields = SharedFieldsResult
		})
	end)
	
	if not Success then
		warn(`InterstitialAdPlayer: couldn't send {InterstitialAdAppBackgrounded.eventName}: {Result}`)
	end
end

local Config1 = {
	skip = "Skip",
	join_experience = "EndCardPlay",
	close_button = "CloseButton",
	system_back = "SystemBack",
	completed_auto_close = "AutoJoin",
	plus_subscribed = "PlusSubscribed",
	error = "Error"
}

return {
	logShown = function(p1, p2)
		-- upvalues: InterstitialAdShown (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local v1 = nil
		send(InterstitialAdShown, p1, p2, v1)
	end,
	logClosed = function(p1, p2, p3)
		-- upvalues: InterstitialAdClosed (copy), Config1 (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local function v28(p4)
			-- upvalues: p3 (copy), Config1 (upval), p1 (copy)
			p4.closeReason = if p3 then Config1[p3] else nil
			p4.encryptedAdTrackingData = p1.trackingData.encryptedAdTrackingData
			p4.encryptionMetadata = p1.trackingData.encryptionMetadata
		end
		
		
		
		send(InterstitialAdClosed, p1, p2, v28)
	end,
	logSkip = function(p1, p2, Action)
		-- upvalues: InterstitialAdSkip (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local function v29(p3)
			-- upvalues: Action (copy)
			p3.action = Action
		end
		
		
		
		send(InterstitialAdSkip, p1, p2, v29)
	end,
	logBack = function(p1, p2, Action)
		-- upvalues: InterstitialAdBack (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local function v30(p3)
			-- upvalues: Action (copy)
			p3.action = Action
		end
		
		
		
		send(InterstitialAdBack, p1, p2, v30)
	end,
	logPause = function(p1, p2, ToggleOn)
		-- upvalues: InterstitialAdPause (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local function v31(p3)
			-- upvalues: ToggleOn (copy)
			p3.action = "Clicked"
			p3.toggleOn = ToggleOn
		end
		
		
		
		send(InterstitialAdPause, p1, p2, v31)
	end,
	logMute = function(p1, p2, ToggleOn)
		-- upvalues: InterstitialAdMute (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local function v32(p3)
			-- upvalues: ToggleOn (copy)
			p3.action = "Clicked"
			p3.toggleOn = ToggleOn
		end
		
		
		
		send(InterstitialAdMute, p1, p2, v32)
	end,
	logOverflowMenu = function(p1, p2, Action)
		-- upvalues: InterstitialAdOverflowMenu (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local function v33(p3)
			-- upvalues: Action (copy)
			p3.action = Action
		end
		
		
		
		send(InterstitialAdOverflowMenu, p1, p2, v33)
	end,
	logWhyThisAd = function(p1, p2, Action)
		-- upvalues: InterstitialAdWhyThisAd (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local function v34(p3)
			-- upvalues: Action (copy)
			p3.action = Action
		end
		
		
		
		send(InterstitialAdWhyThisAd, p1, p2, v34)
	end,
	logLearnMore = function(p1, p2)
		-- upvalues: InterstitialAdLearnMore (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local function v35(p3)
			p3.action = "Clicked"
		end
		
		
		
		send(InterstitialAdLearnMore, p1, p2, v35)
	end,
	logReportAd = function(p1, p2, Action)
		-- upvalues: InterstitialAdReportAd (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local function v36(p3)
			-- upvalues: Action (copy)
			p3.action = Action
		end
		
		
		
		send(InterstitialAdReportAd, p1, p2, v36)
	end,
	logPlusUpsell = function(p1, p2, Action, p3)
		-- upvalues: InterstitialAdPlusUpsell (copy), Config (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local function v37(p4)
			-- upvalues: Action (copy), p3 (copy), Config (upval)
			p4.action = Action
			p4.upsellSource = if p3 then Config[p3] else nil
		end
		
		
		
		send(InterstitialAdPlusUpsell, p1, p2, v37)
	end,
	logClickout = function(p1, p2, Action)
		-- upvalues: InterstitialAdClickout (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local function v38(p3)
			-- upvalues: Action (copy)
			p3.action = Action
		end
		
		
		
		send(InterstitialAdClickout, p1, p2, v38)
	end,
	logEndCard = function(p1, p2)
		-- upvalues: InterstitialAdEndCard (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local function v39(p3)
			p3.action = "Shown"
		end
		
		
		
		send(InterstitialAdEndCard, p1, p2, v39)
	end,
	logAppBackgrounded = function(p1, p2)
		-- upvalues: InterstitialAdAppBackgrounded (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local v1 = nil
		send(InterstitialAdAppBackgrounded, p1, p2, v1)
	end,
	logAppForegrounded = function(p1, p2)
		-- upvalues: InterstitialAdAppForegrounded (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy), send (copy)
		local v1 = nil
		send(InterstitialAdAppForegrounded, p1, p2, v1)
	end
}