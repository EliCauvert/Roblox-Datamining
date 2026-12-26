-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent
local ActionBindableEvent = require(Parent.ExpChatShared).ActionBindableEvent

return {
	Events = require(script.Events),
	mountClientApp = require(script.mountClientApp),
	listenToDispatch = require(script.listenToDispatch)(ActionBindableEvent),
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
	["mockDataModel-jest.config"] = script["mockDataModel-jest.config"]
}