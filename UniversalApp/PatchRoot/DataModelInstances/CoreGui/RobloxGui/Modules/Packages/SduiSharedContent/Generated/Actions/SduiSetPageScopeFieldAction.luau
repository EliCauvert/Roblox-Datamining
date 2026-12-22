local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local SetPageScopeFieldModule = require(SduiSharedContent.Actions.setPageScopeField)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), SetPageScopeFieldModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.SetPageScopeField
			}, p3.appPage)
			
			return
		end
		if typeof(ActionParams.fieldName) ~= "string" or ActionParams.fieldName == "" then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParam: fieldName",
				propName = "fieldName",
				name = SduiActionTypeModule.SetPageScopeField
			}, p3.appPage)
			
			return
		end
		if ActionParams.value == nil or typeof(ActionParams.value) == "string" then
			return SetPageScopeFieldModule.handle(ActionParams, p2, p3, p4, p1)
		else
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "actionParam value must be a string",
				propName = "value",
				name = SduiActionTypeModule.SetPageScopeField
			}, p3.appPage)
		end
	end
}