local VerificationUpsellSdui = script:FindFirstAncestor("VerificationUpsellSdui")
local Parent = VerificationUpsellSdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local OpenFacialAgeEstimationModule = require(VerificationUpsellSdui.Actions.openFacialAgeEstimation)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	skipDefaultActionReport = false,
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), OpenFacialAgeEstimationModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.OpenFacialAgeEstimation
			}, p3.appPage)
			
			return
		end
		if typeof(ActionParams.source) == "string" then
			return OpenFacialAgeEstimationModule.handle(ActionParams, p2, p3, p4, p1)
		else
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParam: source",
				propName = "source",
				name = SduiActionTypeModule.OpenFacialAgeEstimation
			}, p3.appPage)
		end
	end
}