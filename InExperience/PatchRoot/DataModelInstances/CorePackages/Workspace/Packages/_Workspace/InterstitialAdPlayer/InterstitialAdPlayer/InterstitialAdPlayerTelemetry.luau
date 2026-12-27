local TelemetryService = game:GetService("TelemetryService")
local _ = require(script.Parent.types)
local LuaAppInterstitialAdPlayerEventThrottleHundredthsPercent = game:DefineFastInt("LuaAppInterstitialAdPlayerEventThrottleHundredthsPercent", 0)
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}
local config = { chip = "Chip", menu = "Menu", end_card = "EndCard" }

local function config1(EventName, Description)
	-- upvalues: LuaAppInterstitialAdPlayerEventThrottleHundredthsPercent (copy)
	return {
		eventName = EventName,
		backends = { "EventIngest" },
		throttlingPercentage = LuaAppInterstitialAdPlayerEventThrottleHundredthsPercent,
		lastUpdated = { 26, 12, 10 },
		description = Description
	}
end

local InterstitialAdShown = config1("InterstitialAdShown", "An interstitial ad's first frame showed.")
local InterstitialAdClosed = config1("InterstitialAdClosed", "An interstitial ad ended, and why.")
local InterstitialAdSkip = config1("InterstitialAdSkip", "Skip (or the end card's Play) showed or was tapped.")
local InterstitialAdBack = config1("InterstitialAdBack", "Back showed, hid or was tapped.")
local InterstitialAdPause = config1("InterstitialAdPause", "The user paused or resumed the ad.")
local InterstitialAdMute = config1("InterstitialAdMute", "The user muted or unmuted the ad.")
local InterstitialAdOverflowMenu = config1("InterstitialAdOverflowMenu", "The menu opened or was dismissed.")
local InterstitialAdWhyThisAd = config1("InterstitialAdWhyThisAd", "Why this ad opened or closed.")
local InterstitialAdLearnMore = config1("InterstitialAdLearnMore", "The user opened Why this ad's Learn more.")
local InterstitialAdReportAd = config1("InterstitialAdReportAd", "Report ad opened, was filed or closed.")
local InterstitialAdPlusUpsell = config1("InterstitialAdPlusUpsell", "The Plus upsell showed, opened or closed.")
local InterstitialAdClickout = config1("InterstitialAdClickout", "The click-out browser opened or closed.")
local InterstitialAdEndCard = config1("InterstitialAdEndCard", "The end card showed.")
local InterstitialAdAppBackgrounded = config1("InterstitialAdAppBackgrounded", "The app went to the background during the ad.")
local InterstitialAdAppForegrounded = config1("InterstitialAdAppForegrounded", "The app came back during the ad.")

local function sharedFields(p1, p2)
	return {
		playSessionId = p2.playSessionId,
		creativeAssetId = p1.creativeAssetId,
		universeId = string.format("%d", p2.universeId),
		placeId = string.format("%d", p2.placeId),
		clientEventTimestampMs = DateTime.now().UnixTimestampMillis
	}
end

local function _(p1, p2, p3, p4)
	-- upvalues: sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
	local Success, Result = pcall(function()
		-- upvalues: sharedFields (upval), p2 (copy), p3 (copy), p4 (copy), TelemetryService (upval), p1 (copy), StandardizedFields (upval)
		local CustomFields = sharedFields(p2, p3)
		
		if p4 then
			p4(CustomFields)
		end
		TelemetryService:LogEvent(p1, {
			standardizedFields = StandardizedFields,
			customFields = CustomFields
		})
	end)
	
	if not Success then
		warn(`InterstitialAdPlayer: couldn't send {p4.eventName}: {Result}`)
	end
end

