-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local _ = require(script:FindFirstAncestor("FriendsCalling").Stores.GetRecentCallsStore.createRecentCallsStore)

local function getCallingParticipant(CallingState, UserId) --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
	if CallingState == nil or type(CallingState.participants) ~= "table" then
		return nil
	else
		local Participant = CallingState.participants[tostring(UserId)]
		
		return if type(Participant) == "table" then Participant else nil
	end
end

local function getName(p1, UserId)
	if p1 then
		local v1 = nil
		for _, Value in { "combinedName", "displayName" } do
			v1 = p1[Value]
			
			if type(v1) == "string" and v1 ~= "" then
				return v1
			end
		end
	end
	return `User {UserId}`
end

local function getUserIds(p2)
	local List = {}
	
	local function add(Value) --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: List (copy)
		if Value ~= nil and Value ~= 0 and not table.find(List, Value) then
			table.insert(List, Value)
		end
	end
	
	if p2.call then
		local InitiatorUserId = p2.call.initiatorUserId
		add(InitiatorUserId)
		for _, Participant in p2.call.participants do
			local UserId = Participant.userId
			
			if UserId ~= nil and UserId ~= 0 and not table.find(List, UserId) then
				table.insert(List, UserId)
			end
		end
	end
	local CallingState = p2.callingState
	
	if CallingState and type(CallingState.participants) == "table" then
		for Participant1 in CallingState.participants do
			local Number: number? = tonumber(Participant1)
			
			if Number ~= nil and Number ~= 0 and not table.find(List, Number) then
				table.insert(List, Number)
			end
		end
	end
	return List
end

return function(List, UserId)
	-- upvalues: getUserIds (copy), getName (copy), getCallingParticipant (copy)
	local List1 = {}
	local T = {}
	local Status = nil
	
	for _, Value in List do
		local Call = Value.call
		local CallingState = Value.callingState
		
		for _, UserId1 in getUserIds(Value) do
			if UserId1 ~= UserId and not T[UserId1] then
				T[UserId1] = true
				local CallingParticipant = getCallingParticipant(CallingState, UserId1)
				local Caller: string = if Call and Call.initiatorUserId ~= 0 then if Call.initiatorUserId == UserId1 then "caller" else "callee" elseif CallingState and CallingState.direction == "INCOMING" then "caller" else "callee"
				Status = ""
				
				if Call then
					for _, Participant in Call.participants do
						if Participant.userId == UserId1 then
							Status = Participant.status.Name
							break
						end
					end
				end
				if Status == "" and CallingParticipant and type(CallingParticipant.status) == "string" then
					Status = CallingParticipant.status
				end
				table.insert(List1, {
					userId = UserId1,
					name = getName(CallingParticipant, UserId1),
					role = Caller,
					status = Status,
					callId = Value.callId
				})
			end
		end
	end
	return List1
end