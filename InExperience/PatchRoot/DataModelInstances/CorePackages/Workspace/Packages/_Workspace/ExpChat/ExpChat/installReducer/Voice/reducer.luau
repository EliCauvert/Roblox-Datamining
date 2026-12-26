-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("ExpChat").Parent

return require(Parent.Rodux).combineReducers({
	participants = if require(Parent.SharedFlags).GetFFlagExpChatUseVoiceParticipantsStore() then nil else require(script.Parent.participants),
	participantsMuted = require(script.Parent.participantsMuted),
	isEnabled = require(script.Parent.isEnabled),
	isVoiceUIVisible = require(script.Parent.isVoiceUIVisible)
})