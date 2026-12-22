local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), GetSduiClientPageScopeModule (copy)
		local FieldName = p1.fieldName
		local Value = p1.value
		local ConfigKey = p2.configKey
		
		if ConfigKey == nil then
			p2.dependencies.logger.reportError(SduiErrorType.FailedToExecuteAction, {
				message = "Missing sduiContext.configKey; no client page scope to write to",
				name = SduiActionTypeModule.SetPageScopeField
			}, p2.appPage)
			
			return
		end
		local SduiClientPageScopeModule = GetSduiClientPageScopeModule(ConfigKey)
		
		if p1.setIfUnset ~= true then
			SduiClientPageScopeModule.set(FieldName, Value)
			
			return
		end
		local GetResult = SduiClientPageScopeModule.get(FieldName)
		
		if GetResult == nil or GetResult == "" then
			SduiClientPageScopeModule.set(FieldName, Value)
		end
	end
}