-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	dependencies = require(script.dependencies),
	["jest.config"] = script["jest.config"],
	renderToastNotificationContainer = require(script.renderToastNotification),
	ToastNotificationWrapper = require(script.ToastNotificationWrapper),
	AppToastNotificationContainer = require(script.AppToastNotificationContainer),
	ToastNotificationSnoozeManager = require(script.ToastNotificationSnoozeManager),
	ToastNotificationTypeModule = require(script.type),
	LifecycleEvents = require(script.utils.LifecycleEvents),
	Signals = require(script.Signals),
	ToastNotificationConstants = require(script.constants),
	NotificationGroups = require(script.NotificationGroups)
}