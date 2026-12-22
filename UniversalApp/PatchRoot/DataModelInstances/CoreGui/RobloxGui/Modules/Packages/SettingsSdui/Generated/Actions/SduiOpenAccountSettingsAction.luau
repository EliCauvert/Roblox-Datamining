local SettingsSdui = script:FindFirstAncestor("SettingsSdui")
local Parent = SettingsSdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local OpenAccountSettingsModule = require(SettingsSdui.Actions.openAccountSettings)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	skipDefaultActionReport = false,
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), OpenAccountSettingsModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.OpenAccountSettings
			}, p3.appPage)
			
			return
		end
		if ActionParams.surfaceKey == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing or invalid surfaceKey",
				propName = "surfaceKey",
				name = SduiActionTypeModule.OpenAccountSettings
			}, p3.appPage)
			
			return
		else
			return OpenAccountSettingsModule.handle(ActionParams, p2, p3, p4, p1)
		end
	end
}