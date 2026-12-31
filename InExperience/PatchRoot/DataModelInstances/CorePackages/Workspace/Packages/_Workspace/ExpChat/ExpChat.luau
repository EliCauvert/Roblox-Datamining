local Parent = script.Parent

return {
	Events = require(script.Events),
	mountClientApp = require(script.mountClientApp),
	listenToDispatch = require(script.listenToDispatch)(require(Parent.ExpChatShared).ActionBindableEvent),
	GlobalFlags = require(script.GlobalFlags),
	getExperienceChatVisualConfig = require(script.getExperienceChatVisualConfig),
	Stores = require(script.Stores),
	Hooks = {
		useExpChatMessagesReducerSlice = require(script.useExpChatMessagesReducerSlice)
	},
	isUserChatEnabled = require(script.isUserChatEnabled),
	requestSelectTab = require(script.ExternalNavigation.requestSelectTab),
	requestSelectFriendsTab = require(script.ExternalNavigation.requestSelectFriendsTab),
	isHistoricalMessage = require(script.isHistoricalMessage),
	shouldSkipHistoricalMessage = require(script.shouldSkipHistoricalMessage),
	shouldSuppressUnreadForTabMetadata = require(script.shouldSuppressUnreadForTabMetadata),
	ExpChatPerfTracker = require(Parent.ChatUIPrimitives).Telemetry.ExpChatPerfTracker,
	["jest.config"] = script["jest.config"],
	["jest.bench.config"] = script["jest.bench.config"],
	["jest.profile.config"] = script["jest.profile.config"],
	["mockDataModel-jest.config"] = script["mockDataModel-jest.config"]
}