local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local SignalsModule = require(FriendsCalling.Parent.Signals)
local FFlagFriendsCallingCallEndedSnackbarModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallEndedSnackbar)
local FFlagFriendsCallingCallVolumeSliderFollowsEngineModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallVolumeSliderFollowsEngine)
local FFlagFriendsCallingDebugTraceLuaModule = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local GetCallSnackbarStoreModule = require(FriendsCalling.Stores.GetCallSnackbarStore)
local _ = require(FriendsCalling.Components.CallSnackbar.CallSnackbarMessage)
local GetCallEndedSnackbarMessageModule = require(FriendsCalling.Components.CallSnackbar.getCallEndedSnackbarMessage)
local LogFriendsCallingTelemetryModule = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurfaceModule = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local LoggerModule = require(FriendsCalling.Logger)
local GetLocalUserIdModule = require(FriendsCalling.Utils.getLocalUserId)
local IsRingingForSomeoneElseModule = require(FriendsCalling.Utils.isRingingForSomeoneElse)
local FriendsCallingEndReason = Enum.FriendsCallingEndReason
local _ = Enum.FriendsCallingParticipantStatus
local FriendsCallingPhase = Enum.FriendsCallingPhase
local config = {
	Failed = true,
	FailedCallLeg = true,
	FailedConnection = true,
	FailedNonConnection = true,
	RemoteHangup = true,
	NoReason = true
}

local function _(Canceled, p1, p2): boolean
	-- upvalues: config (copy), FriendsCallingEndReason (copy), GetLocalUserIdModule (copy)
	return if config[Canceled.Name] then true elseif Canceled == FriendsCallingEndReason.Declined then p1 ~= 0 and p1 == GetLocalUserIdModule() else Canceled == FriendsCallingEndReason.Canceled and (not p2 and (p1 ~= 0 and p1 ~= GetLocalUserIdModule()))
end

local config1 = {
	Phase = true,
	EndReason = true,
	IsDeafened = true,
	ConversationId = true
}

local _ = function(p1)
	if typeof(p1) == "EnumItem" then
		return p1.Name
	end
	if typeof(p1) == "table" then
		local Name = p1.Name
		
		if typeof(Name) == "string" then
			return Name
		end
	end
	return (tostring(p1))
end

local _ = function(p1)
	local CallId = p1.CallId
	
	return if typeof(CallId) == "string" then CallId else ""
end

local _ = function(Object): number
	local Count = 0
	
	for _, FriendsCallingParticipant in Object:GetChildren() do
		if FriendsCallingParticipant.ClassName == "FriendsCallingParticipant" then
			Count += 1
		end
	end
	return Count
end

local _ = function(Player)
	return {
		userId = Player.UserId,
		status = Player.Status,
		leaveReason = Player.LeaveReason.Name,
		volume = Player.Volume,
		isLocalMuted = Player.IsLocalMuted,
		isSpeaking = Player.IsSpeaking,
		error = Player.Error.Name
	}
end

local function readCall(Sound)
	local Participants = {}
	
	for _, FriendsCallingParticipant in Sound:GetChildren() do
		if FriendsCallingParticipant.ClassName == "FriendsCallingParticipant" then
			table.insert(Participants, {
				userId = FriendsCallingParticipant.UserId,
				status = FriendsCallingParticipant.Status,
				leaveReason = FriendsCallingParticipant.LeaveReason.Name,
				volume = FriendsCallingParticipant.Volume,
				isLocalMuted = FriendsCallingParticipant.IsLocalMuted,
				isSpeaking = FriendsCallingParticipant.IsSpeaking,
				error = FriendsCallingParticipant.Error.Name
			})
		end
	end
	return {
		callId = Sound.CallId,
		phase = Sound.Phase,
		initiatorUserId = Sound.InitiatorUserId,
		endReason = Sound.EndReason,
		volume = Sound.Volume,
		isDeafened = Sound.IsDeafened,
		conversationId = tostring(Sound.ConversationId),
		participants = Participants
	}
end

