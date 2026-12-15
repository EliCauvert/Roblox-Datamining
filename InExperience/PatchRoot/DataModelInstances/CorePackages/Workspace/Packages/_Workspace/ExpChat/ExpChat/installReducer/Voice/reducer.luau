local Parent = script:FindFirstAncestor("ExpChat").Parent

return require(Parent.Rodux).combineReducers({
	participants = if require(Parent.SharedFlags).GetFFlagExpChatUseVoiceParticipantsStore() then nil else require(script.Parent.participants),
	participantsMuted = require(script.Parent.participantsMuted),
	isEnabled = require(script.Parent.isEnabled),
	isVoiceUIVisible = require(script.Parent.isVoiceUIVisible)
})