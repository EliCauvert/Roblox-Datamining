-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local MessageBusService = game:GetService("MessageBusService")
local Players = game:GetService("Players")
local Parent = script.Parent
local Parent1 = Parent.Parent
local _ = require(Parent.ToastNotificationProtocolTypes)
local ToastNotificationProtocolConstantsModule = require(Parent.ToastNotificationProtocolConstants)
local GetPlatformTargetFunction = require(Parent1.Analytics).getPlatformTarget
local Module = {}
Module.__index = Module
game:DefineFastFlag("LuaAppInitializeToastNotificationEventParams2", false)

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

function Module:setupNotifications(Channels)
	-- upvalues: GetPlatformTargetFunction (copy), Players (copy), MessageBusService (copy), ToastNotificationProtocolConstantsModule (copy)
	if #Channels > 0 then
		local UserId: string? = nil
		local Platform = nil
		
		if game:GetFastFlag("LuaAppInitializeToastNotificationEventParams2") then
			Platform = GetPlatformTargetFunction()
			UserId = if Players.LocalPlayer then tostring(Players.LocalPlayer.UserId) else ""
		end
		MessageBusService:Publish(ToastNotificationProtocolConstantsModule.MESSAGE_INIT_TOAST_NOTIF, {
			channels = Channels,
			userId = UserId,
			platform = Platform
		})
	end
end

function Module:updateNotification(NotificationId, StateName)
	-- upvalues: MessageBusService (copy), ToastNotificationProtocolConstantsModule (copy)
	if NotificationId and StateName then
		MessageBusService:Publish(ToastNotificationProtocolConstantsModule.MESSAGE_UPDATE_TOAST_NOTIF, { notificationId = NotificationId, stateName = StateName })
	end
end

function Module:voltronBroadcast(Mid, p1)
	-- upvalues: MessageBusService (copy)
	if Mid then
		MessageBusService:Publish(Mid, p1)
	end
end

function Module:dismissNotification(NotificationId)
	-- upvalues: MessageBusService (copy), ToastNotificationProtocolConstantsModule (copy)
	if NotificationId then
		MessageBusService:Publish(ToastNotificationProtocolConstantsModule.MESSAGE_DISMISS_TOAST_NOTIF, { notificationId = NotificationId })
	end
end

function Module:listenToDisplayNotification(Callback)
	-- upvalues: MessageBusService (copy), ToastNotificationProtocolConstantsModule (copy)
	return MessageBusService:Subscribe(ToastNotificationProtocolConstantsModule.MESSAGE_DISPLAY_TOAST_NOTIF, Callback, false, true)
end

function Module:listenToDismissNotification(Callback)
	-- upvalues: MessageBusService (copy), ToastNotificationProtocolConstantsModule (copy)
	return MessageBusService:Subscribe(ToastNotificationProtocolConstantsModule.MESSAGE_DISMISS_TOAST_NOTIF, Callback, false, true)
end

Module.default = Module.new()

return Module