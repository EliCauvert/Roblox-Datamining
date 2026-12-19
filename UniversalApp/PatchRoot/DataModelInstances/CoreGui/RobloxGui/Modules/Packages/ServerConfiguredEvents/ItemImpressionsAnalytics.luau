local ServerConfiguredEvents = script:FindFirstAncestor("ServerConfiguredEvents")
local Parent = ServerConfiguredEvents.Parent
local ContentTypeModule = require(ServerConfiguredEvents.ContentType)
local JoinFlatMapsModule = require(ServerConfiguredEvents.joinFlatMaps)
local StringifyBooleansModule = require(ServerConfiguredEvents.stringifyBooleans)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local ItemImpressionsTelemetryModule = require(script.Parent.Generated.ItemImpressionsTelemetry)
local SendItemImpressionsFunction = ItemImpressionsTelemetryModule.sendItemImpressions
local SendItemImpressionsShadowFunction = ItemImpressionsTelemetryModule.sendItemImpressionsShadow
local ItemImpressionsValidators = ItemImpressionsTelemetryModule.itemImpressionsValidators

return {
	logItemImpressions = function(p1, Game1, p2, p3)
		-- upvalues: Parent (copy), JoinFlatMapsModule (copy), ContentTypeModule (copy), ItemImpressionsValidators (copy), StringifyBooleansModule (copy), SendItemImpressionsFunction (copy), HostFlagsModule (copy), SendItemImpressionsShadowFunction (copy)
		local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
		local JoinFlatMapsModuleResult = JoinFlatMapsModule({ p3, p2 })
		
		if not JoinFlatMapsModuleResult.interactionUuid then
			local Guid = game:GetService("HttpService"):GenerateGUID(false)
			p2.interactionUuid = Guid
			JoinFlatMapsModuleResult.interactionUuid = Guid
		end
		local v1, v2 = (if Game1 == ContentTypeModule.User then ItemImpressionsValidators.User elseif Game1 == ContentTypeModule.Game then ItemImpressionsValidators.Game else ItemImpressionsValidators.Base)(JoinFlatMapsModuleResult)
		
		if not v1 then
			DiscoveryEventErrorAnalyticsModule.reportError("ItemImpressionsEventInvalidInterface", v2)
		end
		StringifyBooleansModule(p3)
		SendItemImpressionsFunction(p1, p2, p3)
		
		if HostFlagsModule().FFlagLuaAppItemEventsTelemetryServiceShadowTraffic then
			SendItemImpressionsShadowFunction(p1, p2, p3)
		end
	end
}