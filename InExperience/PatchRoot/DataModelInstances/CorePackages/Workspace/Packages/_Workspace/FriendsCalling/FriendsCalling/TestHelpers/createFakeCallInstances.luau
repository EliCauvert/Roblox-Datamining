-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local function createFakeSignal()
	local Tbl = {}
	local Count = 0
	
	return {
		Connect = function(_, p1)
			-- upvalues: Count (ref), Tbl (copy)
			Count += 1
			local Count1: number = Count
			Tbl[Count1] = p1
			
			return {
				Disconnect = function()
					-- upvalues: Tbl (upval), Count1 (copy)
					Tbl[Count1] = nil
				end
			}
		end,
		fire = function(...)
			-- upvalues: Tbl (copy)
			for _, Value in table.clone(Tbl) do
				Value(...)
			end
		end
	}
end

local function createFakeInstance(ClassName, Tbl)
	-- upvalues: createFakeSignal (copy)
	local List = {}
	local FakeSignal = createFakeSignal()
	local FakeSignal1 = createFakeSignal()
	local FakeSignal2 = createFakeSignal()
	local Copy = table.clone(Tbl)
	Copy.ClassName = ClassName
	Copy.Changed = FakeSignal
	Copy.ChildAdded = FakeSignal1
	Copy.ChildRemoved = FakeSignal2
	
	function Copy:GetChildren()
		-- upvalues: List (copy)
		return table.clone(List)
	end
	
	function Copy.addChild(p1)
		-- upvalues: List (copy), FakeSignal1 (copy)
		table.insert(List, p1)
		FakeSignal1.fire(p1)
	end
	
	function Copy.removeChild(Value)
		-- upvalues: List (copy), FakeSignal2 (copy)
		local FoundIndex: number? = table.find(List, Value)
		
		if FoundIndex then
			table.remove(List, FoundIndex)
			FakeSignal2.fire(Value)
		end
	end
	
	function Copy.setProperty(Key, p1)
		-- upvalues: Copy (copy), FakeSignal (copy)
		Copy[Key] = p1
		FakeSignal.fire(Key)
	end
	
	return Copy
end

local FriendsCallingEndReason = Enum.FriendsCallingEndReason
local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local FriendsCallingPhase = Enum.FriendsCallingPhase

return {
	createFakeCall = function(List)
		-- upvalues: FriendsCallingPhase (copy), FriendsCallingEndReason (copy), createFakeInstance (copy)
		local Data = {
			CallId = "call-1",
			InitiatorUserId = 1,
			Volume = 1,
			IsDeafened = false,
			ConversationId = "",
			Phase = FriendsCallingPhase.Active,
			EndReason = FriendsCallingEndReason.None
		}
		
		if List then
			for i, Value in List do
				Data[i] = Value
			end
		end
		return (createFakeInstance("FriendsCallingInstance", Data))
	end,
	createFakeInstance = createFakeInstance,
	createFakeParticipant = function(UserId, List)
		-- upvalues: FriendsCallingParticipantStatus (copy), createFakeInstance (copy)
		local Data = {
			Volume = 1,
			IsLocalMuted = false,
			IsSpeaking = false,
			UserId = UserId,
			Status = FriendsCallingParticipantStatus.Joined,
			LeaveReason = { Name = "None" },
			Error = { Name = "None" }
		}
		
		if List then
			for i, Value in List do
				Data[i] = Value
			end
		end
		return (createFakeInstance("FriendsCallingParticipant", Data))
	end,
	enumItem = function(Name)
		return { Name = Name }
	end
}