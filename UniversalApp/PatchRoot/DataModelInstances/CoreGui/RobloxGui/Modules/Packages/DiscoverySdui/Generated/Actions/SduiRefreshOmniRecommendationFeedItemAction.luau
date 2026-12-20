local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local RefreshOmniRecommendationFeedItemModule = require(DiscoverySdui.Actions.refreshOmniRecommendationFeedItem)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	skipDefaultActionReport = false,
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), RefreshOmniRecommendationFeedItemModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.RefreshOmniRecommendationFeedItem
			}, p3.appPage)
			
			return
		else
			return RefreshOmniRecommendationFeedItemModule.handle(ActionParams, p2, p3, p4, p1)
		end
	end
}