-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local VoiceChat = script:FindFirstAncestor("VoiceChat")
local SetShowAgeVerificationOverlayModule = require(VoiceChat.AgeVerificationOverlay.SetShowAgeVerificationOverlay)
local CryoModule = require(VoiceChat.Parent.Cryo)

return function(p1, p2)
	-- upvalues: SetShowAgeVerificationOverlayModule (copy), CryoModule (copy)
	local p3 = p1 or {}
	
	if p2.type == SetShowAgeVerificationOverlayModule.name then
		p3 = CryoModule.Dictionary.join(p3, if p2.universeId == nil then {} else {
			[p2.universeId] = {
				universeId = p2.universeId,
				isPlaceEnabledForVoice = p2.isPlaceEnabledForVoice,
				showVoiceOptInOverlay = p2.showVoiceOptInOverlay,
				isUniverseEnabledForVoice = p2.isUniverseEnabledForVoice,
				isVoiceEnabled = p2.isVoiceEnabled,
				isUniverseEnabledForAvatarVideo = p2.isUniverseEnabledForAvatarVideo,
				elegibleToSeeVoiceUpsell = p2.elegibleToSeeVoiceUpsell
			}
		} or {})
	end
	return p3
end