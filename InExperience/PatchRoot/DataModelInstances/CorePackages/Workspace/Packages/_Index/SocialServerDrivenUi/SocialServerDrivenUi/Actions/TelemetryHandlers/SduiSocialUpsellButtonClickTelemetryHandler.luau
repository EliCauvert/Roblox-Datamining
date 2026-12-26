-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SocialLuaAnalyticsModule = require(Parent.SocialLuaAnalytics)
local SocialUpsellModule = require(Parent.SocialUpsell)
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local GetActionTelemetryFieldValueFunction = SduiCoreSystemModule.getActionTelemetryFieldValue
local EventTypes = SocialLuaAnalyticsModule.Analytics.Enums.EventTypes
local SocialUpsellAnalytics = SocialUpsellModule.Analytics.SocialUpsellAnalytics
local List = { "upsellEntrySurface", "upsellComponent", "upsellPurpose" }

return function(p1, p2, p3)
	-- upvalues: List (copy), GetActionTelemetryFieldValueFunction (copy), SduiErrorType (copy), SocialUpsellAnalytics (copy), EventTypes (copy)
	local List1 = {}
	local T = {}
	
	for _, Value in List do
		local ActionTelemetryFieldValue = GetActionTelemetryFieldValueFunction(p1, p2, Value)
		T[Value] = ActionTelemetryFieldValue
		
		if ActionTelemetryFieldValue == nil then
			table.insert(List1, Value)
		end
	end
	if #List1 > 0 then
		p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			name = "SocialUpsellButtonClickTelemetryHandler",
			message = `Missing telemetry fields: {table.concat(List1, ", ")}`
		}, p3.appPage)
	end
	SocialUpsellAnalytics.logUpsellEvent(EventTypes.SocialUpsellButtonClick, {
		upsellEntrySurface = T.upsellEntrySurface,
		upsellComponent = T.upsellComponent,
		upsellPurpose = T.upsellPurpose,
		upsellStage = GetActionTelemetryFieldValueFunction(p1, p2, "upsellStage"),
		upsellImpressionId = GetActionTelemetryFieldValueFunction(p1, p2, "upsellImpressionId"),
		btn = GetActionTelemetryFieldValueFunction(p1, p2, "btn"),
		conversationId = GetActionTelemetryFieldValueFunction(p1, p2, "conversationId"),
		upsellEntryComponent = GetActionTelemetryFieldValueFunction(p1, p2, "upsellEntryComponent")
	})
end