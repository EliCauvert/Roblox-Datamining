local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local HttpService = game:GetService("HttpService")
local ReactModule = require(Parent.React)
local ToastNotificationModule = require(Parent.ToastNotification)
local ToastNotificationsProtocolModule = require(Parent.ToastNotificationsProtocol)
local CallToastUpdateModule = require(FriendsCalling.Enums.CallToastUpdate)
local FFlagFriendsCallingDebugTraceLuaModule = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local LoggerModule = require(FriendsCalling.Logger)
local LogFriendsCallingTelemetryModule = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurfaceModule = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local LifecycleEvents = ToastNotificationModule.LifecycleEvents
local NotificationTypeEnum = ToastNotificationModule.ToastNotificationTypeModule.NotificationTypeEnum
local Default = ToastNotificationsProtocolModule.ToastNotificationProtocol.default
local FriendsCallingEndReason = Enum.FriendsCallingEndReason
local FriendsCallingPhase = Enum.FriendsCallingPhase
local config = {
	Missed = CallToastUpdateModule.ShowMissed,
	Canceled = CallToastUpdateModule.ShowMissed
}

local function _(FriendsCallingInstance)
	-- upvalues: FriendsCallingPhase (copy), FriendsCallingEndReason (copy), config (copy), CallToastUpdateModule (copy)
	return if FriendsCallingInstance.Phase == FriendsCallingPhase.Ended and FriendsCallingInstance.EndReason ~= FriendsCallingEndReason.None then config[FriendsCallingInstance.EndReason.Name] or CallToastUpdateModule.Dismiss elseif FriendsCallingInstance.Phase == FriendsCallingPhase.Active then CallToastUpdateModule.Dismiss else CallToastUpdateModule.Keep
end

local _ = function(FriendsCallingInstances, CallId)
	for _, friendsCallingInstance in FriendsCallingInstances do
		if friendsCallingInstance.ClassName == "FriendsCallingInstance" and friendsCallingInstance.CallId == CallId then
			return friendsCallingInstance
		end
	end
	return nil
end

local function readCallPayload(ActionEventParams)
	-- upvalues: HttpService (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), ActionEventParams (copy)
		return HttpService:JSONDecode(ActionEventParams).callData
	end)
	
	if not Success or typeof(Result) ~= "string" then
		LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Toast, FriendsCallingTelemetryEventModule.ToastPayloadDecodeFailed, FriendsCallingTelemetryEventTypeModule.Error, nil, {
			error = if Success then "missing callData" else tostring(Result)
		})
		
		return nil, nil
	end
	local Success1, Result1 = pcall(function()
		-- upvalues: HttpService (upval), Result (copy)
		return HttpService:JSONDecode(Result).callId
	end)
	
	if not Success1 then
		LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Toast, FriendsCallingTelemetryEventModule.ToastPayloadDecodeFailed, FriendsCallingTelemetryEventTypeModule.Error, nil, { error = tostring(Result1) })
		
		return nil, nil
	elseif typeof(Result1) == "string" then
		return Result1, Result
	else
		LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Toast, FriendsCallingTelemetryEventModule.ToastPayloadDecodeFailed, FriendsCallingTelemetryEventTypeModule.Error, nil, { error = "missing callId" })
		
		return nil, Result
	end
end

