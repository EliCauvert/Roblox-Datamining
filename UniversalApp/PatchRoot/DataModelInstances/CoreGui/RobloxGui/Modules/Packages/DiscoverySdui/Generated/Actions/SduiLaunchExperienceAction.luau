local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local LaunchExperienceModule = require(DiscoverySdui.Actions.launchExperience)
local SduiErrorType = SduiErrorsModule.SduiErrorType

return {
	handler = function(p1, p2, p3, p4)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), LaunchExperienceModule (copy)
		local ActionParams = p1 and p1.actionParams or nil
		
		if ActionParams == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing actionParams",
				name = SduiActionTypeModule.LaunchExperience
			}, p3.appPage)
			
			return
		end
		if typeof(ActionParams.placeId) == "string" then
			return LaunchExperienceModule.handle(ActionParams, p2, p3, p4, p1)
		else
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing placeId",
				propName = "placeId",
				name = SduiActionTypeModule.LaunchExperience
			}, p3.appPage)
		end
	end
}