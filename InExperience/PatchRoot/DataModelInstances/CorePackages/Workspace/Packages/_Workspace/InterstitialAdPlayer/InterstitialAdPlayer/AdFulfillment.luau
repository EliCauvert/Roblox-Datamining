local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.types)

local function _(p1)
	return if type(p1) == "string" and p1 ~= "" then p1 else nil
end

local _ = function(Value: number): number
	return if type(Value) == "number" then if Value < 0 then math.ceil(Value) else math.floor(Value) else 0
end

local _ = function(Value: number): number
	return math.max(if type(Value) == "number" then if Value < 0 then math.ceil(Value) else math.floor(Value) else 0, 0) / 1000
end

local _ = function(Value: number)
	local Ceiled: number = if type(Value) == "number" then if Value < 0 then math.ceil(Value) else math.floor(Value) else 0
	
	return if Ceiled > 0 then string.format("rbxassetid://%d", Ceiled) else nil
end

local function displayDomain(DisplayUrl)
	local Text = if type(DisplayUrl) == "string" and DisplayUrl ~= "" then DisplayUrl else nil
	
	if Text == nil then
		return nil
	else
		local Match: string = if string.find(Text, "^%a[%w+.-]*://") then string.match(Text, "^%a[%w+.-]*://([^/?#]+)") else string.match(Text, "^([^/?#]+)")
		
		return if type(Match) == "string" and Match ~= "" then Match else nil
	end
end

local _ = function(p1)
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, p1)
	
	return if Success and type(Result) == "table" then Result else nil
end

local config = {
	eventName = "InterstitialAdFulfillmentConfigCounter",
	description = "\t\tCounts the interstitial ads the engine passed serving's adFulfillmentJson with, by where the player built the\n\t\tconfig from. Custom field \"outcome\": fulfillment (the JSON), or the engine's own fields because the JSON\n\t\tdoesn't decode to an object (not_object) or has no creative (no_creative) or tracking data (no_tracking_data).\n\t",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 12, 17 }
}
local config1 = {
	not_object = "isn't a JSON object",
	no_creative = "has no firstPartyVideoAdCreativeData",
	no_tracking_data = "has no encryptedAdTrackingData"
}

local function engineConfig(p1, p2)
	-- upvalues: config1 (copy)
	warn(`InterstitialAdPlayer: the ad's fulfillment {config1[p4]}, so the player uses the engine's fields`)
	
	return p1, p2
end

return {
	adConfig = function(p1)
		-- upvalues: HttpService (copy), engineConfig (copy), displayDomain (copy)
		local AdFulfillmentJson = p1.adFulfillmentJson
		
		if type(AdFulfillmentJson) ~= "string" or AdFulfillmentJson == "" then
			return p1, "none"
		end
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, AdFulfillmentJson)
		local Result1 = if Success and type(Result) == "table" then Result else nil
		
		if Result1 == nil then
			return engineConfig(p1, "not_object")
		end
		local FirstPartyVideoAdCreativeData = Result1.firstPartyVideoAdCreativeData
		
		if type(FirstPartyVideoAdCreativeData) ~= "table" then
			return engineConfig(p1, "no_creative")
		end
		local EncryptedAdTrackingData = Result1.encryptedAdTrackingData
		local EncryptedAdTrackingData1 = if type(EncryptedAdTrackingData) == "string" and EncryptedAdTrackingData ~= "" then EncryptedAdTrackingData else nil
		
		if EncryptedAdTrackingData1 == nil then
			return engineConfig(p1, "no_tracking_data")
		end
		local CtaButtonType: number = FirstPartyVideoAdCreativeData.ctaButtonType
		local Ceiled: number = if type(CtaButtonType) == "number" then if CtaButtonType < 0 then math.ceil(CtaButtonType) else math.floor(CtaButtonType) else 0
		local ShouldShowSubscriptionUpsell = FirstPartyVideoAdCreativeData.shouldShowSubscriptionUpsell
		local config = {
			video = p1.video,
			creativeAssetId = p1.creativeAssetId,
			startTimeoutSeconds = p1.startTimeoutSeconds
		}
		local LargestRatio = nil
		
		if FirstPartyVideoAdCreativeData.isSkippable == true then
			local SkipOffsetDurationMs: number = FirstPartyVideoAdCreativeData.skipOffsetDurationMs
			LargestRatio = math.max(if type(SkipOffsetDurationMs) == "number" then if SkipOffsetDurationMs < 0 then math.ceil(SkipOffsetDurationMs) else math.floor(SkipOffsetDurationMs) else 0, 0) / 1000
		else
			LargestRatio = nil
		end
		config.skipAfterSeconds = LargestRatio
		local JoiningServerIndicatorDurationMs: number = FirstPartyVideoAdCreativeData.joiningServerIndicatorDurationMs
		config.joiningServerSeconds = math.max(if type(JoiningServerIndicatorDurationMs) == "number" then if JoiningServerIndicatorDurationMs < 0 then math.ceil(JoiningServerIndicatorDurationMs) else math.floor(JoiningServerIndicatorDurationMs) else 0, 0) / 1000
		local ClickoutUrl = FirstPartyVideoAdCreativeData.clickoutUrl
		config.clickThroughUrl = if type(ClickoutUrl) == "string" and ClickoutUrl ~= "" then ClickoutUrl else nil
		local AdvertiserName = Result1.advertiserName
		config.advertiserName = if type(AdvertiserName) == "string" and AdvertiserName ~= "" then AdvertiserName else nil
		local PayerName = Result1.payerName
		config.payerName = if type(PayerName) == "string" and PayerName ~= "" then PayerName else nil
		local AttributionThumbnailAssetId: number = FirstPartyVideoAdCreativeData.attributionThumbnailAssetId
		local Ceiled1: number = if type(AttributionThumbnailAssetId) == "number" then if AttributionThumbnailAssetId < 0 then math.ceil(AttributionThumbnailAssetId) else math.floor(AttributionThumbnailAssetId) else 0
		config.advertiserLogo = if Ceiled1 > 0 then string.format("rbxassetid://%d", Ceiled1) else nil
		local EndCardAssetId: number = FirstPartyVideoAdCreativeData.endCardAssetId
		local Ceiled2: number = if type(EndCardAssetId) == "number" then if EndCardAssetId < 0 then math.ceil(EndCardAssetId) else math.floor(EndCardAssetId) else 0
		config.endCardImage = if Ceiled2 > 0 then string.format("rbxassetid://%d", Ceiled2) else nil
		config.ctaButtonType = if Ceiled == 0 then nil else Ceiled
		local Headline = FirstPartyVideoAdCreativeData.headline
		config.endCardTitle = if type(Headline) == "string" and Headline ~= "" then Headline else nil
		config.displayUrl = displayDomain(FirstPartyVideoAdCreativeData.displayUrl)
		config.shouldShowSubscriptionUpsell = if type(ShouldShowSubscriptionUpsell) == "boolean" then ShouldShowSubscriptionUpsell else nil
		config.trackingData = {
			encryptedAdTrackingData = EncryptedAdTrackingData1,
			encryptionMetadata = if type(Result1.encryptionMetadata) == "string" then Result1.encryptionMetadata else ""
		}
		
		return config, "fulfillment"
	end,
	count = function(TelemetryService, Outcome)
		-- upvalues: config (copy)
		if Outcome ~= "none" then
			pcall(function()
				-- upvalues: TelemetryService (copy), config (upval), Outcome (copy)
				TelemetryService:LogCounter(config, { customFields = { outcome = Outcome } }, 1)
			end)
			
			return
		end
	end
}