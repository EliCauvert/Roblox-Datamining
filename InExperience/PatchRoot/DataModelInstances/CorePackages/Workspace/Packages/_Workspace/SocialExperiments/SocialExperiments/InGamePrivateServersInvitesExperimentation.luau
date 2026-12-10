local Parent = script:FindFirstAncestor("SocialExperiments").Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local InGamePrivateServersInvitesExperimentLayer = game:DefineFastString("InGamePrivateServersInvitesExperimentLayer", "User.Communication.InGameFriendsInvite")
local InGamePrivateServersInvitesExperimentEnabled2 = game:DefineFastFlag("InGamePrivateServersInvitesExperimentEnabled2", false)
local EnableInGamePrivateServersInvites2 = game:DefineFastFlag("EnableInGamePrivateServersInvites2", false)
local VipServerNumericIdApiEngineFeature = game:GetEngineFeature("VipServerNumericIdApi")
local InGamePrivateServersInvitesExperimentEnabled2_1 = require(Parent.SharedFlags).FFlagEnableGetIsVipServerOwnerRemote and (VipServerNumericIdApiEngineFeature and InGamePrivateServersInvitesExperimentEnabled2)

return {
	isOwnershipCheckEnabled = InGamePrivateServersInvitesExperimentEnabled2_1,
	isInTreatment = function()
		-- upvalues: InGamePrivateServersInvitesExperimentEnabled2_1 (copy), EnableInGamePrivateServersInvites2 (copy)
		return InGamePrivateServersInvitesExperimentEnabled2_1 and EnableInGamePrivateServersInvites2
	end,
	logExposure = function()
		-- upvalues: InGamePrivateServersInvitesExperimentEnabled2_1 (copy), ExperimentCacheManager (copy), InGamePrivateServersInvitesExperimentLayer (copy)
		if InGamePrivateServersInvitesExperimentEnabled2_1 then
			ExperimentCacheManager.default:logLayerExposure(InGamePrivateServersInvitesExperimentLayer)
		end
	end
}