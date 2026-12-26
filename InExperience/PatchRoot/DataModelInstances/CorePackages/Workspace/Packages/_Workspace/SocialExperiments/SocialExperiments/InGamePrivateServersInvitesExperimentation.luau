-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("SocialExperiments").Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local FFlagEnableGetIsVipServerOwnerRemote = require(Parent.SharedFlags).FFlagEnableGetIsVipServerOwnerRemote
local InGamePrivateServersInvitesExperimentLayer = game:DefineFastString("InGamePrivateServersInvitesExperimentLayer", "User.Communication.InGameFriendsInvite")
local InGamePrivateServersInvitesExperimentEnabled2 = game:DefineFastFlag("InGamePrivateServersInvitesExperimentEnabled2", false)
local EnableInGamePrivateServersInvites2 = game:DefineFastFlag("EnableInGamePrivateServersInvites2", false)
local VipServerNumericIdApiEngineFeature = game:GetEngineFeature("VipServerNumericIdApi")
local InGamePrivateServersInvitesExperimentEnabled2_1 = FFlagEnableGetIsVipServerOwnerRemote and (VipServerNumericIdApiEngineFeature and InGamePrivateServersInvitesExperimentEnabled2)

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