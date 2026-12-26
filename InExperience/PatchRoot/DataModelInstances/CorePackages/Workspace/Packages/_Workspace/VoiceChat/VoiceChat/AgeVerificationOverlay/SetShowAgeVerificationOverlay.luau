-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return require(script:FindFirstAncestor("VoiceChat").Parent.Rodux).makeActionCreator(script.Name, function(UniverseId, IsPlaceEnabledForVoice, IsUniverseEnabledForVoice, IsVoiceEnabled, ShowVoiceOptInOverlay, IsUniverseEnabledForAvatarVideo, ElegibleToSeeVoiceUpsell)
	return {
		universeId = UniverseId,
		isPlaceEnabledForVoice = IsPlaceEnabledForVoice,
		isUniverseEnabledForVoice = IsUniverseEnabledForVoice,
		isVoiceEnabled = IsVoiceEnabled,
		isUniverseEnabledForAvatarVideo = IsUniverseEnabledForAvatarVideo,
		showVoiceOptInOverlay = ShowVoiceOptInOverlay,
		elegibleToSeeVoiceUpsell = ElegibleToSeeVoiceUpsell
	}
end)