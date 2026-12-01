local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local SignalsModule = require(FriendsCalling.Parent.Signals)
local _ = require(FriendsCalling.Stores.GetFriendsCallingStore.createFriendsCallingStore)

local function getCallSignature(Call): string
	local List = {
		Call.phase.Name,
		Call.endReason.Name,
		(tostring(Call.initiatorUserId))
	}
	
	for _, participant in Call.participants do
		table.insert(List, `{participant.userId}:{participant.status.Name}:{participant.leaveReason}:{participant.error}`)
	end
	return table.concat(List, "|")
end

local function mergeParticipants(Call, Tbl)
	if Call == nil then
		return Tbl
	end
	local Copy = table.clone(Tbl.participants)
	local Flag = nil
	
	for _, participant in Call.participants do
		Flag = false
		
		for _, participant1 in Tbl.participants do
			if participant1.userId == participant.userId then
				Flag = true
				break
			end
		end
		if not Flag then
			local Copy1 = table.clone(participant)
			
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
		for i, participant in Tbl.participants do
			Copy[i] = participant
		end
	end
	local Copy1 = table.clone(Tbl)
	Copy1.participants = Copy
	
	return Copy1
end

return function(Callback, CallingService, Callback1)
	-- upvalues: SignalsModule (copy), mergeParticipants (copy), getCallSignature (copy), mergeCallingState (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local t = {}
	local t1 = {}
	
	local function _(CallId): boolean
		-- upvalues: Callback (copy)
		for _, value in Callback(false) do
			if value.callId == CallId then
				return true
			end
		end
		return false
	end
	
	local function record(CallId, Callback2)
		-- upvalues: Callback1 (copy), t (copy), Signal (copy), Signal2 (copy), Callback (copy)
		if CallId == "" then return end
		local CallbackResult = Callback1()
		local Entry = t[CallId]
		
		if Entry == nil then
			t[CallId] = { localUserId = CallbackResult }
		elseif Entry.localUserId ~= CallbackResult then return end
		local config = {
			updatedAt = "",
			callId = CallId,
			localUserId = CallbackResult
		}
		local v1 = nil
		local List = {}
		
		for i, value in Signal(false) do
			if value.localUserId == CallbackResult then
				if value.callId == CallId then
					config = table.clone(value)
					v1 = i
				else
					table.insert(List, value)
				end
			end
		end
		if not Callback2(config) and v1 ~= nil then
			local Copy = table.clone(Signal(false))
			Copy[v1] = config
			Signal2(Copy)
			
			return
		end
		config.updatedAt = DateTime.now():ToIsoDate()
		local List1 = { config }
		
		for _, value1 in List do
			table.insert(List1, value1)
		end
		local CountList1 = #List1
		local Flag = nil
		while #List1 > 3 and CountList1 > 1 do
			local CallId1 = List1[CountList1].callId
			Flag = false
			
			for _, value2 in Callback(false) do
				if value2.callId == CallId1 then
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
		-- upvalues: Callback (copy), record (copy), mergeParticipants (upval), t1 (copy), CallingService (copy), getCallSignature (upval)
		for _, value in Callback(p1) do
			record(value.callId, function(p2): boolean
				-- upvalues: mergeParticipants (upval), value (copy), t1 (upval), CallingService (upval), getCallSignature (upval)
				local Call = p2.call
				local MergeParticipantsResult = mergeParticipants(Call, value)
				p2.call = MergeParticipantsResult
				
				if p2.callingState == nil and not t1[value.callId] then
					t1[value.callId] = true
					local Success, Result = pcall(function()
						-- upvalues: CallingService (upval), value (upval)
						return CallingService:GetCallingState(value.callId)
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
			
			return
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