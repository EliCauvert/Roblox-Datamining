local Games = script:FindFirstAncestor("Games")
local _ = Games.Parent
local GamesErrorsModule = require(Games.Generated.GamesErrors)

return {
	create = function(_)
		-- upvalues: GamesErrorsModule (copy)
		return {
			fromResponse = function(p1, UniverseId)
				-- upvalues: GamesErrorsModule (upval)
				if p1 and p1.showAgeVerificationOverlay then
					GamesErrorsModule.report("deprecatedField", `showAgeVerificationOverlay is deprecated but was truthy for universe {UniverseId}`)
				end
				local UniversePlaceVoiceEnabledSettings = if p1 then p1.universePlaceVoiceEnabledSettings else nil
				
				if p1 == nil or p1.showAgeVerificationOverlay == nil or UniversePlaceVoiceEnabledSettings == nil then
					error({
						errorType = "FetchShowAgeVerificationOverlayResponseMalformed",
						errorMessage = "Response from GetShowAgeVerificationOverlay is malformed!",
						customFields = { universeId = UniverseId }
					})
				end
				local VoiceSettings = p1.voiceSettings
				
				return {
					isPlaceEnabledForVoice = UniversePlaceVoiceEnabledSettings.isPlaceEnabledForVoice,
					isUniverseEnabledForVoice = UniversePlaceVoiceEnabledSettings.isUniverseEnabledForVoice,
					isVoiceEnabled = VoiceSettings ~= nil and VoiceSettings.isVoiceEnabled == true,
					showVoiceOptInOverlay = p1.showVoiceOptInOverlay,
					isUniverseEnabledForAvatarVideo = UniversePlaceVoiceEnabledSettings.isUniverseEnabledForAvatarVideo,
					elegibleToSeeVoiceUpsell = p1.elegibleToSeeVoiceUpsell
				}
			end
		}
	end
}