-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local FFlagChatPushUpsellPromptsEnabled = require(script.Parent.SharedFlags).FFlagChatPushUpsellPromptsEnabled

return {
	["jest.config"] = script["jest.config"],
	setupNotificationsUpsell = require(script.setupNotificationsUpsell),
	setupPushNotificationsUpsell = require(script.setupPushNotificationsUpsell),
	NotificationsUpsellConstants = require(script.NotificationsUpsellConstants),
	ModalEventConstants = require(script.Analytics.ModalEventConstants),
	PushUpsellEventConfig = require(script.Analytics.RobloxTelemetryConfigs.PushUpsellEventName),
	requestPushNotificationPermission = require(script.requestPushNotificationPermission),
	NativePushNotificationPermissionPrompt = require(script.NativePushNotificationPermissionPrompt),
	ChatPushUpsellLegacyPrompt = if FFlagChatPushUpsellPromptsEnabled then require(script.ChatPushUpsellLegacyPrompt) else nil,
	PushPermissionClientAttributes = require(script.PushPermissionClientAttributes.buildPushPermissionClientAttributes),
	usePushPermissionClientAttributes = require(script.PushPermissionClientAttributes.usePushPermissionClientAttributes)
}