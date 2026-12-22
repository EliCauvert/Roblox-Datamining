local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local _ = DiscoveryAnalytics.Parent
local DiscoveryEventErrorAnalyticsModule = require(DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
local GameDetailReferralTelemetryModule = require(script.Parent.Parent.Generated.GameDetailReferralTelemetry)
local SendGameDetailReferralFunction = GameDetailReferralTelemetryModule.sendGameDetailReferral
local GameDetailReferralValidators = GameDetailReferralTelemetryModule.gameDetailReferralValidators

local function _(Enabled)
	return if Enabled == true then "true" elseif Enabled == false then "false" else nil
end

return table.freeze({
	logGameDetailReferral = function(p1, Tbl, Enabled, Enabled1)
		-- upvalues: GameDetailReferralValidators (copy), DiscoveryEventErrorAnalyticsModule (copy), SendGameDetailReferralFunction (copy)
		local Copy = table.clone(Tbl)
		
		if Enabled ~= nil then
			Copy.isAd = Enabled
		end
		if Enabled1 ~= nil then
			Copy.isSdui = Enabled1
		end
		local GameDetailResult, GameDetailResult2 = GameDetailReferralValidators.GameDetail(Copy)
		
		if not GameDetailResult then
			DiscoveryEventErrorAnalyticsModule.reportError("GameDetailReferralInvalidInterface", GameDetailResult2)
		end
		local HttpService = game:GetService("HttpService")
		local InteractionUuid = Tbl.interactionUuid or HttpService:GenerateGUID(false)
		local Copy1 = table.clone(Tbl)
		Copy1.isAd = if Enabled == true then "true" elseif Enabled == false then "false" else nil
		Copy1.isSdui = if Enabled1 == true then "true" elseif Enabled1 == false then "false" else nil
		SendGameDetailReferralFunction(p1, Copy1, InteractionUuid, Tbl.analyticsData)
	end
})