local config2 = {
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
		-- upvalues: InterstitialAdShown (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local v1 = nil
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v1 (copy), TelemetryService (upval), InterstitialAdShown (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v1 then
				v1(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdShown, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdShown.eventName}: {Result}`)
		end
	end,
	logClosed = function(p1, p2, p3)
		-- upvalues: InterstitialAdClosed (copy), config2 (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local function v30(p4)
			-- upvalues: p3 (copy), config2 (upval), p1 (copy)
			p4.closeReason = if p3 then config2[p3] else nil
			p4.encryptedAdTrackingData = p1.trackingData.encryptedAdTrackingData
			p4.encryptionMetadata = p1.trackingData.encryptionMetadata
		end
		
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v30 (copy), TelemetryService (upval), InterstitialAdClosed (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v30 then
				v30(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdClosed, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdClosed.eventName}: {Result}`)
		end
	end,
	logSkip = function(p1, p2, Action)
		-- upvalues: InterstitialAdSkip (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local function v33(p3)
			-- upvalues: Action (copy)
			p3.action = Action
		end
		
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v33 (copy), TelemetryService (upval), InterstitialAdSkip (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v33 then
				v33(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdSkip, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdSkip.eventName}: {Result}`)
		end
	end,
	logBack = function(p1, p2, Action)
		-- upvalues: InterstitialAdBack (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local function v36(p3)
			-- upvalues: Action (copy)
			p3.action = Action
		end
		
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v36 (copy), TelemetryService (upval), InterstitialAdBack (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v36 then
				v36(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdBack, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdBack.eventName}: {Result}`)
		end
	end,
	logPause = function(p1, p2, ToggleOn)
		-- upvalues: InterstitialAdPause (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local function v39(p3)
			-- upvalues: ToggleOn (copy)
			p3.action = "Clicked"
			p3.toggleOn = ToggleOn
		end
		
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v39 (copy), TelemetryService (upval), InterstitialAdPause (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v39 then
				v39(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdPause, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdPause.eventName}: {Result}`)
		end
	end,
	logMute = function(p1, p2, ToggleOn)
		-- upvalues: InterstitialAdMute (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local function v42(p3)
			-- upvalues: ToggleOn (copy)
			p3.action = "Clicked"
			p3.toggleOn = ToggleOn
		end
		
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v42 (copy), TelemetryService (upval), InterstitialAdMute (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v42 then
				v42(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdMute, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdMute.eventName}: {Result}`)
		end
	end,
	logOverflowMenu = function(p1, p2, Action)
		-- upvalues: InterstitialAdOverflowMenu (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local function v45(p3)
			-- upvalues: Action (copy)
			p3.action = Action
		end
		
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v45 (copy), TelemetryService (upval), InterstitialAdOverflowMenu (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v45 then
				v45(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdOverflowMenu, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdOverflowMenu.eventName}: {Result}`)
		end
	end,
	logWhyThisAd = function(p1, p2, Action)
		-- upvalues: InterstitialAdWhyThisAd (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local function v48(p3)
			-- upvalues: Action (copy)
			p3.action = Action
		end
		
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v48 (copy), TelemetryService (upval), InterstitialAdWhyThisAd (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v48 then
				v48(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdWhyThisAd, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdWhyThisAd.eventName}: {Result}`)
		end
	end,
	logLearnMore = function(p1, p2)
		-- upvalues: InterstitialAdLearnMore (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local function v51(p3)
			p3.action = "Clicked"
		end
		
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v51 (copy), TelemetryService (upval), InterstitialAdLearnMore (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v51 then
				v51(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdLearnMore, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdLearnMore.eventName}: {Result}`)
		end
	end,
	logReportAd = function(p1, p2, Action)
		-- upvalues: InterstitialAdReportAd (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local function v54(p3)
			-- upvalues: Action (copy)
			p3.action = Action
		end
		
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v54 (copy), TelemetryService (upval), InterstitialAdReportAd (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v54 then
				v54(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdReportAd, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdReportAd.eventName}: {Result}`)
		end
	end,
	logPlusUpsell = function(p1, p2, Action, p3)
		-- upvalues: InterstitialAdPlusUpsell (copy), config (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local function v57(p4)
			-- upvalues: Action (copy), p3 (copy), config (upval)
			p4.action = Action
			p4.upsellSource = if p3 then config[p3] else nil
		end
		
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v57 (copy), TelemetryService (upval), InterstitialAdPlusUpsell (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v57 then
				v57(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdPlusUpsell, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdPlusUpsell.eventName}: {Result}`)
		end
	end,
	logClickout = function(p1, p2, Action)
		-- upvalues: InterstitialAdClickout (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local function v60(p3)
			-- upvalues: Action (copy)
			p3.action = Action
		end
		
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v60 (copy), TelemetryService (upval), InterstitialAdClickout (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v60 then
				v60(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdClickout, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdClickout.eventName}: {Result}`)
		end
	end,
	logEndCard = function(p1, p2)
		-- upvalues: InterstitialAdEndCard (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local function v63(p3)
			p3.action = "Shown"
		end
		
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v63 (copy), TelemetryService (upval), InterstitialAdEndCard (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v63 then
				v63(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdEndCard, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdEndCard.eventName}: {Result}`)
		end
	end,
	logAppBackgrounded = function(p1, p2)
		-- upvalues: InterstitialAdAppBackgrounded (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local v1 = nil
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), v1 (copy), TelemetryService (upval), InterstitialAdAppBackgrounded (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if v1 then
				v1(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdAppBackgrounded, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdAppBackgrounded.eventName}: {Result}`)
		end
	end,
	logAppForegrounded = function(p1, p2)
		-- upvalues: InterstitialAdAppForegrounded (copy), sharedFields (copy), TelemetryService (copy), StandardizedFields (copy)
		local Callback = nil
		local Success, Result = pcall(function()
			-- upvalues: sharedFields (upval), p1 (copy), p2 (copy), Callback (copy), TelemetryService (upval), InterstitialAdAppForegrounded (copy), StandardizedFields (upval)
			local CustomFields = sharedFields(p1, p2)
			
			if Callback then
				Callback(CustomFields)
			end
			TelemetryService:LogEvent(InterstitialAdAppForegrounded, {
				standardizedFields = StandardizedFields,
				customFields = CustomFields
			})
		end)
		
		if not Success then
			warn(`InterstitialAdPlayer: couldn't send {InterstitialAdAppForegrounded.eventName}: {Result}`)
		end
	end
}