local _ = function(p1): boolean
	-- upvalues: FriendsCallingPhase (copy), IsRingingForSomeoneElseModule (copy)
	return p1.phase ~= FriendsCallingPhase.Ended and not IsRingingForSomeoneElseModule(p1)
end

local function disconnectObservedCall(p1)
	for _, connection in p1.connections do
		connection:Disconnect()
	end
	for _, participantConnection in p1.participantConnections do
		participantConnection:Disconnect()
	end
end

return function(Object, p2)
	-- upvalues: SignalsModule (copy), FFlagFriendsCallingCallVolumeSliderFollowsEngineModule (copy), FriendsCallingPhase (copy), readCall (copy), IsRingingForSomeoneElseModule (copy), LoggerModule (copy), FFlagFriendsCallingCallEndedSnackbarModule (copy), config (copy), FriendsCallingEndReason (copy), GetLocalUserIdModule (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy), disconnectObservedCall (copy), GetCallEndedSnackbarMessageModule (copy), GetCallSnackbarStoreModule (copy), config1 (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(true)
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: Signal1 (copy)
		local SignalResult = Signal1(p3)
		
		return if SignalResult then SignalResult.callId else nil
	end)
	local Computed1 = SignalsModule.createComputed(function(p3): boolean
		-- upvalues: Signal1 (copy)
		return Signal1(p3) ~= nil
	end)
	local Computed2 = if FFlagFriendsCallingCallVolumeSliderFollowsEngineModule then SignalsModule.createComputed(function(p3)
		-- upvalues: Signal1 (copy), FriendsCallingPhase (upval)
		local SignalResult = Signal1(p3)
		
		return if SignalResult and SignalResult.phase == FriendsCallingPhase.Active then SignalResult.volume else nil
	end) else function(_)
		return nil
	end
	local List = {}
	local ArrivalOrder = 0
	local v1 = nil
	
	local function publish()
		-- upvalues: List (copy), readCall (upval), FriendsCallingPhase (upval), IsRingingForSomeoneElseModule (upval), v1 (ref), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy), LoggerModule (upval)
		local Copy = table.clone(List)
		table.sort(Copy, function(A, B): boolean
			return A.arrivalOrder < B.arrivalOrder
		end)
		local List1 = {}
		local Call = nil
		local v2 = nil
		
		for _, value in Copy do
			local Call1 = readCall(value.instance)
			table.insert(List1, Call1)
			
			if Call == nil and (Call1.phase ~= FriendsCallingPhase.Ended and not IsRingingForSomeoneElseModule(Call1)) then
				Call = Call1
				v2 = value
			end
		end
		local v3 = v1
		v1 = v2
		Signal2(List1)
		Signal2_1(Call)
		
		if v3 ~= nil and v3 ~= v2 then
			Signal2_2(true)
		end
		LoggerModule:debug("{} - published: calls={}, hasCall={}, callId={}, phase={}, endReason={}, participants={}", script.Name, #List1, tostring(Call ~= nil), Call and Call.callId or "", if Call then Call.phase.Name else "", if Call then Call.endReason.Name else "", if Call then #Call.participants else 0)
	end
	
	local function unobserveCall(FriendsCallingInstance)
		-- upvalues: List (copy), v1 (ref), FFlagFriendsCallingCallEndedSnackbarModule (upval), FriendsCallingPhase (upval), config (upval), FriendsCallingEndReason (upval), GetLocalUserIdModule (upval), LoggerModule (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), disconnectObservedCall (upval), GetCallEndedSnackbarMessageModule (upval), p2 (copy), GetCallSnackbarStoreModule (upval), publish (copy)
		for i, value in List do
			if value.instance == FriendsCallingInstance then
				local EndReason = nil
				local IsNotValueMatch: boolean = v1 ~= nil and v1 ~= value
				
				if FFlagFriendsCallingCallEndedSnackbarModule and FriendsCallingInstance.Phase == FriendsCallingPhase.Ended then
					local EndReason1 = FriendsCallingInstance.EndReason
					local InitiatorUserId = FriendsCallingInstance.InitiatorUserId
					
					if if config[EndReason1.Name] then true elseif EndReason1 == FriendsCallingEndReason.Declined then InitiatorUserId ~= 0 and InitiatorUserId == GetLocalUserIdModule() else EndReason1 == FriendsCallingEndReason.Canceled and (not IsNotValueMatch and (InitiatorUserId ~= 0 and InitiatorUserId ~= GetLocalUserIdModule())) then
						EndReason = FriendsCallingInstance.EndReason
					end
				end
				LoggerModule:debug("{} - unobserveCall: callId={}, phase={}", script.Name, FriendsCallingInstance.CallId or "", FriendsCallingInstance.Phase.Name)
				
				if FFlagFriendsCallingDebugTraceLuaModule then
					local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
					local CallUnobserved = FriendsCallingTelemetryEventModule.CallUnobserved
					local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
					local CallId = FriendsCallingInstance.CallId
					local CallId1 = if typeof(CallId) == "string" then CallId else ""
					local t = {}
					local Phase = FriendsCallingInstance.Phase
					local Name = nil
					repeat
						if typeof(Phase) == "EnumItem" then
							Name = Phase.Name
							break
						end
						if typeof(Phase) == "table" then
							local Name1 = Phase.Name
							
							if typeof(Name1) == "string" then
								Name = Name1
								break
							end
						end
						Name = tostring(Phase)
					until true
					t.phase = Name
					local EndReason2 = FriendsCallingInstance.EndReason
					local Name2 = nil
					repeat
						if typeof(EndReason2) == "EnumItem" then
							Name2 = EndReason2.Name
							break
						end
						if typeof(EndReason2) == "table" then
							local Name3 = EndReason2.Name
							
							if typeof(Name3) == "string" then
								Name2 = Name3
								break
							end
						end
						Name2 = tostring(EndReason2)
					until true
					t.endReason = Name2
					LogFriendsCallingTelemetryModule(FriendsCallingStore, CallUnobserved, CheckPoint, CallId1, t)
				end
				disconnectObservedCall(value)
				table.remove(List, i)
				
				if EndReason ~= nil then
					local CallEndedSnackbarMessageModule = GetCallEndedSnackbarMessageModule(EndReason)
					
					if CallEndedSnackbarMessageModule ~= nil then
						(p2 or GetCallSnackbarStoreModule(false)).show(CallEndedSnackbarMessageModule)
					end
				end
				publish()
				break
			end
		end
	end
	
	local function observeCall(FriendsCallingInstance)
		-- upvalues: List (copy), LoggerModule (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), ArrivalOrder (ref), publish (copy), config1 (upval)
		for _, value in List do
			if value.instance == FriendsCallingInstance then return end
		end
		LoggerModule:debug("{} - observeCall: callId={}, phase={}", script.Name, FriendsCallingInstance.CallId or "", FriendsCallingInstance.Phase.Name)
		
		if FFlagFriendsCallingDebugTraceLuaModule then
			local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
			local CallObserved = FriendsCallingTelemetryEventModule.CallObserved
			local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
			local CallId = FriendsCallingInstance.CallId
			local CallId1 = if typeof(CallId) == "string" then CallId else ""
			local t = {}
			local Phase = FriendsCallingInstance.Phase
			local Name = nil
			repeat
				if typeof(Phase) == "EnumItem" then
					Name = Phase.Name
					break
				end
				if typeof(Phase) == "table" then
					local Name1 = Phase.Name
					
					if typeof(Name1) == "string" then
						Name = Name1
						break
					end
				end
				Name = tostring(Phase)
			until true
			t.phase = Name
			local EndReason = FriendsCallingInstance.EndReason
			local Name2 = nil
			repeat
				if typeof(EndReason) == "EnumItem" then
					Name2 = EndReason.Name
					break
				end
				if typeof(EndReason) == "table" then
					local Name3 = EndReason.Name
					
					if typeof(Name3) == "string" then
						Name2 = Name3
						break
					end
				end
				Name2 = tostring(EndReason)
			until true
			t.endReason = Name2
			LogFriendsCallingTelemetryModule(FriendsCallingStore, CallObserved, CheckPoint, CallId1, t)
		end
		ArrivalOrder += 1
		local config = {
			instance = FriendsCallingInstance,
			arrivalOrder = ArrivalOrder,
			connections = {},
			participantConnections = {}
		}
		table.insert(List, config)
		
		local function _(FriendsCallingParticipant)
			-- upvalues: config (copy), LoggerModule (upval), FriendsCallingInstance (copy), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), publish (upval)
			if FriendsCallingParticipant.ClassName == "FriendsCallingParticipant" and not config.participantConnections[FriendsCallingParticipant] then
				config.participantConnections[FriendsCallingParticipant] = FriendsCallingParticipant.Changed:Connect(function(Property)
					-- upvalues: LoggerModule (upval), FriendsCallingParticipant (copy), FriendsCallingInstance (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), publish (upval)
					LoggerModule:debug("{} - child.Changed: property {}, userId={}, callId={}", script.Name, Property, FriendsCallingParticipant.UserId, FriendsCallingInstance.CallId or "")
					
					if FFlagFriendsCallingDebugTraceLuaModule and (Property == "Status" or Property == "IsLocalMuted" or Property == "LeaveReason" or Property == "Error") then
						local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
						local ParticipantPropertyChanged = FriendsCallingTelemetryEventModule.ParticipantPropertyChanged
						local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
						local CallId = FriendsCallingInstance.CallId
						local CallId1 = if typeof(CallId) == "string" then CallId else ""
						local config = { property = Property }
						local v4 = FriendsCallingParticipant[Property]
						local Name = nil
						repeat
							if typeof(v4) == "EnumItem" then
								Name = v4.Name
								break
							end
							if typeof(v4) == "table" then
								local Name1 = v4.Name
								
								if typeof(Name1) == "string" then
									Name = Name1
									break
								end
							end
							Name = tostring(v4)
						until true
						config.value = Name
						LogFriendsCallingTelemetryModule(FriendsCallingStore, ParticipantPropertyChanged, CheckPoint, CallId1, config)
					end
					publish()
				end)
			end
		end
		
		local _ = function(p3)
			-- upvalues: config (copy)
			local ParticipantConnection = config.participantConnections[p3]
			
			if ParticipantConnection then
				ParticipantConnection:Disconnect()
				config.participantConnections[p3] = nil
			end
		end
		
		table.insert(config.connections, FriendsCallingInstance.Changed:Connect(function(Property)
			-- upvalues: LoggerModule (upval), FriendsCallingInstance (copy), FFlagFriendsCallingDebugTraceLuaModule (upval), config1 (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), publish (upval)
			LoggerModule:debug("{} - call.Changed: property {}, callId={}, phase={}", script.Name, Property, FriendsCallingInstance.CallId or "", FriendsCallingInstance.Phase.Name)
			
			if FFlagFriendsCallingDebugTraceLuaModule and config1[Property] then
				local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
				local CallPropertyChanged = FriendsCallingTelemetryEventModule.CallPropertyChanged
				local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
				local CallId = FriendsCallingInstance.CallId
				local CallId1 = if typeof(CallId) == "string" then CallId else ""
				local config = { property = Property }
				local FriendsCallingInstanceEntry = FriendsCallingInstance[Property]
				local Name = nil
				repeat
					if typeof(FriendsCallingInstanceEntry) == "EnumItem" then
						Name = FriendsCallingInstanceEntry.Name
						break
					end
					if typeof(FriendsCallingInstanceEntry) == "table" then
						local Name1 = FriendsCallingInstanceEntry.Name
						
						if typeof(Name1) == "string" then
							Name = Name1
							break
						end
					end
					Name = tostring(FriendsCallingInstanceEntry)
				until true
				config.value = Name
				LogFriendsCallingTelemetryModule(FriendsCallingStore, CallPropertyChanged, CheckPoint, CallId1, config)
			end
			publish()
		end))
		table.insert(config.connections, FriendsCallingInstance.ChildAdded:Connect(function(Child: Player)
			-- upvalues: LoggerModule (upval), FriendsCallingInstance (copy), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), config (copy), publish (upval)
			if Child.ClassName == "FriendsCallingParticipant" then
				LoggerModule:debug("{} - call.ChildAdded: userId={}, callId={}", script.Name, Child.UserId, FriendsCallingInstance.CallId or "")
				
				if FFlagFriendsCallingDebugTraceLuaModule then
					local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
					local ParticipantAdded = FriendsCallingTelemetryEventModule.ParticipantAdded
					local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
					local CallId = FriendsCallingInstance.CallId
					local CallId1 = if typeof(CallId) == "string" then CallId else ""
					local t = {}
					local ParticipantCount = 0
					
					for _, FriendsCallingParticipant in FriendsCallingInstance:GetChildren() do
						if FriendsCallingParticipant.ClassName == "FriendsCallingParticipant" then
							ParticipantCount += 1
						end
					end
					t.participantCount = ParticipantCount
					local Status = Child.Status
					local Name = nil
					repeat
						if typeof(Status) == "EnumItem" then
							Name = Status.Name
							break
						end
						if typeof(Status) == "table" then
							local Name1 = Status.Name
							
							if typeof(Name1) == "string" then
								Name = Name1
								break
							end
						end
						Name = tostring(Status)
					until true
					t.status = Name
					LogFriendsCallingTelemetryModule(FriendsCallingStore, ParticipantAdded, CheckPoint, CallId1, t)
				end
			end
			if Child.ClassName == "FriendsCallingParticipant" and not config.participantConnections[Child] then
				config.participantConnections[Child] = Child.Changed:Connect(function(Property)
					-- upvalues: LoggerModule (upval), Child (copy), FriendsCallingInstance (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), publish (upval)
					LoggerModule:debug("{} - child.Changed: property {}, userId={}, callId={}", script.Name, Property, Child.UserId, FriendsCallingInstance.CallId or "")
					
					if FFlagFriendsCallingDebugTraceLuaModule and (Property == "Status" or Property == "IsLocalMuted" or Property == "LeaveReason" or Property == "Error") then
						local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
						local ParticipantPropertyChanged = FriendsCallingTelemetryEventModule.ParticipantPropertyChanged
						local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
						local CallId = FriendsCallingInstance.CallId
						local CallId1 = if typeof(CallId) == "string" then CallId else ""
						local config = { property = Property }
						local v4 = Child[Property]
						local Name = nil
						if typeof(v4) == "EnumItem" then
							Name = v4.Name
						end
						if typeof(v4) == "table" then
							local Name1 = v4.Name
							
							if typeof(Name1) == "string" then
								Name = Name1
							end
						end
						Name = tostring(v4)
					end
					publish()
				end)
			end
			publish()
		end))
		table.insert(config.connections, FriendsCallingInstance.ChildRemoved:Connect(function(Child)
			-- upvalues: LoggerModule (upval), FriendsCallingInstance (copy), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), config (copy), publish (upval)
			if Child.ClassName == "FriendsCallingParticipant" then
				LoggerModule:debug("{} - call.ChildRemoved: userId={}, callId={}", script.Name, Child.UserId, FriendsCallingInstance.CallId or "")
				
				if FFlagFriendsCallingDebugTraceLuaModule then
					local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
					local ParticipantRemoved = FriendsCallingTelemetryEventModule.ParticipantRemoved
					local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
					local CallId = FriendsCallingInstance.CallId
					local CallId1 = if typeof(CallId) == "string" then CallId else ""
					local t = {}
					local ParticipantCount = 0
					
					for _, FriendsCallingParticipant in FriendsCallingInstance:GetChildren() do
						if FriendsCallingParticipant.ClassName == "FriendsCallingParticipant" then
							ParticipantCount += 1
						end
					end
					t.participantCount = ParticipantCount
					local Status = Child.Status
					local Name = nil
					repeat
						if typeof(Status) == "EnumItem" then
							Name = Status.Name
							break
						end
						if typeof(Status) == "table" then
							local Name1 = Status.Name
							
							if typeof(Name1) == "string" then
								Name = Name1
								break
							end
						end
						Name = tostring(Status)
					until true
					t.status = Name
					LogFriendsCallingTelemetryModule(FriendsCallingStore, ParticipantRemoved, CheckPoint, CallId1, t)
				end
			end
			local ParticipantConnection = config.participantConnections[Child]
			
			if ParticipantConnection then
				ParticipantConnection:Disconnect()
				config.participantConnections[Child] = nil
			end
			publish()
		end))
		
		for _, FriendsCallingParticipant in FriendsCallingInstance:GetChildren() do
			if FriendsCallingParticipant.ClassName == "FriendsCallingParticipant" and not config.participantConnections[FriendsCallingParticipant] then
				config.participantConnections[FriendsCallingParticipant] = FriendsCallingParticipant.Changed:Connect(function(Property)
					-- upvalues: LoggerModule (upval), FriendsCallingParticipant (copy), FriendsCallingInstance (copy), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), publish (upval)
					LoggerModule:debug("{} - child.Changed: property {}, userId={}, callId={}", script.Name, Property, FriendsCallingParticipant.UserId, FriendsCallingInstance.CallId or "")
					
					if FFlagFriendsCallingDebugTraceLuaModule and (Property == "Status" or Property == "IsLocalMuted" or Property == "LeaveReason" or Property == "Error") then
						local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
						local ParticipantPropertyChanged = FriendsCallingTelemetryEventModule.ParticipantPropertyChanged
						local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
						local CallId = FriendsCallingInstance.CallId
						local CallId1 = if typeof(CallId) == "string" then CallId else ""
						local config = { property = Property }
						local v4 = FriendsCallingParticipant[Property]
						local Name = nil
						if typeof(v4) == "EnumItem" then
							Name = v4.Name
						end
						if typeof(v4) == "table" then
							local Name1 = v4.Name
							
							if typeof(Name1) == "string" then
								Name = Name1
							end
						end
						Name = tostring(v4)
					end
					publish()
				end)
			end
		end
		publish()
	end
	
	LoggerModule:debug("{} - created: watching {} for FriendsCallingInstance", script.Name, Object.ClassName)
	local ChildAddedConnection = Object.ChildAdded:Connect(function(Child)
		-- upvalues: observeCall (copy)
		if Child.ClassName == "FriendsCallingInstance" then
			observeCall(Child)
		end
	end)
	local ChildRemovedConnection = Object.ChildRemoved:Connect(function(Child)
		-- upvalues: unobserveCall (copy)
		if Child.ClassName == "FriendsCallingInstance" then
			unobserveCall(Child)
		end
	end)
	
	for _, FriendsCallingInstance in Object:GetChildren() do
		if FriendsCallingInstance.ClassName == "FriendsCallingInstance" then
			observeCall(FriendsCallingInstance)
		end
	end
	return {
		getCalls = Signal,
		getCall = Signal1,
		getCallId = Computed,
		getHasCall = Computed1,
		getActiveCallVolume = Computed2,
		getIsExpanded = Signal3,
		setVolume = function(Volume)
			-- upvalues: Object (copy), LoggerModule (upval)
			local Success, Result = pcall(function()
				-- upvalues: Object (copy), Volume (copy)
				Object:SetVolume(Volume)
				
				return nil
			end)
			
			if not Success then
				LoggerModule:warning("{} - SetVolume failed: {}", script.Name, (tostring(Result)))
			end
			return Success
		end,
		expand = function()
			-- upvalues: Signal2_2 (copy)
			Signal2_2(true)
		end,
		collapse = function()
			-- upvalues: Signal2_2 (copy)
			Signal2_2(false)
		end,
		cleanup = function()
			-- upvalues: LoggerModule (upval), ChildAddedConnection (copy), ChildRemovedConnection (copy), List (copy), disconnectObservedCall (upval), v1 (ref), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy)
			LoggerModule:debug("{} - store cleanup", script.Name)
			ChildAddedConnection:Disconnect()
			ChildRemovedConnection:Disconnect()
			
			for _, value in List do
				disconnectObservedCall(value)
			end
			table.clear(List)
			local v4 = v1 ~= nil
			v1 = nil
			Signal2({})
			Signal2_1(nil)
			
			if v4 then
				Signal2_2(true)
			end
		end
	}
end