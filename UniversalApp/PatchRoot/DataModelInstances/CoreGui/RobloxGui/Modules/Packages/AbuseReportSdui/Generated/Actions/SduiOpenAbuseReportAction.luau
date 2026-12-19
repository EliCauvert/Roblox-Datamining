local AbuseReportSdui = script:FindFirstAncestor("AbuseReportSdui")
local Parent = AbuseReportSdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local OpenAbuseReportModule = require(AbuseReportSdui.Actions.openAbuseReport)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	skipDefaultActionReport = false,
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), OpenAbuseReportModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.OpenAbuseReport
			}, p3.appPage)
			
			return
		end
		if ActionParams.targetId == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParam: targetId",
				propName = "targetId",
				name = SduiActionTypeModule.OpenAbuseReport
			}, p3.appPage)
			
			return
		end
		if ActionParams.abuseVector == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParam: abuseVector",
				propName = "abuseVector",
				name = SduiActionTypeModule.OpenAbuseReport
			}, p3.appPage)
			
			return
		else
			return OpenAbuseReportModule.handle(ActionParams, p2, p3, p4, p1)
		end
	end
}