local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local HostFlagsModule = require(DiscoveryAnalytics.Parent.PlatformFlags.hostFlags)
local DiscoveryEventErrorAnalyticsModule = require(DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
local GameImpressionsTelemetryModule = require(script.Parent.Parent.Generated.GameImpressionsTelemetry)
local HttpService = game:GetService("HttpService")
local SendGameImpressionsFunction = GameImpressionsTelemetryModule.sendGameImpressions
local SendGameImpressionsShadowFunction = GameImpressionsTelemetryModule.sendGameImpressionsShadow
local GameImpressionsValidators = GameImpressionsTelemetryModule.gameImpressionsValidators

return table.freeze({
	gameImpressionsEvent = function(EventContext, p1)
		-- upvalues: GameImpressionsValidators (copy), DiscoveryEventErrorAnalyticsModule (copy), HttpService (copy), SendGameImpressionsFunction (copy), HostFlagsModule (copy), SendGameImpressionsShadowFunction (copy)
		local GameImpressionsValidator = GameImpressionsValidators[if p1.seeAllFlag and (EventContext == "Home" or EventContext == "Games" or EventContext == "Campaign") then "Deeplink" else EventContext]
		
		if GameImpressionsValidator then
			local GameImpressionsValidatorResult, GameImpressionsValidatorResult2 = GameImpressionsValidator(p1)
			
			if not GameImpressionsValidatorResult then
				DiscoveryEventErrorAnalyticsModule.reportError("GameImpressionsEventInvalidInterface", GameImpressionsValidatorResult2)
			end
		else
			DiscoveryEventErrorAnalyticsModule.reportError("GameImpressionsEventMissingInterface", `Missing interface for eventContext {EventContext} to type check gameImpressions event parameters`, { eventContext = EventContext })
		end
		local InteractionUuid = p1.interactionUuid or HttpService:GenerateGUID(false)
		SendGameImpressionsFunction(EventContext, p1, InteractionUuid, p1.analyticsData)
		
		if HostFlagsModule().FFlagLuaAppGameEventsTelemetryServiceShadowTraffic then
			SendGameImpressionsShadowFunction(EventContext, p1, InteractionUuid, p1.analyticsData)
		end
	end
})