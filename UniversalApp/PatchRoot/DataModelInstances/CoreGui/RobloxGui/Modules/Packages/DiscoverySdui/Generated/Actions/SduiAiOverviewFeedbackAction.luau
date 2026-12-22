local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local AiOverviewFeedbackModule = require(DiscoverySdui.Actions.aiOverviewFeedback)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	skipDefaultActionReport = true,
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), AiOverviewFeedbackModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.AiOverviewFeedback
			}, p3.appPage)
			
			return
		end
		if typeof(ActionParams.sentiment) == "string" then
			return AiOverviewFeedbackModule.handle(ActionParams, p2, p3, p4, p1)
		else
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "sentiment must be a string",
				propName = "sentiment",
				name = SduiActionTypeModule.AiOverviewFeedback
			}, p3.appPage)
		end
	end
}