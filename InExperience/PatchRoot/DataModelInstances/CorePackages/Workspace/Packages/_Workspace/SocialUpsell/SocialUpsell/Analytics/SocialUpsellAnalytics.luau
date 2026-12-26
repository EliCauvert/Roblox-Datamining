-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local TelemetryService = game:GetService("TelemetryService")
local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local _ = require(SocialUpsell.Types)
local Parent = SocialUpsell.Parent
local CryoModule = require(Parent.Cryo)
local UpsellEntrySurfaceTypeModule = require(SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType)
local UpsellComponentModule = require(SocialUpsell.Analytics.Enum.UpsellComponent)
local UpsellStageModule = require(SocialUpsell.Analytics.Enum.UpsellStage)
local _ = require(Parent.SocialLuaAnalytics).Analytics.Enums.EventTypes
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Data = {
	description = "Upsell Banner Analytics Event",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("FIntSocialUpsellEventThrottleHunderedthsPercent", 10000),
	lastUpdated = { 2025, 9, 26 }
}

function evaluateUpsellStage(Homepage, Modal, Modal1)
	-- upvalues: UpsellComponentModule (copy), UpsellEntrySurfaceTypeModule (copy), UpsellStageModule (copy)
	return if Modal == UpsellComponentModule.Modal then if Modal1 == UpsellComponentModule.Modal and (Homepage == UpsellEntrySurfaceTypeModule.Homepage or Homepage == UpsellEntrySurfaceTypeModule.InExperienceChatInputBar or Homepage == UpsellEntrySurfaceTypeModule.InExperienceVoiceChatIcon) then UpsellStageModule.Fae else UpsellStageModule.FaeDetails else UpsellStageModule.Fae
end

local function generateUpsellIdentifier(UpsellPurpose, UpsellEntrySurface, UpsellComponent) --[[ Line: 52 | Recovered 1 call inlined by the compiler ]]
	return if UpsellPurpose and UpsellEntrySurface and UpsellComponent then UpsellPurpose .. UpsellEntrySurface .. UpsellComponent else nil
end

function logUpsellEvent(EventName, UpsellInfo)
	-- upvalues: CryoModule (copy), Data (copy), RbxAnalyticsService (copy), TelemetryService (copy), generateUpsellIdentifier (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, { eventName = EventName })
	local PlaySessionId = RbxAnalyticsService:GetPlaySessionId()
	local UpsellPurpose = UpsellInfo.upsellPurpose
	local UpsellEntrySurface = UpsellInfo.upsellEntrySurface
	local UpsellComponent = UpsellInfo.upsellComponent
	local UpsellInfo1 = {
		upsellEntrySurface = UpsellInfo.upsellEntrySurface,
		upsellStage = UpsellInfo.upsellStage,
		upsellImpressionId = UpsellInfo.upsellImpressionId,
		upsellComponent = UpsellInfo.upsellComponent,
		btn = UpsellInfo.btn or nil,
		conversationId = UpsellInfo.conversationId or nil,
		playSessionId = if PlaySessionId == "" then nil else PlaySessionId,
		clientTimeStamp = os.time(),
		upsellEntryComponent = UpsellInfo.upsellEntryComponent,
		upsellIdentifier = generateUpsellIdentifier(UpsellPurpose, UpsellEntrySurface, UpsellComponent),
		upsellPurpose = UpsellInfo.upsellPurpose
	}
	local List = { Enum.TelemetryStandardizedField.AddSessionInfo }
	table.insert(List, Enum.TelemetryStandardizedField.AddPlaceId)
	table.insert(List, Enum.TelemetryStandardizedField.AddUniverseId)
	TelemetryService:LogEvent(JoinResult, { customFields = UpsellInfo1, standardizedFields = List })
end

return {
	evaluateUpsellStage = evaluateUpsellStage,
	logUpsellEvent = logUpsellEvent
}