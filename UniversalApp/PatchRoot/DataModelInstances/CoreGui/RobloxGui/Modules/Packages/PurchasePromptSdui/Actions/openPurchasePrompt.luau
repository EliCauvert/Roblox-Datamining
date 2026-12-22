local Parent = script:FindFirstAncestor("PurchasePromptSdui").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), RuntimeHostModule (copy)
		if p1.productPayload == nil then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing productPayload",
				propName = "productPayload",
				name = SduiActionTypeModule.OpenPurchasePrompt
			}, p2.appPage)
			
			return
		else
			RuntimeHostModule.getRuntimeHost().showDialog({
				route = "PortPlaceholder",
				routeParameters = { surface = "UnifiedProductPurchaseModal" }
			})
		end
	end
}