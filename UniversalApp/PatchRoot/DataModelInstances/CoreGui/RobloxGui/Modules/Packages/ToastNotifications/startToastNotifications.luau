local Parent = script:FindFirstAncestor("ToastNotifications").Parent
local GetFunction = require(Parent.AppShell.transientRequestsOf).get
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local ObserveUserModule = require(Parent.Data.observeUser)
local SessionsModule = require(Parent.Sessionization.Generated.Sessions)
local MessageBusModule = require(Parent.MessageBus.messageBus)
local GetPlatformTargetModule = require(Parent.TelemetryFields.getPlatformTarget)
local CreateApiModule = require(script.Parent.createApi)
local ItemsOfModule = require(script.Parent.itemsOf)
local ToastNotificationAnalyticsModule = require(script.Parent.ToastNotificationAnalytics)
local ToastPlatformModule = require(script.Parent.ToastPlatform)
local ToastProtocolModule = require(script.Parent.ToastProtocol)
local PROTOCOLNAME = ToastProtocolModule.PROTOCOL_NAME
local APPCHANNEL = ToastProtocolModule.APP_CHANNEL
local DUALCHANNEL = ToastProtocolModule.DUAL_CHANNEL
local DESKTOPCHANNEL = ToastProtocolModule.DESKTOP_CHANNEL
local USERACTIONMESSAGE = ToastProtocolModule.USER_ACTION_MESSAGE
local config = {
	Growth = true,
	Primary = true,
	Secondary = true,
	Alert = true
}

