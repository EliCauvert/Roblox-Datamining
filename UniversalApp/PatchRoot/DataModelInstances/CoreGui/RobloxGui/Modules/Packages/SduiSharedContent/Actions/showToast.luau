local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local GetSduiActionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

return {
	handle = function(p1, p2, p3, _, _)
		-- upvalues: GetRuntimeHostFunction (copy), GetSduiActionHandlerRegistryModule (copy), SduiActionTypeModule (copy), SduiErrorType (copy)
		GetRuntimeHostFunction().showSnackbar({ isLocalized = true, title = p1.toastMessage })
		
		if p1.dismissPrompt == true then
			local GetResult = GetSduiActionHandlerRegistryModule().get(SduiActionTypeModule.DismissPrompt)
			
			if GetResult ~= nil and GetResult.handler ~= nil then
				GetResult.handler({
					actionType = SduiActionTypeModule.DismissPrompt,
					actionParams = { promptType = p1.promptType, promptId = p1.promptId }
				}, p2, p3)
				
				return
			end
			p3.dependencies.logger.reportError(SduiErrorType.FailedToExecuteAction, {
				message = "DismissPrompt handler is not registered",
				propName = "dismissPrompt",
				name = SduiActionTypeModule.ShowToast
			}, p3.appPage)
		end
	end
}