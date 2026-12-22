local MessageBusModule = require(script:FindFirstAncestor("ToastNotifications").Parent.MessageBus.messageBus)
local PROTOCOLNAME = require(script.Parent.ToastProtocol).PROTOCOL_NAME

local function createRegistry()
	local t = {}
	
	return function(Key, Key1)
		-- upvalues: t (copy)
		local Entry = t[Key] or {}
		t[Key] = Entry
		Entry[Key1] = true
		
		return function()
			-- upvalues: Entry (copy), Key1 (copy)
			Entry[Key1] = nil
		end
	end, function(p1, p2)
		-- upvalues: t (copy)
		local Entry = if p1 == nil then nil else t[p1]
		
		if Entry == nil then return end
		for i in table.clone(Entry) do
			task.spawn(i, p2)
		end
	end
end

return function()
	-- upvalues: createRegistry (copy), MessageBusModule (copy), PROTOCOLNAME (copy)
	local Registry, Registry2 = createRegistry()
	local Registry1, Registry2_1 = createRegistry()
	local Registry3, Registry2_2 = createRegistry()
	local Registry4, Registry2_3 = createRegistry()
	local Registry5, Registry2_4 = createRegistry()
	local config = {
		onReceive = Registry,
		onShown = Registry1,
		onUserAction = Registry3,
		onDismiss = Registry4,
		onTimerElapsed = Registry5,
		updateState = function(NotificationId, StateName)
			-- upvalues: MessageBusModule (upval), PROTOCOLNAME (upval)
			MessageBusModule.publish(MessageBusModule.getMessageId(PROTOCOLNAME, "updateToastNotificationState"), { notificationId = NotificationId, stateName = StateName })
		end
	}
	
	function config.dismiss(NotificationId)
		-- upvalues: config (copy), MessageBusModule (upval), PROTOCOLNAME (upval)
		if config.dispatch.close then
			config.dispatch.close(NotificationId)
		end
		MessageBusModule.publish(MessageBusModule.getMessageId(PROTOCOLNAME, "dismissToastNotification"), { notificationId = NotificationId })
	end
	
	config.dispatch = {
		close = nil,
		receive = function(p1)
			-- upvalues: Registry2 (copy)
			Registry2(p1.notificationType, p1)
		end,
		shown = function(p1)
			-- upvalues: Registry2_1 (copy)
			Registry2_1(p1.notificationType, p1)
		end,
		userAction = function(p1)
			-- upvalues: Registry2_2 (copy)
			Registry2_2(p1.notificationType, p1)
		end,
		dismissed = function(p1, p2)
			-- upvalues: Registry2_3 (copy)
			Registry2_3(p2, p1)
		end,
		timerElapsed = function(p1)
			-- upvalues: Registry2_4 (copy)
			Registry2_4(p1.notificationType, p1)
		end
	}
	
	return config
end