-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("VoiceChat").Parent

return {
	SharedFlags = require(Parent.SharedFlags),
	LinkingProtocol = require(Parent.LinkingProtocol),
	Promise = require(Parent.Promise),
	VoiceChatCore = require(Parent.VoiceChatCore),
	CrossExperienceVoice = require(Parent.CrossExperienceVoice)
}