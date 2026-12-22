local SduiVerticalFeed = script:FindFirstAncestor("SduiVerticalFeed")
local Parent = SduiVerticalFeed.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local RefreshFromApiModule = require(SduiVerticalFeed.Actions.refreshFromApi)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	skipDefaultActionReport = true,
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), RefreshFromApiModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.RefreshFromApi
			}, p3.appPage)
			
			return
		else
			return RefreshFromApiModule.handle(ActionParams, p2, p3, p4, p1)
		end
	end
}