local ServerConfiguredEvents = script:FindFirstAncestor("ServerConfiguredEvents")
local Parent = ServerConfiguredEvents.Parent
local ContentTypeModule = require(ServerConfiguredEvents.ContentType)
local JoinFlatMapsModule = require(ServerConfiguredEvents.joinFlatMaps)
local StringifyBooleansModule = require(ServerConfiguredEvents.stringifyBooleans)
local ItemActionTelemetryModule = require(script.Parent.Generated.ItemActionTelemetry)
local SendItemActionFunction = ItemActionTelemetryModule.sendItemAction
local SendItemActionShadowFunction = ItemActionTelemetryModule.sendItemActionShadow
local ItemActionValidators = ItemActionTelemetryModule.itemActionValidators

return {
	logItemAction = function(p1, Dialog, p2, p3)
		-- upvalues: Parent (copy), JoinFlatMapsModule (copy), ContentTypeModule (copy), ItemActionValidators (copy), StringifyBooleansModule (copy), SendItemActionFunction (copy), SendItemActionShadowFunction (copy)
		local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
		local JoinFlatMapsModuleResult = JoinFlatMapsModule({ p3, p2 })
		
		if not JoinFlatMapsModuleResult.interactionUuid then
			local Guid = game:GetService("HttpService"):GenerateGUID(false)
			p2.interactionUuid = Guid
			JoinFlatMapsModuleResult.interactionUuid = Guid
		end
		local v1, v2 = (if Dialog == ContentTypeModule.User then ItemActionValidators.User elseif Dialog == ContentTypeModule.Dialog then ItemActionValidators.Dialog else ItemActionValidators.Base)(JoinFlatMapsModuleResult)
		
		if not v1 then
			DiscoveryEventErrorAnalyticsModule.reportError("ItemActionEventInvalidInterface", v2)
		end
		StringifyBooleansModule(p3)
		SendItemActionFunction(p1, p2, p3)
		SendItemActionShadowFunction(p1, p2, p3)
	end
}