local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local NavigateModule = require(SduiSharedContent.Actions.navigate)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), NavigateModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.Navigate
			}, p3.appPage)
			
			return
		end
		if typeof(ActionParams.destination) == "string" then
			return NavigateModule.handle(ActionParams, p2, p3, p4, p1)
		else
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParam: destination",
				propName = "destination",
				name = SduiActionTypeModule.Navigate
			}, p3.appPage)
		end
	end
}