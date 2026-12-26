-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local _ = require(script.Reducers.TextChannels)

return {
	ActionBindableEvent = require(script.ActionBindableEvent),
	Actions = require(script.Actions),
	Analytics = require(script.Analytics),
	ChannelTabDisplayLabel = require(script.ChannelTabDisplayLabel),
	Commands = require(script.Commands),
	Config = require(script.Config),
	GlobalCommands = require(script.GlobalCommands),
	Flags = require(script.Flags),
	FriendsSurfaceVisibility = require(script.FriendsSurfaceVisibility),
	Logger = require(script.Logger),
	RaiseActionAsEventMiddleware = require(script.RaiseActionAsEventMiddleware),
	Reducers = require(script.Reducers),
	TabTypes = require(script.TabTypes),
	Version = require(script.Version),
	context = require(script.context),
	countParticipantsInTextChannel = require(script.countParticipantsInTextChannel),
	getOtherDisplayNameInWhisperChannel = require(script.getOtherDisplayNameInWhisperChannel),
	getPresetIconRichText = require(script.getPresetIconRichText),
	getPresetIconSize = require(script.getPresetIconSize),
	getTextChannelDisplayMode = require(script.getTextChannelDisplayMode),
	isPresetMessage = require(script.isPresetMessage),
	markTextChannelAsDefault = require(script.markTextChannelAsDefault),
	shouldRenderTextChannelInDefaultWindow = require(script.shouldRenderTextChannelInDefaultWindow),
	watchForErrors = require(script.watchForErrors),
	["jest.config"] = script["jest.config"]
}