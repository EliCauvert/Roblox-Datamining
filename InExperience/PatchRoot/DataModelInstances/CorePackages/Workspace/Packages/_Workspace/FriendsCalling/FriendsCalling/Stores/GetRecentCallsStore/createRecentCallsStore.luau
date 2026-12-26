-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local SignalsModule = require(FriendsCalling.Parent.Signals)
local _ = require(FriendsCalling.Stores.GetFriendsCallingStore.createFriendsCallingStore)

local function getCallSignature(Call): string
	local List = {
		Call.phase.Name,
		Call.endReason.Name,
		(tostring(Call.initiatorUserId))
	}
	
	for _, Participant in Call.participants do
		table.insert(List, `{Participant.userId}:{Participant.status.Name}:{Participant.leaveReason}:{Participant.error}`)
	end
	return table.concat(List, "|")
end

local function mergeParticipants(Call, Tbl)
	if Call == nil then
		return Tbl
	end
	local Copy = table.clone(Tbl.participants)
	local Flag = nil
	
	for _, Participant in Call.participants do
		Flag = false
		
		for _, Participant1 in Tbl.participants do
			if Participant1.userId == Participant.userId then
				Flag = true
				break
			end
		end
		if not Flag then
			local Copy1 = table.clone(Participant)
			
			if Copy1.leaveReason == "None" then
				Copy1.leaveReason = "RemovedFromInstance"
			end
			table.insert(Copy, Copy1)
		end
	end
	local Copy2 = table.clone(Tbl)
	Copy2.participants = Copy
	
	return Copy2
end

local function mergeCallingState(CallingState, Tbl)
	if CallingState == nil or type(CallingState.participants) ~= "table" then
		return Tbl
	end
	local Copy = table.clone(CallingState.participants)
	
	if type(Tbl.participants) == "table" then
		for i, Participant in Tbl.participants do
			Copy[i] = Participant
		end
	end
	local Copy1 = table.clone(Tbl)
	Copy1.participants = Copy
	
	return Copy1
end

return function(Callback, CallingService, Callback1)
	-- upvalues: SignalsModule (copy), mergeParticipants (copy), getCallSignature (copy), mergeCallingState (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local T = {}
	local T1 = {}
	
	local function isLive(CallId): boolean
		-- upvalues: Callback (copy)
		for _, Value in Callback(false) do
			if Value.callId == CallId then
				return true
			end
		end
		return false
	end
	
	local function record(CallId, Callback2)
		-- upvalues: Callback1 (copy), T (copy), Signal (copy), Signal2 (copy), Callback (copy)
		if CallId == "" then return end
		local CallbackResult = Callback1()
		local Entry = T[CallId]
		
		if Entry == nil then
			T[CallId] = { localUserId = CallbackResult }
		elseif Entry.localUserId ~= CallbackResult then
			return
		end
		local Data = {
			updatedAt = "",
			callId = CallId,
			localUserId = CallbackResult
		}
		local v1 = nil
		local List = {}
		
		for i, Value in Signal(false) do
			if Value.localUserId == CallbackResult then
				if Value.callId == CallId then
					Data = table.clone(Value)
					v1 = i
				else
					table.insert(List, Value)
				end
			end
		end
		if not Callback2(Data) and v1 ~= nil then
			local Copy = table.clone(Signal(false))
			Copy[v1] = Data
			Signal2(Copy)
			
			return
		end
		Data.updatedAt = DateTime.now():ToIsoDate()
		local List1 = { Data }
		
		for _, Value in List do
			table.insert(List1, Value)
		end
		local CountList1 = #List1
		local Flag = nil
		while #List1 > 3 and CountList1 > 1 do
			local CallId1 = List1[CountList1].callId
			Flag = false
			
			for _, Value1 in Callback(false) do
				if Value1.callId == CallId1 then
					Flag = true
					break
				end
			end
			if not Flag then
				table.remove(List1, CountList1)
			end
			CountList1 -= 1
		end
		Signal2(List1)
	end
	
	local Effect = SignalsModule.createEffect(function(p1)
		-- upvalues: Callback (copy), record (copy), mergeParticipants (upval), T1 (copy), CallingService (copy), getCallSignature (upval)
		for _, Value in Callback(p1) do
			record(Value.callId, function(p2): boolean
				-- upvalues: mergeParticipants (upval), Value (copy), T1 (upval), CallingService (upval), getCallSignature (upval)
				local Call = p2.call
				local MergeParticipantsResult = mergeParticipants(Call, Value)
				p2.call = MergeParticipantsResult
				
				if p2.callingState == nil and not T1[Value.callId] then
					T1[Value.callId] = true
					local Success, Result = pcall(function()
						-- upvalues: CallingService (upval), Value (upval)
						return CallingService:GetCallingState(Value.callId)
					end)
					
					if Success and type(Result) == "table" and Result.status ~= nil then
						p2.callingState = Result
					end
				end
				return Call == nil or getCallSignature(Call) ~= getCallSignature(MergeParticipantsResult)
			end)
		end
	end)
	local OnCallingStateChangeConnection = CallingService.OnCallingStateChange:Connect(function(CallingState)
		-- upvalues: record (copy), mergeCallingState (upval)
		local CallId = CallingState.callId
		
		if type(CallId) == "string" then
			record(CallId, function(p2): boolean
				-- upvalues: mergeCallingState (upval), CallingState (copy)
				p2.callingState = mergeCallingState(p2.callingState, CallingState)
				
				return true
			end)
		end
	end)
	
	return {
		getRecentCalls = Signal,
		cleanup = function()
			-- upvalues: Effect (copy), OnCallingStateChangeConnection (copy)
			Effect()
			OnCallingStateChangeConnection:Disconnect()
		end
	}
end