local _ = function(p1, Dismiss)
	-- upvalues: CallToastUpdateModule (copy), Default (copy)
	if Dismiss == CallToastUpdateModule.ShowMissed then
		Default:updateNotification(p1, "missed")
		
		return
	end
	if Dismiss == CallToastUpdateModule.Dismiss then
		Default:dismissNotification(p1)
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), CallToastUpdateModule (copy), LoggerModule (copy), Default (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy), NotificationTypeEnum (copy), readCallPayload (copy), HttpService (copy), FriendsCallingPhase (copy), FriendsCallingEndReason (copy), config (copy), LifecycleEvents (copy)
	local FriendsCallingService = p1.friendsCallingService or game:GetService("FriendsCallingService")
	local UseRefResult = ReactModule.useRef({})
	
	local function _(p2)
		-- upvalues: UseRefResult (copy)
		for i, value in UseRefResult.current do
			if value == p2 then
				UseRefResult.current[i] = nil
				break
			end
		end
	end
	
	local _ = function(p3)
		-- upvalues: UseRefResult (copy)
		for i, value in UseRefResult.current do
			if value == p3 then
				return i
			end
		end
		return nil
	end
	
	local function updateToast(CallId, Dismiss)
		-- upvalues: UseRefResult (copy), CallToastUpdateModule (upval), LoggerModule (upval), Default (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval)
		local CurrentEntry = UseRefResult.current[CallId]
		
		if CurrentEntry == nil or Dismiss == CallToastUpdateModule.Keep then return end
		UseRefResult.current[CallId] = nil
		LoggerModule:debug("{} - toast {}: notificationId={}, callId={}", script.Name, Dismiss, CurrentEntry, CallId)
		
		if Dismiss == CallToastUpdateModule.ShowMissed then
			Default:updateNotification(CurrentEntry, "missed")
		elseif Dismiss == CallToastUpdateModule.Dismiss then
			Default:dismissNotification(CurrentEntry)
		end
		if FFlagFriendsCallingDebugTraceLuaModule then
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Toast, FriendsCallingTelemetryEventModule.ToastUpdated, FriendsCallingTelemetryEventTypeModule.CheckPoint, CallId, { update = Dismiss })
		end
	end
	
	ReactModule.useEffect(function()
		-- upvalues: Default (upval), NotificationTypeEnum (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), readCallPayload (upval), UseRefResult (copy), HttpService (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), FriendsCallingService (copy), LoggerModule (upval), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval)
		local ListenToDisplayNotificationResult = Default:listenToDisplayNotification(function(p4)
			-- upvalues: NotificationTypeEnum (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), readCallPayload (upval), UseRefResult (upval), HttpService (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), FriendsCallingService (upval), LoggerModule (upval), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval), Default (upval)
			if p4 == nil or p4.notificationType ~= NotificationTypeEnum.VoiceCallReceived then return end
			local CallId = nil
			local CallData = nil
			if FFlagFriendsCallingDebugTraceLuaModule then
				local CallPayload, CallPayload2 = readCallPayload(p4.lifecycleData)
				
				if CallPayload == nil or CallPayload2 == nil then
					if p4.content ~= nil and p4.content.currentState == "missed" then
						local NotificationId = p4.notificationId
						
						for i, value in UseRefResult.current do
							if value == NotificationId then
								UseRefResult.current[i] = nil
								break
							end
						end
					end
					return
				else
					CallId = CallPayload
					CallData = CallPayload2
				end
			else
				CallData = HttpService:JSONDecode(p4.lifecycleData).callData
				CallId = HttpService:JSONDecode(CallData).callId
			end
			if p4.content ~= nil and p4.content.currentState == "missed" then
				if FFlagFriendsCallingDebugTraceLuaModule then
					LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Toast, FriendsCallingTelemetryEventModule.IncomingToast, FriendsCallingTelemetryEventTypeModule.CheckPoint, CallId, { branch = "showingMissed" })
				end
				local NotificationId = p4.notificationId
				
				for i1, value1 in UseRefResult.current do
					if value1 == NotificationId then
						UseRefResult.current[i1] = nil
						break
					end
				end
				return
			else
				local FriendsCallingInstance = nil
				
				for _, FriendsCallingInstance1 in FriendsCallingService:GetChildren() do
					if FriendsCallingInstance1.ClassName == "FriendsCallingInstance" and FriendsCallingInstance1.CallId == CallId then
						FriendsCallingInstance = FriendsCallingInstance1
						break
					end
				end
				LoggerModule:debug("{} - display: notificationId={}, callId={}, phase={}, endReason={}", script.Name, p4.notificationId, CallId, if FriendsCallingInstance then FriendsCallingInstance.Phase.Name else "<no instance>", if FriendsCallingInstance then FriendsCallingInstance.EndReason.Name else "")
				local Entry = if FriendsCallingInstance then if FriendsCallingInstance.Phase == FriendsCallingPhase.Ended and FriendsCallingInstance.EndReason ~= FriendsCallingEndReason.None then config[FriendsCallingInstance.EndReason.Name] or CallToastUpdateModule.Dismiss elseif FriendsCallingInstance.Phase == FriendsCallingPhase.Active then CallToastUpdateModule.Dismiss else CallToastUpdateModule.Keep else CallToastUpdateModule.Keep
				
				if FFlagFriendsCallingDebugTraceLuaModule then
					LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Toast, FriendsCallingTelemetryEventModule.IncomingToast, FriendsCallingTelemetryEventTypeModule.CheckPoint, CallId, {
						branch = if FriendsCallingInstance == nil then "receiveCall" else Entry,
						phase = if FriendsCallingInstance then FriendsCallingInstance.Phase.Name else "none"
					})
				end
				if Entry == CallToastUpdateModule.Keep then
					UseRefResult.current[CallId] = p4.notificationId
				else
					local NotificationId = p4.notificationId
					
					if Entry == CallToastUpdateModule.ShowMissed then
						Default:updateNotification(NotificationId, "missed")
					elseif Entry == CallToastUpdateModule.Dismiss then
						Default:dismissNotification(NotificationId)
					end
				end
				if FriendsCallingInstance == nil then
					FriendsCallingService:ReceiveCall(CallData)
				end
			end
		end)
		local ListenToDismissNotificationResult = Default:listenToDismissNotification(function(p5)
			-- upvalues: LoggerModule (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), UseRefResult (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval)
			if p5 ~= nil then
				LoggerModule:debug("{} - toast dismissed: notificationId={}", script.Name, p5.notificationId)
				
				if FFlagFriendsCallingDebugTraceLuaModule then
					local NotificationId = p5.notificationId
					local v1 = nil
					
					for i, value in UseRefResult.current do
						if value == NotificationId then
							v1 = i
							break
						end
					end
					if v1 ~= nil then
						LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Toast, FriendsCallingTelemetryEventModule.ToastDismissed, FriendsCallingTelemetryEventTypeModule.CheckPoint, v1)
					end
				end
				local NotificationId1 = p5.notificationId
				
				for i1, value1 in UseRefResult.current do
					if value1 == NotificationId1 then
						UseRefResult.current[i1] = nil
						break
					end
				end
			end
		end)
		
		return function()
			-- upvalues: ListenToDisplayNotificationResult (copy), ListenToDismissNotificationResult (copy)
			ListenToDisplayNotificationResult:Disconnect()
			ListenToDismissNotificationResult:Disconnect()
		end
	end, { FriendsCallingService })
	ReactModule.useEffect(function()
		-- upvalues: LoggerModule (upval), UseRefResult (copy), updateToast (copy), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval), FriendsCallingService (copy)
		local ChangedConnections = {}
		local ChildAddedConnection = FriendsCallingService.ChildAdded:Connect(function(Child)
			-- upvalues: ChangedConnections (copy), LoggerModule (upval), UseRefResult (upval), updateToast (upval), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval)
			if Child.ClassName == "FriendsCallingInstance" and ChangedConnections[Child] == nil then
				ChangedConnections[Child] = Child.Changed:Connect(function(Property)
					-- upvalues: LoggerModule (upval), Child (copy), UseRefResult (upval), updateToast (upval), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval)
					LoggerModule:debug("{} - call {}: callId={}, phase={}, endReason={}, followed={}", script.Name, Property, Child.CallId, Child.Phase.Name, Child.EndReason.Name, (tostring(UseRefResult.current[Child.CallId] ~= nil)))
					updateToast(Child.CallId, if Child.Phase == FriendsCallingPhase.Ended and Child.EndReason ~= FriendsCallingEndReason.None then config[Child.EndReason.Name] or CallToastUpdateModule.Dismiss elseif Child.Phase == FriendsCallingPhase.Active then CallToastUpdateModule.Dismiss else CallToastUpdateModule.Keep)
				end)
				LoggerModule:debug("{} - call {}: callId={}, phase={}, endReason={}, followed={}", script.Name, "followed", Child.CallId, Child.Phase.Name, Child.EndReason.Name, (tostring(UseRefResult.current[Child.CallId] ~= nil)))
				updateToast(Child.CallId, if Child.Phase == FriendsCallingPhase.Ended and Child.EndReason ~= FriendsCallingEndReason.None then config[Child.EndReason.Name] or CallToastUpdateModule.Dismiss elseif Child.Phase == FriendsCallingPhase.Active then CallToastUpdateModule.Dismiss else CallToastUpdateModule.Keep)
				
				return
			end
		end)
		local ChildRemovedConnection = FriendsCallingService.ChildRemoved:Connect(function(Child)
			-- upvalues: ChangedConnections (copy), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval), LoggerModule (upval), UseRefResult (upval), updateToast (upval)
			local ChangedConnection = ChangedConnections[Child]
			
			if ChangedConnection == nil then return end
			ChangedConnection:Disconnect()
			ChangedConnections[Child] = nil
			local Entry = if Child.Phase == FriendsCallingPhase.Ended and Child.EndReason ~= FriendsCallingEndReason.None then config[Child.EndReason.Name] or CallToastUpdateModule.Dismiss elseif Child.Phase == FriendsCallingPhase.Active then CallToastUpdateModule.Dismiss else CallToastUpdateModule.Keep
			
			if Entry == CallToastUpdateModule.Keep then
				Entry = CallToastUpdateModule.Dismiss
			end
			LoggerModule:debug("{} - call released: callId={}, phase={}, endReason={}, update={}, followed={}", script.Name, Child.CallId, Child.Phase.Name, Child.EndReason.Name, Entry, (tostring(UseRefResult.current[Child.CallId] ~= nil)))
			updateToast(Child.CallId, Entry)
		end)
		
		for _, FriendsCallingInstance in FriendsCallingService:GetChildren() do
			if FriendsCallingInstance.ClassName == "FriendsCallingInstance" and ChangedConnections[FriendsCallingInstance] == nil then
				ChangedConnections[FriendsCallingInstance] = FriendsCallingInstance.Changed:Connect(function(Property)
					-- upvalues: LoggerModule (upval), FriendsCallingInstance (copy), UseRefResult (upval), updateToast (upval), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval)
					LoggerModule:debug("{} - call {}: callId={}, phase={}, endReason={}, followed={}", script.Name, Property, FriendsCallingInstance.CallId, FriendsCallingInstance.Phase.Name, FriendsCallingInstance.EndReason.Name, (tostring(UseRefResult.current[FriendsCallingInstance.CallId] ~= nil)))
					updateToast(FriendsCallingInstance.CallId, if FriendsCallingInstance.Phase == FriendsCallingPhase.Ended and FriendsCallingInstance.EndReason ~= FriendsCallingEndReason.None then config[FriendsCallingInstance.EndReason.Name] or CallToastUpdateModule.Dismiss elseif FriendsCallingInstance.Phase == FriendsCallingPhase.Active then CallToastUpdateModule.Dismiss else CallToastUpdateModule.Keep)
				end)
				LoggerModule:debug("{} - call {}: callId={}, phase={}, endReason={}, followed={}", script.Name, "followed", FriendsCallingInstance.CallId, FriendsCallingInstance.Phase.Name, FriendsCallingInstance.EndReason.Name, (tostring(UseRefResult.current[FriendsCallingInstance.CallId] ~= nil)))
				updateToast(FriendsCallingInstance.CallId, if FriendsCallingInstance.Phase == FriendsCallingPhase.Ended and FriendsCallingInstance.EndReason ~= FriendsCallingEndReason.None then config[FriendsCallingInstance.EndReason.Name] or CallToastUpdateModule.Dismiss elseif FriendsCallingInstance.Phase == FriendsCallingPhase.Active then CallToastUpdateModule.Dismiss else CallToastUpdateModule.Keep)
			end
		end
		return function()
			-- upvalues: ChildAddedConnection (copy), ChildRemovedConnection (copy), ChangedConnections (copy)
			ChildAddedConnection:Disconnect()
			ChildRemovedConnection:Disconnect()
			
			for _, changedConnection in ChangedConnections do
				changedConnection:Disconnect()
			end
		end
	end, { FriendsCallingService })
	ReactModule.useEffect(function()
		-- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), readCallPayload (upval), HttpService (upval), LoggerModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), FriendsCallingService (copy)
		return LifecycleEvents:RegisterCallback(LifecycleEvents.ToastEvents.UserAction, NotificationTypeEnum.VoiceCallReceived, function(p6)
			-- upvalues: FFlagFriendsCallingDebugTraceLuaModule (upval), readCallPayload (upval), HttpService (upval), LoggerModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), FriendsCallingService (upval)
			local VisualItem = p6 and p6.visualItem
			
			if p6 == nil or p6.userActionType ~= "click" or VisualItem == nil then return end
			local CallData = nil
			local CallId = nil
			if FFlagFriendsCallingDebugTraceLuaModule then
				local CallPayload, CallPayload2 = readCallPayload(VisualItem.actionEventParams)
				
				if CallPayload2 == nil or CallPayload == nil and VisualItem.visualItemName ~= "Call" then return end
				CallId = CallPayload
				CallData = CallPayload2
			else
				CallData = HttpService:JSONDecode(VisualItem.actionEventParams).callData
				CallId = HttpService:JSONDecode(CallData).callId
			end
			LoggerModule:debug("{} - toast button: {}, callId={}", script.Name, VisualItem.visualItemName, CallId)
			
			if VisualItem.visualItemName == "AnswerCall" then
				if FFlagFriendsCallingDebugTraceLuaModule then
					LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Toast, FriendsCallingTelemetryEventModule.UserToastAnswer, FriendsCallingTelemetryEventTypeModule.UserAction, CallId)
				end
				FriendsCallingService:AnswerCall(CallId)
				
				return
			elseif VisualItem.visualItemName == "DeclineCall" then
				if FFlagFriendsCallingDebugTraceLuaModule then
					LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Toast, FriendsCallingTelemetryEventModule.UserToastDecline, FriendsCallingTelemetryEventTypeModule.UserAction, CallId)
				end
				FriendsCallingService:EndCall(CallId, "ToastEndAction")
				
				return
			else
				if VisualItem.visualItemName == "Call" then
					local Data = HttpService:JSONDecode(CallData)
					local ConversationId = Data.conversationId
					local IsNotConversationIdMatch: boolean = ConversationId ~= nil and ConversationId ~= ""
					
					if FFlagFriendsCallingDebugTraceLuaModule then
						LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Toast, FriendsCallingTelemetryEventModule.UserToastCallBack, FriendsCallingTelemetryEventTypeModule.UserAction, CallId, { hasConversation = IsNotConversationIdMatch })
					end
					if IsNotConversationIdMatch or Data.inviterUserId ~= nil then
						local Config = if IsNotConversationIdMatch then { conversationId = ConversationId } else { participantIds = { Data.inviterUserId } }
						local Success, Result = pcall(function()
							-- upvalues: FriendsCallingService (upval), Config (copy)
							FriendsCallingService:StartCall(Config)
						end)
						
						if not Success then
							if FFlagFriendsCallingDebugTraceLuaModule then
								LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Toast, FriendsCallingTelemetryEventModule.UserToastCallBackFailed, FriendsCallingTelemetryEventTypeModule.Error, CallId, { error = tostring(Result) })
							end
							LoggerModule:warning("{} - Calling back {} failed: {}", script.Name, CallId, (tostring(Result)))
						end
					else
						if FFlagFriendsCallingDebugTraceLuaModule then
							LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.Toast, FriendsCallingTelemetryEventModule.UserToastCallBackFailed, FriendsCallingTelemetryEventTypeModule.Error, CallId, { error = "no conversation or caller" })
						end
						LoggerModule:warning("{} - Cannot call back {}: no conversation or caller", script.Name, CallId)
						
						return
					end
				end
			end
		end)
	end, { FriendsCallingService })
	
	return nil
end