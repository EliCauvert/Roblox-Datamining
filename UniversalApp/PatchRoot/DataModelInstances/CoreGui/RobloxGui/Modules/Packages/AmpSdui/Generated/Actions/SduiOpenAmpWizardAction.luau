local AmpSdui = script:FindFirstAncestor("AmpSdui")
local Parent = AmpSdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local OpenAmpWizardModule = require(AmpSdui.Actions.openAmpWizard)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	skipDefaultActionReport = false,
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), OpenAmpWizardModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.OpenAmpWizard
			}, p3.appPage)
			
			return
		else
			return OpenAmpWizardModule.handle(ActionParams, p2, p3, p4, p1)
		end
	end
}