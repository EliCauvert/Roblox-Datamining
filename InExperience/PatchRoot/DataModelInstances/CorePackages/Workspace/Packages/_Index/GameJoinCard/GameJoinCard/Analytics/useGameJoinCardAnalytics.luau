-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Players = game:GetService("Players")
local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local FFlagSocialCarouselBuildPresence = require(Parent.SharedFlags).FFlagSocialCarouselBuildPresence
local AgeCheckUpsellOutcome = require(script.Parent.AnalyticsConstants).AgeCheckUpsellOutcome
local GameJoinCardAnalyticsThrottleHundredthsPercent = game:DefineFastInt("GameJoinCardAnalyticsThrottleHundredthsPercent", 10000)
local Data = {
	eventName = "buttonClick",
	description = "Game join card button taps (GameJoinCardButtonEvents → buttonClick, ctx gameJoinCard)",
	links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/game_join_card/game_join_card_button_events.proto",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	throttlingPercentage = GameJoinCardAnalyticsThrottleHundredthsPercent,
	lastUpdated = { 2026, 4, 14 }
}
local Data1 = {
	eventName = "luaPageLoad",
	description = "Game join card surface shown (GameJoinCardPageLoadedEvent → luaPageLoad, ctx gameJoinCard)",
	links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/game_join_card/game_join_card_page_loaded.proto",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	throttlingPercentage = GameJoinCardAnalyticsThrottleHundredthsPercent,
	lastUpdated = { 2026, 4, 14 }
}
local Data2 = {
	eventName = "joinCardAgeCheckUpsellImpression",
	description = "Game join card age-check upsell shown to user (ctx gameJoinCard)",
	links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/game_join_card/game_join_card_age_check_upsell_impression.proto",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	throttlingPercentage = GameJoinCardAnalyticsThrottleHundredthsPercent,
	lastUpdated = { 2026, 5, 19 }
}
local Data3 = {
	eventName = "joinCardAgeCheckVerificationOutcome",
	description = "Outcome (success/cancelled/error) of the age-check verification flow opened from the game join card (ctx gameJoinCard)",
	links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/game_join_card/game_join_card_age_check_verification_outcome.proto",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	throttlingPercentage = GameJoinCardAnalyticsThrottleHundredthsPercent,
	lastUpdated = { 2026, 5, 19 }
}
local Data4 = {
	eventName = "joinCardCtaLoadTime",
	description = "Game join card carousel tap → CTA settled duration in ms, plus the ctaType rendered and whether playability was served from cache (ctx gameJoinCard)",
	links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/game_join_card/game_join_card_cta_load_time.proto",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	throttlingPercentage = GameJoinCardAnalyticsThrottleHundredthsPercent,
	lastUpdated = { 2026, 5, 19 }
}

local function optionalInt64FromString(UniverseId) --[[ Line: 80 | Recovered 3 calls inlined by the compiler ]]
	return if UniverseId == nil or UniverseId == "" then nil else tonumber(UniverseId)
end

local function buildGameJoinCardCommonFields(p1)
	-- upvalues: Players (copy), FFlagSocialCarouselBuildPresence (copy), optionalInt64FromString (copy)
	local T = {}
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer then
		T.uid = LocalPlayer.UserId
	end
	if p1.friendId and p1.friendId ~= "" then
		local Number: number? = tonumber(p1.friendId)
		
		if Number then
			T.cardUserId = Number
		end
	end
	local UniverseId = p1.universeId
	local OptionalInt64FromStringResult = optionalInt64FromString(UniverseId)
	
	if OptionalInt64FromStringResult then
		T.universeId = OptionalInt64FromStringResult
	end
	if p1.absolutePosition ~= nil then
		T.carouselAbsolutePosition = math.floor(p1.absolutePosition)
	end
	if p1.joinGameCardId and p1.joinGameCardId ~= "" then
		T.joinGameCardId = p1.joinGameCardId
	end
	if FFlagSocialCarouselBuildPresence and p1.cardType ~= nil then
		T.cardType = p1.cardType
	end
	return T
end

return {
	logGameJoinCardButtonEvent = function(ButtonAction, p1)
		-- upvalues: buildGameJoinCardCommonFields (copy), TelemetryService (copy), Data (copy)
		local GameJoinCardCommonFields = buildGameJoinCardCommonFields(p1 or {})
		GameJoinCardCommonFields.buttonAction = ButtonAction
		TelemetryService:LogEvent(Data, {
			eventContext = "gameJoinCard",
			customFields = GameJoinCardCommonFields,
			standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo }
		})
	end,
	logGameJoinCardPageLoaded = function(p1)
		-- upvalues: buildGameJoinCardCommonFields (copy), TelemetryService (copy), Data1 (copy)
		TelemetryService:LogEvent(Data1, {
			eventContext = "gameJoinCard",
			customFields = buildGameJoinCardCommonFields(p1 or {}),
			standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo }
		})
	end,
	logJoinCardAgeCheckUpsellImpression = function(p1)
		-- upvalues: TelemetryService (copy), Data2 (copy), optionalInt64FromString (copy)
		local CustomFields = {}
		local UniverseId = p1.universeId
		local OptionalInt64FromStringResult = optionalInt64FromString(UniverseId)
		
		if OptionalInt64FromStringResult then
			CustomFields.universeId = OptionalInt64FromStringResult
		end
		TelemetryService:LogEvent(Data2, {
			eventContext = "gameJoinCard",
			customFields = CustomFields,
			standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo }
		})
	end,
	logJoinCardAgeCheckVerificationOutcome = function(CustomFields)
		-- upvalues: AgeCheckUpsellOutcome (copy), TelemetryService (copy), Data3 (copy), optionalInt64FromString (copy)
		local CustomFields1 = { outcome = AgeCheckUpsellOutcome[CustomFields.outcome] }
		local UniverseId = CustomFields.universeId
		local OptionalInt64FromStringResult = optionalInt64FromString(UniverseId)
		
		if OptionalInt64FromStringResult then
			CustomFields1.universeId = OptionalInt64FromStringResult
		end
		TelemetryService:LogEvent(Data3, {
			eventContext = "gameJoinCard",
			customFields = CustomFields1,
			standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo }
		})
	end,
	logJoinCardCtaLoadTime = function(p1)
		-- upvalues: TelemetryService (copy), Data4 (copy)
		TelemetryService:LogEvent(Data4, {
			eventContext = "gameJoinCard",
			customFields = {
				durationMs = math.max(0, (math.floor(p1.durationMs))),
				ctaType = p1.ctaType,
				wasCached = p1.wasCached
			},
			standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo }
		})
	end
}