local _ = require(script:FindFirstAncestor("FriendsCalling").Stores.GetRecentCallsStore.createRecentCallsStore)

local function _(p1, p2)
	if p1 == nil or type(p1.participants) ~= "table" then
		return nil
	else
		local Participant = p1.participants[tostring(p2)]
		
		return if type(Participant) == "table" then Participant else nil
	end
end

local function getName(p1, UserId)
	if p1 then
		local v1 = nil
		for _, value in { "combinedName", "displayName" } do
			v1 = p1[value]
			
			if type(v1) == "string" and v1 ~= "" then
				return v1
			end
		end
	end
	return `User {UserId}`
end

local function getUserIds(p2)
	local List = {}
	
	local function _(Value)
		-- upvalues: List (copy)
		if Value ~= nil and Value ~= 0 and not table.find(List, Value) then
			table.insert(List, Value)
		end
	end
	
	if p2.call then
		local InitiatorUserId = p2.call.initiatorUserId
		
		if InitiatorUserId ~= nil and InitiatorUserId ~= 0 and not table.find(List, InitiatorUserId) then
			table.insert(List, InitiatorUserId)
		end
		for _, participant in p2.call.participants do
			local UserId = participant.userId
			
			if UserId ~= nil and UserId ~= 0 and not table.find(List, UserId) then
				table.insert(List, UserId)
			end
		end
	end
	local CallingState = p2.callingState
	
	if CallingState and type(CallingState.participants) == "table" then
		for participant1 in CallingState.participants do
			local Number: number? = tonumber(participant1)
			
			if Number ~= nil and Number ~= 0 and not table.find(List, Number) then
				table.insert(List, Number)
			end
		end
	end
	return List
end

return function(List, UserId)
	-- upvalues: getUserIds (copy), getName (copy)
	local List1 = {}
	local t = {}
	local Status = nil
	
	for _, value in List do
		local Call = value.call
		local CallingState = value.callingState
		
		for _, UserId1 in getUserIds(value) do
			if UserId1 ~= UserId and not t[UserId1] then
				t[UserId1] = true
				local v2 = nil
				
				if CallingState == nil or type(CallingState.participants) ~= "table" then
					v2 = nil
				else
					local Participant = CallingState.participants[tostring(UserId1)]
					v2 = if type(Participant) == "table" then Participant else nil
				end
				local Caller: string = if Call and Call.initiatorUserId ~= 0 then if Call.initiatorUserId == UserId1 then "caller" else "callee" elseif CallingState and CallingState.direction == "INCOMING" then "caller" else "callee"
				Status = ""
				
				if Call then
					for _, participant in Call.participants do
						if participant.userId == UserId1 then
							Status = participant.status.Name
							break
						end
					end
				end
				if Status == "" and v2 and type(v2.status) == "string" then
					Status = v2.status
				end
				table.insert(List1, {
					userId = UserId1,
					name = getName(v2, UserId1),
					role = Caller,
					status = Status,
					callId = value.callId
				})
			end
		end
	end
	return List1
end