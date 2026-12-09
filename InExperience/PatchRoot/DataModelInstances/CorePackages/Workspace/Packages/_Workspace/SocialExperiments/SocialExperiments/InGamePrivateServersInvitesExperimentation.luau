local Parent = script:FindFirstAncestor("SocialExperiments").Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local InGamePrivateServersInvitesExperimentLayer = game:DefineFastString("InGamePrivateServersInvitesExperimentLayer", "User.Communication.InGameFriendsInvite")
local InGamePrivateServersInvitesExperimentEnabled = game:DefineFastFlag("InGamePrivateServersInvitesExperimentEnabled", false)
local EnableInGamePrivateServersInvites = game:DefineFastFlag("EnableInGamePrivateServersInvites", false)
local VipServerNumericIdApiEngineFeature = game:GetEngineFeature("VipServerNumericIdApi")
local InGamePrivateServersInvitesExperimentEnabled1 = require(Parent.SharedFlags).FFlagEnableGetIsVipServerOwnerRemote and (VipServerNumericIdApiEngineFeature and InGamePrivateServersInvitesExperimentEnabled)

return {
	isOwnershipCheckEnabled = InGamePrivateServersInvitesExperimentEnabled1,
	isInTreatment = function()
		-- upvalues: InGamePrivateServersInvitesExperimentEnabled1 (copy), EnableInGamePrivateServersInvites (copy)
		return InGamePrivateServersInvitesExperimentEnabled1 and EnableInGamePrivateServersInvites
	end,
	logExposure = function()
		-- upvalues: InGamePrivateServersInvitesExperimentEnabled1 (copy), ExperimentCacheManager (copy), InGamePrivateServersInvitesExperimentLayer (copy)
		if InGamePrivateServersInvitesExperimentEnabled1 then
			ExperimentCacheManager.default:logLayerExposure(InGamePrivateServersInvitesExperimentLayer)
		end
	end
}