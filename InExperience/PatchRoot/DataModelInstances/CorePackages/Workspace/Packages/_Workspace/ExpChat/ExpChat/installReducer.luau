-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoduxModule = require(Parent.Rodux)
local ExpChatSharedModule = require(Parent.ExpChatShared)
local GetEnableChatInputBarConfigurationAutocompleteEnabledModule = require(ExpChat.Flags.getEnableChatInputBarConfigurationAutocompleteEnabled)
local GetFFlagUnreduxLastInputTypeChangedModule = require(ExpChat.Flags.getFFlagUnreduxLastInputTypeChanged)
local FFlagEnableVerifiedBadgeStore = require(Parent.SharedFlags).FFlagEnableVerifiedBadgeStore
local FFlagExpChatUseChannelTabsStore = require(Parent.SharedFlags).FFlagExpChatUseChannelTabsStore

return RoduxModule.combineReducers({
	ChatIntervention = require(script.ChatInterventionReducer),
	Messages = require(script.Messages),
	MutedUsers = ExpChatSharedModule.Reducers.MutedUsers,
	VerifiedUsers = if FFlagEnableVerifiedBadgeStore then nil else require(script.VerifiedUsers),
	Players = ExpChatSharedModule.Reducers.Players,
	LocalCharacter = ExpChatSharedModule.Reducers.LocalCharacter,
	TextChannels = ExpChatSharedModule.Reducers.TextChannels,
	ChatVisibility = require(script.ChatVisibility),
	CanLocalUserChat = require(script.CanLocalUserChat),
	LocalTeam = ExpChatSharedModule.Reducers.LocalTeam,
	isUsingTouch = if GetFFlagUnreduxLastInputTypeChangedModule() then nil else require(script.isUsingTouch),
	isUsingGamepad = if GetFFlagUnreduxLastInputTypeChangedModule() then nil else require(script.isUsingGamepad),
	shouldFocusChatInputBar = require(script.shouldFocusChatInputBar),
	Voice = require(script.Voice),
	BubbleChatSettings = require(script.BubbleChat),
	LegacyBubbleChatSettings = require(script.BubbleChat.LegacyChatReducer),
	ChatLayout = require(script.ChatLayout),
	AutoCastCommands = ExpChatSharedModule.Reducers.AutoCastCommands,
	Adornees = require(script.Adornees),
	ClientSettings = require(script.ClientSettings),
	AutocompleteDropdown = GetEnableChatInputBarConfigurationAutocompleteEnabledModule() and require(script.AutocompleteDropdown) or nil,
	ChannelTabs = if FFlagExpChatUseChannelTabsStore then nil else require(script.ChannelTabs),
	ReverseNudgeToxicUsers = require(script.ReverseNudgeToxicUsers)
})