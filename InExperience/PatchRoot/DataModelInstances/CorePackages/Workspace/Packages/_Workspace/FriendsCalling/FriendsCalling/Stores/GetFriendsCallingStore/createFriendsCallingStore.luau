-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.9ms ]]

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local SignalsModule = require(FriendsCalling.Parent.Signals)
local FFlagFriendsCallingCallEndedSnackbarModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallEndedSnackbar)
local FFlagFriendsCallingDebugTraceLuaModule = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local LogFriendsCallingTelemetryModule = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurfaceModule = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local LoggerModule = require(FriendsCalling.Logger)
local IsRingingForSomeoneElseModule = require(FriendsCalling.Utils.isRingingForSomeoneElse)
local FriendsCallingEndReason = Enum.FriendsCallingEndReason
local _ = Enum.FriendsCallingParticipantStatus
local FriendsCallingPhase = Enum.FriendsCallingPhase
local Set = {
	[FriendsCallingEndReason.Failed] = true,
	[FriendsCallingEndReason.RemoteHangup] = true
}
local Set1 = {
	Phase = true,
	EndReason = true,
	IsDeafened = true,
	ConversationId = true
}

local function traceValue(p1)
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

local function callIdOf(FriendsCallingInstance) --[[ Line: 56 | Recovered 6 calls inlined by the compiler ]]
	local CallId = FriendsCallingInstance.CallId
	
	return if typeof(CallId) == "string" then CallId else ""
end

local function participantCount(Object): number --[[ Line: 61 | Recovered 2 calls inlined by the compiler ]]
	local Count = 0
	
	for _, FriendsCallingParticipant in Object:GetChildren() do
		if FriendsCallingParticipant.ClassName == "FriendsCallingParticipant" then
			Count += 1
		end
	end
	return Count
end

local function readParticipant(Player)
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

