local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local HttpService = game:GetService("HttpService")
local ReactModule = require(Parent.React)
local ToastNotificationModule = require(Parent.ToastNotification)
local ToastNotificationsProtocolModule = require(Parent.ToastNotificationsProtocol)
local CallToastUpdateModule = require(FriendsCalling.Enums.CallToastUpdate)
local LoggerModule = require(FriendsCalling.Logger)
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
	-- upvalues: ReactModule (copy), CallToastUpdateModule (copy), LoggerModule (copy), Default (copy), NotificationTypeEnum (copy), HttpService (copy), FriendsCallingPhase (copy), FriendsCallingEndReason (copy), config (copy), LifecycleEvents (copy)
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
	
	local _ = function(p3, Dismiss)
		-- upvalues: UseRefResult (copy), CallToastUpdateModule (upval), LoggerModule (upval), Default (upval)
		local CurrentEntry = UseRefResult.current[p3]
		
		if CurrentEntry == nil or Dismiss == CallToastUpdateModule.Keep then return end
		UseRefResult.current[p3] = nil
		LoggerModule:debug("{} - toast {}: notificationId={}, callId={}", script.Name, Dismiss, CurrentEntry, p3)
		
		if Dismiss == CallToastUpdateModule.ShowMissed then
			Default:updateNotification(CurrentEntry, "missed")
			
			return
		end
		if Dismiss == CallToastUpdateModule.Dismiss then
			Default:dismissNotification(CurrentEntry)
		end
	end
	
	ReactModule.useEffect(function()
		-- upvalues: Default (upval), NotificationTypeEnum (upval), HttpService (upval), UseRefResult (copy), FriendsCallingService (copy), LoggerModule (upval), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval)
		local ListenToDisplayNotificationResult = Default:listenToDisplayNotification(function(p3)
			-- upvalues: NotificationTypeEnum (upval), HttpService (upval), UseRefResult (upval), FriendsCallingService (upval), LoggerModule (upval), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval), Default (upval)
			if p3 == nil or p3.notificationType ~= NotificationTypeEnum.VoiceCallReceived then return end
			local CallData = HttpService:JSONDecode(p3.lifecycleData).callData
			local CallId = HttpService:JSONDecode(CallData).callId
			
			if p3.content ~= nil and p3.content.currentState == "missed" then
				local NotificationId = p3.notificationId
				
				for i, value in UseRefResult.current do
					if value == NotificationId then
						UseRefResult.current[i] = nil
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
				LoggerModule:debug("{} - display: notificationId={}, callId={}, phase={}, endReason={}", script.Name, p3.notificationId, CallId, if FriendsCallingInstance then FriendsCallingInstance.Phase.Name else "<no instance>", if FriendsCallingInstance then FriendsCallingInstance.EndReason.Name else "")
				local Entry = if FriendsCallingInstance then if FriendsCallingInstance.Phase == FriendsCallingPhase.Ended and FriendsCallingInstance.EndReason ~= FriendsCallingEndReason.None then config[FriendsCallingInstance.EndReason.Name] or CallToastUpdateModule.Dismiss elseif FriendsCallingInstance.Phase == FriendsCallingPhase.Active then CallToastUpdateModule.Dismiss else CallToastUpdateModule.Keep else CallToastUpdateModule.Keep
				
				if Entry == CallToastUpdateModule.Keep then
					UseRefResult.current[CallId] = p3.notificationId
				else
					local NotificationId = p3.notificationId
					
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
		local ListenToDismissNotificationResult = Default:listenToDismissNotification(function(p4)
			-- upvalues: LoggerModule (upval), UseRefResult (upval)
			if p4 ~= nil then
				LoggerModule:debug("{} - toast dismissed: notificationId={}", script.Name, p4.notificationId)
				local NotificationId = p4.notificationId
				
				for i, value in UseRefResult.current do
					if value == NotificationId then
						UseRefResult.current[i] = nil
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
		-- upvalues: LoggerModule (upval), UseRefResult (copy), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval), Default (upval), FriendsCallingService (copy)
		local ChangedConnections = {}
		local ChildAddedConnection = FriendsCallingService.ChildAdded:Connect(function(Child)
			-- upvalues: ChangedConnections (copy), LoggerModule (upval), UseRefResult (upval), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval), Default (upval)
			if Child.ClassName ~= "FriendsCallingInstance" or ChangedConnections[Child] ~= nil then return end
			ChangedConnections[Child] = Child.Changed:Connect(function(Property)
				-- upvalues: LoggerModule (upval), Child (copy), UseRefResult (upval), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval), Default (upval)
				LoggerModule:debug("{} - call {}: callId={}, phase={}, endReason={}, followed={}", script.Name, Property, Child.CallId, Child.Phase.Name, Child.EndReason.Name, (tostring(UseRefResult.current[Child.CallId] ~= nil)))
				local CallId = Child.CallId
				local Entry = if Child.Phase == FriendsCallingPhase.Ended and Child.EndReason ~= FriendsCallingEndReason.None then config[Child.EndReason.Name] or CallToastUpdateModule.Dismiss elseif Child.Phase == FriendsCallingPhase.Active then CallToastUpdateModule.Dismiss else CallToastUpdateModule.Keep
				local CurrentEntry = UseRefResult.current[CallId]
				
				if CurrentEntry ~= nil then
					if Entry == CallToastUpdateModule.Keep then return end
					UseRefResult.current[CallId] = nil
					LoggerModule:debug("{} - toast {}: notificationId={}, callId={}", script.Name, Entry, CurrentEntry, CallId)
					
					if Entry == CallToastUpdateModule.ShowMissed then
						Default:updateNotification(CurrentEntry, "missed")
						
						return
					end
					if Entry == CallToastUpdateModule.Dismiss then
						Default:dismissNotification(CurrentEntry)
					end
				end
			end)
			LoggerModule:debug("{} - call {}: callId={}, phase={}, endReason={}, followed={}", script.Name, "followed", Child.CallId, Child.Phase.Name, Child.EndReason.Name, (tostring(UseRefResult.current[Child.CallId] ~= nil)))
			local CallId = Child.CallId
			local Entry = if Child.Phase == FriendsCallingPhase.Ended and Child.EndReason ~= FriendsCallingEndReason.None then config[Child.EndReason.Name] or CallToastUpdateModule.Dismiss elseif Child.Phase == FriendsCallingPhase.Active then CallToastUpdateModule.Dismiss else CallToastUpdateModule.Keep
			local CurrentEntry = UseRefResult.current[CallId]
			
			if CurrentEntry ~= nil then
				if Entry == CallToastUpdateModule.Keep then return end
				UseRefResult.current[CallId] = nil
				LoggerModule:debug("{} - toast {}: notificationId={}, callId={}", script.Name, Entry, CurrentEntry, CallId)
				
				if Entry == CallToastUpdateModule.ShowMissed then
					Default:updateNotification(CurrentEntry, "missed")
					
					return
				end
				if Entry == CallToastUpdateModule.Dismiss then
					Default:dismissNotification(CurrentEntry)
				end
			end
		end)
		local ChildRemovedConnection = FriendsCallingService.ChildRemoved:Connect(function(Child)
			-- upvalues: ChangedConnections (copy), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval), LoggerModule (upval), UseRefResult (upval), Default (upval)
			local ChangedConnection = ChangedConnections[Child]
			
			if ChangedConnection == nil then return end
			ChangedConnection:Disconnect()
			ChangedConnections[Child] = nil
			local Entry = if Child.Phase == FriendsCallingPhase.Ended and Child.EndReason ~= FriendsCallingEndReason.None then config[Child.EndReason.Name] or CallToastUpdateModule.Dismiss elseif Child.Phase == FriendsCallingPhase.Active then CallToastUpdateModule.Dismiss else CallToastUpdateModule.Keep
			
			if Entry == CallToastUpdateModule.Keep then
				Entry = CallToastUpdateModule.Dismiss
			end
			LoggerModule:debug("{} - call released: callId={}, phase={}, endReason={}, update={}, followed={}", script.Name, Child.CallId, Child.Phase.Name, Child.EndReason.Name, Entry, (tostring(UseRefResult.current[Child.CallId] ~= nil)))
			local CallId = Child.CallId
			local CurrentEntry = UseRefResult.current[CallId]
			
			if CurrentEntry ~= nil then
				if Entry == CallToastUpdateModule.Keep then return end
				UseRefResult.current[CallId] = nil
				LoggerModule:debug("{} - toast {}: notificationId={}, callId={}", script.Name, Entry, CurrentEntry, CallId)
				
				if Entry == CallToastUpdateModule.ShowMissed then
					Default:updateNotification(CurrentEntry, "missed")
					
					return
				end
				if Entry == CallToastUpdateModule.Dismiss then
					Default:dismissNotification(CurrentEntry)
				end
			end
		end)
		
		for _, FriendsCallingInstance in FriendsCallingService:GetChildren() do
			if FriendsCallingInstance.ClassName == "FriendsCallingInstance" and ChangedConnections[FriendsCallingInstance] == nil then
				ChangedConnections[FriendsCallingInstance] = FriendsCallingInstance.Changed:Connect(function(Property)
					-- upvalues: LoggerModule (upval), FriendsCallingInstance (copy), UseRefResult (upval), FriendsCallingPhase (upval), FriendsCallingEndReason (upval), config (upval), CallToastUpdateModule (upval), Default (upval)
					LoggerModule:debug("{} - call {}: callId={}, phase={}, endReason={}, followed={}", script.Name, Property, FriendsCallingInstance.CallId, FriendsCallingInstance.Phase.Name, FriendsCallingInstance.EndReason.Name, (tostring(UseRefResult.current[FriendsCallingInstance.CallId] ~= nil)))
					local CallId = FriendsCallingInstance.CallId
					local Entry = if FriendsCallingInstance.Phase == FriendsCallingPhase.Ended and FriendsCallingInstance.EndReason ~= FriendsCallingEndReason.None then config[FriendsCallingInstance.EndReason.Name] or CallToastUpdateModule.Dismiss elseif FriendsCallingInstance.Phase == FriendsCallingPhase.Active then CallToastUpdateModule.Dismiss else CallToastUpdateModule.Keep
					local CurrentEntry = UseRefResult.current[CallId]
					
					if CurrentEntry ~= nil then
						if Entry == CallToastUpdateModule.Keep then return end
						UseRefResult.current[CallId] = nil
						LoggerModule:debug("{} - toast {}: notificationId={}, callId={}", script.Name, Entry, CurrentEntry, CallId)
						
						if Entry == CallToastUpdateModule.ShowMissed then
							Default:updateNotification(CurrentEntry, "missed")
							
							return
						end
						if Entry == CallToastUpdateModule.Dismiss then
							Default:dismissNotification(CurrentEntry)
						end
					end
				end)
				LoggerModule:debug("{} - call {}: callId={}, phase={}, endReason={}, followed={}", script.Name, "followed", FriendsCallingInstance.CallId, FriendsCallingInstance.Phase.Name, FriendsCallingInstance.EndReason.Name, (tostring(UseRefResult.current[FriendsCallingInstance.CallId] ~= nil)))
				local CallId = FriendsCallingInstance.CallId
				local Entry = if FriendsCallingInstance.Phase == FriendsCallingPhase.Ended and FriendsCallingInstance.EndReason ~= FriendsCallingEndReason.None then config[FriendsCallingInstance.EndReason.Name] or CallToastUpdateModule.Dismiss elseif FriendsCallingInstance.Phase == FriendsCallingPhase.Active then CallToastUpdateModule.Dismiss else CallToastUpdateModule.Keep
				local CurrentEntry = UseRefResult.current[CallId]
				
				if CurrentEntry ~= nil and Entry ~= CallToastUpdateModule.Keep then
					UseRefResult.current[CallId] = nil
					LoggerModule:debug("{} - toast {}: notificationId={}, callId={}", script.Name, Entry, CurrentEntry, CallId)
					
					if Entry == CallToastUpdateModule.ShowMissed then
						Default:updateNotification(CurrentEntry, "missed")
					elseif Entry == CallToastUpdateModule.Dismiss then
						Default:dismissNotification(CurrentEntry)
					end
				end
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
		-- upvalues: LifecycleEvents (upval), NotificationTypeEnum (upval), HttpService (upval), LoggerModule (upval), FriendsCallingService (copy)
		return LifecycleEvents:RegisterCallback(LifecycleEvents.ToastEvents.UserAction, NotificationTypeEnum.VoiceCallReceived, function(p4)
			-- upvalues: HttpService (upval), LoggerModule (upval), FriendsCallingService (upval)
			local VisualItem = p4 and p4.visualItem
			
			if p4 == nil or p4.userActionType ~= "click" or VisualItem == nil then return end
			local CallData = HttpService:JSONDecode(VisualItem.actionEventParams).callData
			local CallId = HttpService:JSONDecode(CallData).callId
			LoggerModule:debug("{} - toast button: {}, callId={}", script.Name, VisualItem.visualItemName, CallId)
			
			if VisualItem.visualItemName == "AnswerCall" then
				FriendsCallingService:AnswerCall(CallId)
				
				return
			end
			if VisualItem.visualItemName == "DeclineCall" then
				FriendsCallingService:EndCall(CallId, "ToastEndAction")
				
				return
			end
			if VisualItem.visualItemName == "Call" then
				local Data = HttpService:JSONDecode(CallData)
				local ConversationId = Data.conversationId
				local IsNotConversationIdMatch: boolean = ConversationId ~= nil and ConversationId ~= ""
				
				if not IsNotConversationIdMatch and Data.inviterUserId == nil then
					LoggerModule:warning("{} - Cannot call back {}: no conversation or caller", script.Name, CallId)
					
					return
				end
				local Config = if IsNotConversationIdMatch then { conversationId = ConversationId } else { participantIds = { Data.inviterUserId } }
				local Success, Result = pcall(function()
					-- upvalues: FriendsCallingService (upval), Config (copy)
					FriendsCallingService:StartCall(Config)
				end)
				
				if not Success then
					LoggerModule:warning("{} - Calling back {} failed: {}", script.Name, CallId, (tostring(Result)))
				end
			end
		end)
	end, { FriendsCallingService })
	
	return nil
end