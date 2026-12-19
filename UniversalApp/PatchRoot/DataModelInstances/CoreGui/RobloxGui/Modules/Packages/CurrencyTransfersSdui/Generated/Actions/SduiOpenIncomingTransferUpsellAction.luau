local CurrencyTransfersSdui = script:FindFirstAncestor("CurrencyTransfersSdui")
local Parent = CurrencyTransfersSdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local OpenIncomingTransferUpsellModule = require(CurrencyTransfersSdui.Actions.openIncomingTransferUpsell)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	skipDefaultActionReport = false,
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), OpenIncomingTransferUpsellModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.OpenIncomingTransferUpsell
			}, p3.appPage)
			
			return
		else
			return OpenIncomingTransferUpsellModule.handle(ActionParams, p2, p3, p4, p1)
		end
	end
}