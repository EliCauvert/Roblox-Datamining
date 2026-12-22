local PurchasePromptSdui = script:FindFirstAncestor("PurchasePromptSdui")
local Parent = PurchasePromptSdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local OpenPurchasePromptModule = require(PurchasePromptSdui.Actions.openPurchasePrompt)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), OpenPurchasePromptModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.OpenPurchasePrompt
			}, p3.appPage)
			
			return
		else
			return OpenPurchasePromptModule.handle(ActionParams, p2, p3, p4, p1)
		end
	end
}