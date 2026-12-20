local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local AmpWizard = require(GamePlayButton.Generated.GamePlayButtonSheetRoutes).AmpWizard
local RuntimeHostModule = require(Parent.Host.RuntimeHost)

local function _()
	-- upvalues: HostFlagsModule (copy)
	local HostFlagsModuleResult = HostFlagsModule()
	
	return if HostFlagsModuleResult.FFlagLuaAppPlayButtonWizardCloseDelay then HostFlagsModuleResult.FIntLuaAppPlayButtonWizardCloseDelayMs else nil
end

local function request(p1, OdpEventUniverseId, p2)
	-- upvalues: HostFlagsModule (copy)
	local HostFlagsModuleResult = HostFlagsModule()
	
	if p1 == "ageCheck" or p1 == "ageCheckFromParentalControls" then
		local GameJoinAgeCheckRequired: string = if p1 == "ageCheck" then "gameJoinAgeCheckRequired" else "gameJoinContentMaturityLock"
		local HostFlagsModuleResult1 = HostFlagsModule()
		
		return {
			featureName = HostFlagsModuleResult.FStringLuaAppPlayButtonAgeCheckAmpFeatureName,
			nameSpace = HostFlagsModuleResult.FStringLuaAppPlayButtonAgeCheckAmpNameSpace,
			entryPointEventContext = if p2 then `{GameJoinAgeCheckRequired}-{p2}` else GameJoinAgeCheckRequired,
			closeDelayMs = if HostFlagsModuleResult1.FFlagLuaAppPlayButtonWizardCloseDelay then HostFlagsModuleResult1.FIntLuaAppPlayButtonWizardCloseDelayMs else nil
		}
	else
		return {
			featureName = "CanApproveExperience",
			entryPointEventContext = "gameJoinContentMaturityLock",
			nameSpace = HostFlagsModuleResult.FStringLuaAppVpcAccountManagementAmpNameSpace,
			recourseData = {
				experienceManagementAction = "Approve",
				universeId = OdpEventUniverseId
			},
			prologueBodyKey = if p1 == "approve" then "Feature.ExperienceDetails.AskYourParentToAllowGameModal.Label.Body" else "Feature.ExperienceDetails.AskYourParentModal.Label.Body",
			odpEventUniverseId = OdpEventUniverseId
		}
	end
end

return function(p1, OdpEventUniverseId, p2)
	-- upvalues: RuntimeHostModule (copy), AmpWizard (copy), request (copy)
	return RuntimeHostModule.getRuntimeHost().showDialogRoute(AmpWizard, { surface = "AmpWizard" }, nil, (request(p1, OdpEventUniverseId, p2)))
end