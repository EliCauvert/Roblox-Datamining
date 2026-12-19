local Parent = script:FindFirstAncestor("SocialSdui").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), RuntimeHostModule (copy)
		if p1.profileId == nil then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParam: profileId",
				propName = "profileId",
				name = SduiActionTypeModule.OpenProfile
			}, p2.appPage)
			
			return
		end
		if p1.profileType == nil then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParam: profileType",
				propName = "profileType",
				name = SduiActionTypeModule.OpenProfile
			}, p2.appPage)
			
			return
		else
			RuntimeHostModule.getRuntimeHost().showDialog({
				route = "PortPlaceholder",
				routeParameters = { surface = "ProfilePlatform" }
			})
		end
	end
}