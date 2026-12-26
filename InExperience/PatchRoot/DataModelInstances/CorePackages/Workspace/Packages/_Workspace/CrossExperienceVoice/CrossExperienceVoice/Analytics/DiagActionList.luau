-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local DiagEventTypes = require(script:FindFirstAncestor("CrossExperienceVoice").Parent.SocialLuaAnalytics).Analytics.Enums.DiagEventTypes

return {
	[require(script.Parent.EventNames).PartyVoiceConnectedParticipantsOnJoin] = {
		type = DiagEventTypes.Counter,
		name = game:DefineFastString("PartyVoiceConnectedParticipantsOnJoinCounter", "PartyVoiceConnectedParticipantsOnJoin")
	}
}