return function(p1, p2)
	-- upvalues: RuntimeHostModule (copy), CreateApiModule (copy), MessageBusModule (copy), GetFunction (copy), PROTOCOLNAME (copy), SessionsModule (copy), ToastNotificationAnalyticsModule (copy), ItemsOfModule (copy), config (copy), USERACTIONMESSAGE (copy), APPCHANNEL (copy), DUALCHANNEL (copy), ToastPlatformModule (copy), DESKTOPCHANNEL (copy), ObserveUserModule (copy), GetPlatformTargetModule (copy)
	local P0 = p1 or RuntimeHostModule.getRuntimeHost()
	local P1 = p2 or CreateApiModule()
	local GetResult = GetFunction(P0)
	
	if GetResult == nil then
		return function() end
	end
	local function _(p3)
		-- upvalues: MessageBusModule (copy), PROTOCOLNAME (upval)
		return MessageBusModule.getMessageId(PROTOCOLNAME, p3)
	end
	
	local v1 = nil
	
	local function listen()
		-- upvalues: SessionsModule (upval), ToastNotificationAnalyticsModule (upval), P0 (copy), MessageBusModule (copy), PROTOCOLNAME (upval), P1 (copy), ItemsOfModule (upval), config (upval), GetResult (copy), USERACTIONMESSAGE (upval), APPCHANNEL (upval), DUALCHANNEL (upval), ToastPlatformModule (upval), DESKTOPCHANNEL (upval), ObserveUserModule (upval), GetPlatformTargetModule (upval)
		local T = {}
		local Flag = false
		local NotificationTypes = {}
		
		local function log(p3, ActionType)
			-- upvalues: SessionsModule (upval), ToastNotificationAnalyticsModule (upval), P0 (upval)
			if ActionType == "displayed" then
				SessionsModule.toastNotification.set()
			elseif ActionType == "dismissed" or ActionType == "ignored" then
				SessionsModule.toastNotification.remove()
			end
			ToastNotificationAnalyticsModule.logToastNotificationEvent({
				actionType = ActionType,
				notificationType = p3.notificationType,
				notificationId = p3.id,
				recipientUserId = P0.identity.userId(),
				deliverTimestamp = p3.deliverTimestamp,
				timeToActionMs = (P0.clock.now() - p3.displayedAt) * 1000,
				clientEventsPayload = p3.clientEventsPayload
			})
		end
		
		local function _(NotificationId)
			-- upvalues: MessageBusModule (upval), PROTOCOLNAME (upval)
			MessageBusModule.publish(MessageBusModule.getMessageId(PROTOCOLNAME, "dismissToastNotification"), { notificationId = NotificationId })
		end
		
		local function runAction(p3, p4)
			-- upvalues: MessageBusModule (upval), PROTOCOLNAME (upval), T (ref)
			if p4.actionType == "dismiss" then
				MessageBusModule.publish(MessageBusModule.getMessageId(PROTOCOLNAME, "dismissToastNotification"), { notificationId = p3.id })
				T[p3.id] = nil
				
				if p3.handle ~= nil then
					p3.handle.dismiss()
					
					return
				end
			elseif p4.actionType == "updateState" and p4.nextState ~= nil and p4.nextState ~= "" then
				MessageBusModule.publish(MessageBusModule.getMessageId(PROTOCOLNAME, "updateToastNotificationState"), { notificationId = p3.id, stateName = p4.nextState })
			end
		end
		
		local function activate(p3, p4)
			-- upvalues: log (copy), P1 (upval), runAction (copy)
			if p4.eventName then
				log(p3, p4.eventName)
			end
			if p4.actionEventParams then
				P1.dispatch.userAction({
					userActionType = "click",
					notificationId = p3.id,
					notificationType = p3.notificationType,
					eventName = p4.eventName,
					parameters = p4.actionEventParams
				})
			end
			local Actions = p4.actions or {}
			for _, action in Actions do
				runAction(p3, action)
			end
		end
		
		local SubscribeResult = MessageBusModule.subscribe(MessageBusModule.getMessageId(PROTOCOLNAME, "displayToastNotification"), function(p5)
			-- upvalues: Flag (ref), NotificationTypes (copy), P1 (upval), ItemsOfModule (upval), T (ref), activate (copy), config (upval), log (copy), P0 (upval), MessageBusModule (upval), PROTOCOLNAME (upval), GetResult (upval)
			if Flag or p5 == nil then return end
			local Content = p5.content
			local NotificationType = p5.notificationType or Content and Content.notificationType
			local NotificationId = p5.notificationId or Content and Content.id
			
			if NotificationType ~= nil and NotificationId ~= nil then
				NotificationTypes[NotificationId] = NotificationType
			end
			P1.dispatch.receive({
				notificationId = NotificationId,
				notificationType = NotificationType,
				lifecycleData = p5.lifecycleData,
				content = Content,
				deliverTimestamp = p5.deliverTimestamp
			})
			
			if Content == nil or Content.id == nil then return end
			local Id = Content.id
			local State = Content.states and Content.states[Content.currentState]
			
			if State == nil then return end
			local TextBodyEntry = ItemsOfModule(State, "textBody")[1]
			local Entry = T[Id]
			
			local function dispatchShown(IsUpdate)
				-- upvalues: P1 (upval), Id (copy), NotificationType (copy), Content (copy), ItemsOfModule (upval), State (copy)
				P1.dispatch.shown({
					id = Id,
					notificationType = NotificationType,
					currentState = Content.currentState,
					isUpdate = IsUpdate,
					firstButtonParameters = ItemsOfModule(State, "button")[1] and ItemsOfModule(State, "button")[1].actionEventParams
				})
			end
			
			local function _(p6)
				-- upvalues: T (upval), Id (copy), activate (upval)
				return function()
					-- upvalues: T (upval), Id (upval), activate (upval), p6 (copy)
					if T[Id] ~= nil then
						activate(T[Id], p6)
					end
				end
			end
			
			local Actions = {}
			
			for _, value in ItemsOfModule(State, "button") do
				table.insert(Actions, {
					text = value.label and value.label.text or "",
					variant = if config[value.buttonStyle] then value.buttonStyle else nil,
					onActivated = function()
						-- upvalues: T (upval), Id (copy), activate (upval), value (copy)
						if T[Id] ~= nil then
							activate(T[Id], value)
						end
					end
				})
			end
			local config1 = {
				title = TextBodyEntry and (TextBodyEntry.title and TextBodyEntry.title.text),
				text = TextBodyEntry and TextBodyEntry.label and TextBodyEntry.label.text or "",
				actions = Actions,
				onActivated = if TextBodyEntry then function()
					-- upvalues: T (upval), Id (copy), activate (upval), TextBodyEntry (copy)
					if T[Id] ~= nil then
						activate(T[Id], TextBodyEntry)
					end
				end else nil,
				duration = State.timeOnScreenMs,
				onHover = function()
					-- upvalues: T (upval), Id (copy), log (upval)
					local Entry = T[Id]
					
					if Entry then
						log(Entry, "hoverOver")
					end
				end,
				onDisplayed = function()
					-- upvalues: T (upval), Id (copy), P0 (upval), log (upval), dispatchShown (copy)
					local Entry = T[Id]
					
					if Entry then
						Entry.isDisplayed = true
						Entry.displayedAt = P0.clock.now()
						log(Entry, "displayed")
						dispatchShown(false)
					end
				end,
				onDismissed = function(p6)
					-- upvalues: T (upval), Id (copy), log (upval), MessageBusModule (upval), PROTOCOLNAME (upval)
					local Entry = T[Id]
					
					if Entry == nil then return end
					T[Id] = nil
					
					if p6 == "user" then
						log(Entry, "dismissed")
						MessageBusModule.publish(MessageBusModule.getMessageId(PROTOCOLNAME, "dismissToastNotification"), { notificationId = Id })
						
						return
					end
					if p6 == "expired" then
						log(Entry, "ignored")
						MessageBusModule.publish(MessageBusModule.getMessageId(PROTOCOLNAME, "dismissToastNotification"), { notificationId = Id })
					end
				end
			}
			
			if Entry == nil then
				local config2 = {
					isDisplayed = false,
					handle = nil,
					id = Id,
					notificationType = NotificationType,
					deliverTimestamp = p5.deliverTimestamp,
					clientEventsPayload = Content.clientEventsPayload,
					displayedAt = P0.clock.now()
				}
				T[Id] = config2
				config2.handle = GetResult.showNotification(config1)
				
				return
			end
			Entry.notificationType = NotificationType
			Entry.deliverTimestamp = p5.deliverTimestamp
			Entry.clientEventsPayload = Content.clientEventsPayload
			
			if Entry.handle ~= nil then
				Entry.handle.update(config1)
			end
			if Entry.isDisplayed then
				Entry.displayedAt = P0.clock.now()
				log(Entry, "update")
				dispatchShown(true)
			end
		end, { isSticky = true })
		local SubscribeResult1 = MessageBusModule.subscribe(MessageBusModule.getMessageId(PROTOCOLNAME, "dismissToastNotification"), function(p6)
			-- upvalues: Flag (ref), NotificationTypes (copy), P1 (upval)
			if Flag then return end
			local NotificationId = p6 and p6.notificationId
			local NotificationType = if NotificationId == nil then nil else NotificationTypes[NotificationId]
			
			if NotificationType ~= nil then
				P1.dispatch.dismissed(NotificationId, NotificationType)
			end
		end)
		local SubscribeResult2 = MessageBusModule.subscribe(MessageBusModule.getMessageId(PROTOCOLNAME, USERACTIONMESSAGE), function(p6)
			-- upvalues: Flag (ref), P1 (upval)
			if Flag then return end
			if p6 and p6.userActionType == "timerElapsed" and p6.notificationType ~= nil then
				P1.dispatch.timerElapsed({
					notificationId = p6.notificationId,
					notificationType = p6.notificationType,
					parameters = p6.parameters
				})
			end
		end, { isSticky = true })
		
		function P1.dispatch.close(Key)
			-- upvalues: T (ref)
			local Entry = T[Key]
			
			if Entry ~= nil then
				T[Key] = nil
				
				if Entry.handle ~= nil then
					Entry.handle.dismiss()
				end
			end
		end
		
		local Channels = { APPCHANNEL, DUALCHANNEL }
		
		if ToastPlatformModule.shouldReceiveDesktopChannelNotifications() then
			table.insert(Channels, DESKTOPCHANNEL)
		end
		local ObserveUserModuleResult = ObserveUserModule(P0.identity, function(p6)
			-- upvalues: MessageBusModule (upval), PROTOCOLNAME (upval), Channels (copy), GetPlatformTargetModule (upval), T (ref), NotificationTypes (copy)
			MessageBusModule.publish(MessageBusModule.getMessageId(PROTOCOLNAME, "initializeToastNotifications"), {
				channels = Channels,
				userId = tostring(p6),
				platform = GetPlatformTargetModule()
			})
			
			return function()
				-- upvalues: T (upval), NotificationTypes (upval)
				local T1 = T
				T = {}
				table.clear(NotificationTypes)
				
				for _, value in T1 do
					if value.handle ~= nil then
						value.handle.dismiss()
					end
				end
			end
		end)
		
		return function()
			-- upvalues: Flag (ref), ObserveUserModuleResult (copy), SubscribeResult (copy), SubscribeResult1 (copy), SubscribeResult2 (copy), P1 (upval), T (ref)
			Flag = true
			ObserveUserModuleResult()
			SubscribeResult()
			SubscribeResult1()
			SubscribeResult2()
			P1.dispatch.close = nil
			local T1 = T
			T = {}
			
			for _, value in T1 do
				if value.handle ~= nil then
					value.handle.dismiss()
				end
			end
		end
	end
	
	if not P0.lifecycle.isInExperience(false) then
		v1 = listen()
	end
	local OnExperienceJoinResult = P0.lifecycle.onExperienceJoin(function()
		-- upvalues: v1 (ref)
		if v1 then
			local Callback: () -> () = v1
			v1 = nil
			Callback()
		end
	end)
	local OnExperienceLeaveResult = P0.lifecycle.onExperienceLeave(function()
		-- upvalues: v1 (ref), listen (copy)
		if v1 == nil then
			v1 = listen()
		end
	end)
	
	return function()
		-- upvalues: OnExperienceJoinResult (copy), OnExperienceLeaveResult (copy), v1 (ref)
		OnExperienceJoinResult()
		OnExperienceLeaveResult()
		
		if v1 then
			local Callback: () -> () = v1
			v1 = nil
			Callback()
		end
	end
end