local Parent = script:FindFirstAncestor("SocialExperiments").Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local InGamePrivateServersInvitesExperimentLayer = game:DefineFastString("InGamePrivateServersInvitesExperimentLayer", "User.Communication.InGameFriendsInvite")
local InGamePrivateServersInvitesExperimentEnabled3 = game:DefineFastFlag("InGamePrivateServersInvitesExperimentEnabled3", false)
local EnableInGamePrivateServersInvites3 = game:DefineFastFlag("EnableInGamePrivateServersInvites3", false)
local VipServerNumericIdApiEngineFeature = game:GetEngineFeature("VipServerNumericIdApi")
local InGamePrivateServersInvitesExperimentEnabled3_1 = require(Parent.SharedFlags).FFlagEnableGetIsVipServerOwnerRemote and (VipServerNumericIdApiEngineFeature and InGamePrivateServersInvitesExperimentEnabled3)

return {
	isOwnershipCheckEnabled = InGamePrivateServersInvitesExperimentEnabled3_1,
	isInTreatment = function()
		-- upvalues: InGamePrivateServersInvitesExperimentEnabled3_1 (copy), EnableInGamePrivateServersInvites3 (copy)
		return InGamePrivateServersInvitesExperimentEnabled3_1 and EnableInGamePrivateServersInvites3
	end,
	logExposure = function()
		-- upvalues: InGamePrivateServersInvitesExperimentEnabled3_1 (copy), ExperimentCacheManager (copy), InGamePrivateServersInvitesExperimentLayer (copy)
		if InGamePrivateServersInvitesExperimentEnabled3_1 then
			ExperimentCacheManager.default:logLayerExposure(InGamePrivateServersInvitesExperimentLayer)
		end
	end
}