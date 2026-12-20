local Parent = script:FindFirstAncestor("SettingsSdui").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), RuntimeHostModule (copy)
		if string.match(p1.surfaceKey, "^%s*$") then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				name = SduiActionTypeModule.OpenAccountSettings,
				message = `Missing or invalid surfaceKey {p1.surfaceKey}`
			}, p2.appPage)
			
			return
		else
			RuntimeHostModule.getRuntimeHost().showDialog({
				route = "PortPlaceholder",
				routeParameters = { surface = "AccountSettings" }
			})
		end
	end
}