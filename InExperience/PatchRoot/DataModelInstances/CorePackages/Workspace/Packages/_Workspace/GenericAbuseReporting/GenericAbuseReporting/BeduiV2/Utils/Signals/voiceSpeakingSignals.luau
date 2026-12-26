-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local Context = ReactModule.createContext(nil)

local function createVoiceSpeakingStore()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local T = {}
	local ClockTimes = {}
	
	local function pruneCache() --[[ Line: 22 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: ClockTimes (copy), T (copy)
		local ClockTime = os.clock()
		
		for i, ClockTime1 in ClockTimes do
			if ClockTime - ClockTime1 > 300 then
				T[i] = nil
				ClockTimes[i] = nil
			end
		end
	end
	
	return {
		getIsSpeaking = function(Key)
			-- upvalues: ClockTimes (copy), T (copy), SignalsModule (upval), Signal (copy)
			ClockTimes[Key] = os.clock()
			
			if not T[Key] then
				T[Key] = SignalsModule.createComputed(function(p1): boolean
					-- upvalues: Signal (upval), Key (copy)
					return Signal(p1)[Key] == true
				end)
			end
			return T[Key]
		end,
		setParticipants = function(p1)
			-- upvalues: ClockTimes (copy), T (copy), Signal2 (copy), pruneCache (copy)
			pruneCache()
			Signal2(p1)
		end
	}
end

local function buildParticipantsMap(Participants)
	local T = {}
	
	for i, Participant in pairs(Participants) do
		T[tostring(i)] = Participant.isSignalActive == true
	end
	return T
end

return {
	useVoiceSpeakingStore = function()
		-- upvalues: ReactModule (copy), Context (copy), createVoiceSpeakingStore (copy), buildParticipantsMap (copy)
		local UseContextResult = ReactModule.useContext(Context)
		local UseRefResult = ReactModule.useRef(nil)
		
		if not UseRefResult.current then
			UseRefResult.current = createVoiceSpeakingStore()
		end
		local Current = UseRefResult.current
		ReactModule.useEffect(function()
			-- upvalues: UseContextResult (copy), Current (copy), buildParticipantsMap (upval)
			if not UseContextResult then return end
			if UseContextResult.participants then
				Current.setParticipants((buildParticipantsMap(UseContextResult.participants)))
			end
			local EventConnection = UseContextResult.participantsUpdate.Event:Connect(function(p1)
				-- upvalues: Current (upval), buildParticipantsMap (upval)
				Current.setParticipants((buildParticipantsMap(p1)))
			end)
			
			return function()
				-- upvalues: EventConnection (copy)
				EventConnection:Disconnect()
			end
		end, { UseContextResult, Current.setParticipants })
		
		return Current
	end,
	createVoiceSpeakingStore = createVoiceSpeakingStore,
	VoiceChatServiceManagerContext = Context
}