local function isCurrentCandidate(p1): boolean --[[ Line: 151 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FriendsCallingPhase (copy), IsRingingForSomeoneElseModule (copy)
	return p1.phase ~= FriendsCallingPhase.Ended and not IsRingingForSomeoneElseModule(p1)
end

local function disconnectObservedCall(p1)
	for _, Connection in p1.connections do
		Connection:Disconnect()
	end
	for _, ParticipantConnection in p1.participantConnections do
		ParticipantConnection:Disconnect()
	end
end

return function(Object)
	-- upvalues: SignalsModule (copy), FFlagFriendsCallingCallEndedSnackbarModule (copy), readCall (copy), FriendsCallingPhase (copy), IsRingingForSomeoneElseModule (copy), LoggerModule (copy), Set (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy), disconnectObservedCall (copy), Set1 (copy), isCurrentCandidate (copy), callIdOf (copy), participantCount (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(true)
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: Signal1 (copy)
		local SignalResult = Signal1(p2)
		
		return if SignalResult then SignalResult.callId else nil
	end)
	local Computed1 = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Signal1 (copy)
		return Signal1(p2) ~= nil
	end)
	local List = {}
	local ArrivalOrder = 0
	local v1 = nil
	local Signal2_3 = nil
	local Signal4 = nil
	
	if FFlagFriendsCallingCallEndedSnackbarModule then
		Signal4, Signal2_3 = SignalsModule.createSignal(nil)
	else
		Signal4 = function(_)
			return nil
		end
		
		Signal2_3 = function(_) end
	end
	local function clearCallEndedReason() --[[ Line: 191 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Signal2_3 (ref)
		Signal2_3(nil)
	end
	
	local function publish()
		-- upvalues: List (copy), readCall (upval), FriendsCallingPhase (upval), IsRingingForSomeoneElseModule (upval), v1 (ref), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy), LoggerModule (upval), isCurrentCandidate (upval)
		local Copy = table.clone(List)
		table.sort(Copy, function(A, B): boolean
			return A.arrivalOrder < B.arrivalOrder
		end)
		local List1 = {}
		local Call = nil
		local v2 = nil
		
		for _, Value in Copy do
			local Call1 = readCall(Value.instance)
			table.insert(List1, Call1)
			
			if Call == nil and isCurrentCandidate(Call1) then
				Call = Call1
				v2 = Value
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
		-- upvalues: List (copy), FFlagFriendsCallingCallEndedSnackbarModule (upval), FriendsCallingPhase (upval), Set (upval), LoggerModule (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), disconnectObservedCall (upval), Signal2_3 (ref), publish (copy), callIdOf (upval)
		for i, Value in List do
			if Value.instance == FriendsCallingInstance then
				local EndReason = if FFlagFriendsCallingCallEndedSnackbarModule and FriendsCallingInstance.Phase == FriendsCallingPhase.Ended and Set[FriendsCallingInstance.EndReason] then FriendsCallingInstance.EndReason else nil
				LoggerModule:debug("{} - unobserveCall: callId={}, phase={}", script.Name, FriendsCallingInstance.CallId or "", FriendsCallingInstance.Phase.Name)
				
				if FFlagFriendsCallingDebugTraceLuaModule then
					local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
					local CallUnobserved = FriendsCallingTelemetryEventModule.CallUnobserved
					local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
					local CallIdOfResult = callIdOf(FriendsCallingInstance)
					local T = {}
					local Phase = FriendsCallingInstance.Phase
					local Name = nil
					
					if typeof(Phase) == "EnumItem" then
						Name = Phase.Name
					else
						local Flag = false
						
						if typeof(Phase) == "table" then
							local Name1 = Phase.Name
							
							if typeof(Name1) == "string" then
								Name = Name1
							else
								Flag = true
							end
						else
							Flag = true
						end
						if Flag then
							Name = tostring(Phase)
						end
					end
					T.phase = Name
					local EndReason1 = FriendsCallingInstance.EndReason
					local Name2 = nil
					
					if typeof(EndReason1) == "EnumItem" then
						Name2 = EndReason1.Name
					else
						local Flag1 = false
						
						if typeof(EndReason1) == "table" then
							local Name3 = EndReason1.Name
							
							if typeof(Name3) == "string" then
								Name2 = Name3
							else
								Flag1 = true
							end
						else
							Flag1 = true
						end
						if Flag1 then
							Name2 = tostring(EndReason1)
						end
					end
					T.endReason = Name2
					LogFriendsCallingTelemetryModule(FriendsCallingStore, CallUnobserved, CheckPoint, CallIdOfResult, T)
				end
				disconnectObservedCall(Value)
				table.remove(List, i)
				
				if EndReason ~= nil then
					Signal2_3(EndReason)
				end
				publish()
				break
			end
		end
	end
	
	local function observeCall(FriendsCallingInstance)
		-- upvalues: List (copy), LoggerModule (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), ArrivalOrder (ref), publish (copy), Set1 (upval), callIdOf (upval), participantCount (upval)
		for _, Value in List do
			if Value.instance == FriendsCallingInstance then return end
		end
		LoggerModule:debug("{} - observeCall: callId={}, phase={}", script.Name, FriendsCallingInstance.CallId or "", FriendsCallingInstance.Phase.Name)
		
		if FFlagFriendsCallingDebugTraceLuaModule then
			local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
			local CallObserved = FriendsCallingTelemetryEventModule.CallObserved
			local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
			local CallIdOfResult = callIdOf(FriendsCallingInstance)
			local T = {}
			local Phase = FriendsCallingInstance.Phase
			local Name = nil
			
			if typeof(Phase) == "EnumItem" then
				Name = Phase.Name
			else
				local Flag = false
				
				if typeof(Phase) == "table" then
					local Name1 = Phase.Name
					
					if typeof(Name1) == "string" then
						Name = Name1
					else
						Flag = true
					end
				else
					Flag = true
				end
				if Flag then
					Name = tostring(Phase)
				end
			end
			T.phase = Name
			local EndReason = FriendsCallingInstance.EndReason
			local Name2 = nil
			
			if typeof(EndReason) == "EnumItem" then
				Name2 = EndReason.Name
			else
				local Flag1 = false
				
				if typeof(EndReason) == "table" then
					local Name3 = EndReason.Name
					
					if typeof(Name3) == "string" then
						Name2 = Name3
					else
						Flag1 = true
					end
				else
					Flag1 = true
				end
				if Flag1 then
					Name2 = tostring(EndReason)
				end
			end
			T.endReason = Name2
			LogFriendsCallingTelemetryModule(FriendsCallingStore, CallObserved, CheckPoint, CallIdOfResult, T)
		end
		ArrivalOrder += 1
		local Data = {
			instance = FriendsCallingInstance,
			arrivalOrder = ArrivalOrder,
			connections = {},
			participantConnections = {}
		}
		table.insert(List, Data)
		
		local function observeParticipant(FriendsCallingParticipant) --[[ Line: 299 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Data (copy), LoggerModule (upval), FriendsCallingInstance (copy), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), publish (upval), callIdOf (upval)
			if FriendsCallingParticipant.ClassName == "FriendsCallingParticipant" and not Data.participantConnections[FriendsCallingParticipant] then
				Data.participantConnections[FriendsCallingParticipant] = FriendsCallingParticipant.Changed:Connect(function(Property)
					-- upvalues: LoggerModule (upval), FriendsCallingParticipant (copy), FriendsCallingInstance (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), publish (upval), callIdOf (upval)
					LoggerModule:debug("{} - child.Changed: property {}, userId={}, callId={}", script.Name, Property, FriendsCallingParticipant.UserId, FriendsCallingInstance.CallId or "")
					
					if FFlagFriendsCallingDebugTraceLuaModule and (Property == "Status" or Property == "IsLocalMuted" or Property == "LeaveReason" or Property == "Error") then
						local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
						local ParticipantPropertyChanged = FriendsCallingTelemetryEventModule.ParticipantPropertyChanged
						local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
						local CallIdOfResult = callIdOf(FriendsCallingInstance)
						local Data = { property = Property }
						local FriendsCallingParticipantEntry = FriendsCallingParticipant[Property]
						local Name = nil
						
						if typeof(FriendsCallingParticipantEntry) == "EnumItem" then
							Name = FriendsCallingParticipantEntry.Name
						else
							local Flag = false
							
							if typeof(FriendsCallingParticipantEntry) == "table" then
								local Name1 = FriendsCallingParticipantEntry.Name
								
								if typeof(Name1) == "string" then
									Name = Name1
								else
									Flag = true
								end
							else
								Flag = true
							end
							if Flag then
								Name = tostring(FriendsCallingParticipantEntry)
							end
						end
						Data.value = Name
						LogFriendsCallingTelemetryModule(FriendsCallingStore, ParticipantPropertyChanged, CheckPoint, CallIdOfResult, Data)
					end
					publish()
				end)
			end
		end
		
		local function unobserveParticipant(FriendsCallingParticipant) --[[ Line: 334 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Data (copy)
			local ParticipantConnection = Data.participantConnections[FriendsCallingParticipant]
			
			if ParticipantConnection then
				ParticipantConnection:Disconnect()
				Data.participantConnections[FriendsCallingParticipant] = nil
			end
		end
		
		table.insert(Data.connections, FriendsCallingInstance.Changed:Connect(function(Property)
			-- upvalues: LoggerModule (upval), FriendsCallingInstance (copy), FFlagFriendsCallingDebugTraceLuaModule (upval), Set1 (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), publish (upval), callIdOf (upval)
			LoggerModule:debug("{} - call.Changed: property {}, callId={}, phase={}", script.Name, Property, FriendsCallingInstance.CallId or "", FriendsCallingInstance.Phase.Name)
			
			if FFlagFriendsCallingDebugTraceLuaModule and Set1[Property] then
				local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
				local CallPropertyChanged = FriendsCallingTelemetryEventModule.CallPropertyChanged
				local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
				local CallIdOfResult = callIdOf(FriendsCallingInstance)
				local Data = { property = Property }
				local FriendsCallingInstanceEntry = FriendsCallingInstance[Property]
				local Name = nil
				
				if typeof(FriendsCallingInstanceEntry) == "EnumItem" then
					Name = FriendsCallingInstanceEntry.Name
				else
					local Flag = false
					
					if typeof(FriendsCallingInstanceEntry) == "table" then
						local Name1 = FriendsCallingInstanceEntry.Name
						
						if typeof(Name1) == "string" then
							Name = Name1
						else
							Flag = true
						end
					else
						Flag = true
					end
					if Flag then
						Name = tostring(FriendsCallingInstanceEntry)
					end
				end
				Data.value = Name
				LogFriendsCallingTelemetryModule(FriendsCallingStore, CallPropertyChanged, CheckPoint, CallIdOfResult, Data)
			end
			publish()
		end))
		table.insert(Data.connections, FriendsCallingInstance.ChildAdded:Connect(function(Child)
			-- upvalues: LoggerModule (upval), FriendsCallingInstance (copy), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), Data (copy), publish (upval), observeParticipant (copy), participantCount (upval), callIdOf (upval)
			if Child.ClassName == "FriendsCallingParticipant" then
				LoggerModule:debug("{} - call.ChildAdded: userId={}, callId={}", script.Name, Child.UserId, FriendsCallingInstance.CallId or "")
				
				if FFlagFriendsCallingDebugTraceLuaModule then
					local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
					local ParticipantAdded = FriendsCallingTelemetryEventModule.ParticipantAdded
					local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
					local CallIdOfResult = callIdOf(FriendsCallingInstance)
					local T = {}
					T.participantCount = participantCount(FriendsCallingInstance)
					local Status = Child.Status
					local Name = nil
					
					if typeof(Status) == "EnumItem" then
						Name = Status.Name
					else
						local Flag = false
						
						if typeof(Status) == "table" then
							local Name1 = Status.Name
							
							if typeof(Name1) == "string" then
								Name = Name1
							else
								Flag = true
							end
						else
							Flag = true
						end
						if Flag then
							Name = tostring(Status)
						end
					end
					T.status = Name
					LogFriendsCallingTelemetryModule(FriendsCallingStore, ParticipantAdded, CheckPoint, CallIdOfResult, T)
				end
			end
			observeParticipant(Child)
			publish()
		end))
		table.insert(Data.connections, FriendsCallingInstance.ChildRemoved:Connect(function(Child)
			-- upvalues: LoggerModule (upval), FriendsCallingInstance (copy), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), Data (copy), publish (upval), unobserveParticipant (copy), participantCount (upval), callIdOf (upval)
			if Child.ClassName == "FriendsCallingParticipant" then
				LoggerModule:debug("{} - call.ChildRemoved: userId={}, callId={}", script.Name, Child.UserId, FriendsCallingInstance.CallId or "")
				
				if FFlagFriendsCallingDebugTraceLuaModule then
					local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
					local ParticipantRemoved = FriendsCallingTelemetryEventModule.ParticipantRemoved
					local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
					local CallIdOfResult = callIdOf(FriendsCallingInstance)
					local T = {}
					T.participantCount = participantCount(FriendsCallingInstance)
					local Status = Child.Status
					local Name = nil
					
					if typeof(Status) == "EnumItem" then
						Name = Status.Name
					else
						local Flag = false
						
						if typeof(Status) == "table" then
							local Name1 = Status.Name
							
							if typeof(Name1) == "string" then
								Name = Name1
							else
								Flag = true
							end
						else
							Flag = true
						end
						if Flag then
							Name = tostring(Status)
						end
					end
					T.status = Name
					LogFriendsCallingTelemetryModule(FriendsCallingStore, ParticipantRemoved, CheckPoint, CallIdOfResult, T)
				end
			end
			unobserveParticipant(Child)
			publish()
		end))
		
		for _, FriendsCallingParticipant in FriendsCallingInstance:GetChildren() do
			if FriendsCallingParticipant.ClassName == "FriendsCallingParticipant" and not Data.participantConnections[FriendsCallingParticipant] then
				Data.participantConnections[FriendsCallingParticipant] = FriendsCallingParticipant.Changed:Connect(function(Property)
					-- upvalues: LoggerModule (upval), FriendsCallingParticipant (copy), FriendsCallingInstance (copy), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), publish (upval)
					LoggerModule:debug("{} - child.Changed: property {}, userId={}, callId={}", script.Name, Property, FriendsCallingParticipant.UserId, FriendsCallingInstance.CallId or "")
					
					if FFlagFriendsCallingDebugTraceLuaModule and (Property == "Status" or Property == "IsLocalMuted" or Property == "LeaveReason" or Property == "Error") then
						local FriendsCallingStore = FriendsCallingTelemetrySurfaceModule.FriendsCallingStore
						local ParticipantPropertyChanged = FriendsCallingTelemetryEventModule.ParticipantPropertyChanged
						local CheckPoint = FriendsCallingTelemetryEventTypeModule.CheckPoint
						local CallIdOfResult = callIdOf(FriendsCallingInstance)
						local Data = { property = Property }
						local FriendsCallingParticipantEntry = FriendsCallingParticipant[Property]
						local Name = nil
						
						if typeof(FriendsCallingParticipantEntry) == "EnumItem" then
							Name = FriendsCallingParticipantEntry.Name
						else
							local Flag = false
							
							if typeof(FriendsCallingParticipantEntry) == "table" then
								local Name1 = FriendsCallingParticipantEntry.Name
								
								if typeof(Name1) == "string" then
									Name = Name1
								else
									Flag = true
								end
							else
								Flag = true
							end
							if Flag then
								Name = tostring(FriendsCallingParticipantEntry)
							end
						end
						Data.value = Name
						LogFriendsCallingTelemetryModule(FriendsCallingStore, ParticipantPropertyChanged, CheckPoint, CallIdOfResult, Data)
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
		getCallEndedReason = Signal4,
		getIsExpanded = Signal3,
		expand = function()
			-- upvalues: Signal2_2 (copy)
			Signal2_2(true)
		end,
		collapse = function()
			-- upvalues: Signal2_2 (copy)
			Signal2_2(false)
		end,
		clearCallEndedReason = clearCallEndedReason,
		cleanup = function()
			-- upvalues: LoggerModule (upval), ChildAddedConnection (copy), ChildRemovedConnection (copy), List (copy), disconnectObservedCall (upval), v1 (ref), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy), FFlagFriendsCallingCallEndedSnackbarModule (upval), Signal2_3 (ref), clearCallEndedReason (copy)
			LoggerModule:debug("{} - store cleanup", script.Name)
			ChildAddedConnection:Disconnect()
			ChildRemovedConnection:Disconnect()
			
			for _, Value in List do
				disconnectObservedCall(Value)
			end
			table.clear(List)
			local Enabled = v1 ~= nil
			v1 = nil
			Signal2({})
			Signal2_1(nil)
			
			if Enabled then
				Signal2_2(true)
			end
			if FFlagFriendsCallingCallEndedSnackbarModule then
				clearCallEndedReason()
			end
		end
	}
end