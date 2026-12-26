-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script:FindFirstAncestor("ExpChat").Parent
local SignalsModule = require(Parent.Signals)
local CreateSignalFunction = SignalsModule.createSignal
local CreateComputedFunction = SignalsModule.createComputed
local VoiceState = require(Parent.VoiceChat).Constants.VOICE_STATE

return function()
	-- upvalues: CreateSignalFunction (copy), CreateComputedFunction (copy), VoiceState (copy)
	local Signal, Signal2 = CreateSignalFunction({})
	local T = {}
	
	local function getKey(p1): string --[[ Line: 32 | Recovered 5 calls inlined by the compiler ]]
		return (tostring(p1))
	end
	
	return {
		getOrCreateVoiceState = function(p1)
			-- upvalues: T (copy), CreateComputedFunction (upval), Signal (copy), getKey (copy)
			local Key: string = getKey(p1)
			
			if not T[Key] then
				T[Key] = CreateComputedFunction(function(p2)
					-- upvalues: Signal (upval), Key (copy)
					return Signal(p2)[Key]
				end)
			end
			return T[Key]
		end,
		getVoiceParticipants = Signal,
		handleVoiceParticipantAdded = function(p1)
			-- upvalues: Signal2 (copy), VoiceState (upval), getKey (copy)
			local Key: string = getKey(p1)
			Signal2(function(Tbl)
				-- upvalues: Key (copy), VoiceState (upval)
				local Copy = table.clone(Tbl)
				Copy[Key] = Copy[Key] or VoiceState.HIDDEN
				
				return Copy
			end)
		end,
		handleVoiceParticipantRemoved = function(p1)
			-- upvalues: Signal2 (copy), T (copy), getKey (copy)
			local Key: string = getKey(p1)
			Signal2(function(Tbl)
				-- upvalues: T (upval), Key (copy)
				if T[Key] then
					T[Key] = nil
				end
				local Copy = table.clone(Tbl)
				Copy[Key] = nil
				
				return Copy
			end)
		end,
		handleVoiceParticipantsChanged = function(p1)
			-- upvalues: Signal2 (copy), VoiceState (upval), getKey (copy)
			Signal2(function(Tbl)
				-- upvalues: p1 (copy), VoiceState (upval), getKey (upval)
				local Copy = table.clone(Tbl)
				
				for i, Value in p1 do
					Copy[getKey(i)] = if Value.subscriptionCompleted then if Value.isMutedLocally then VoiceState.LOCAL_MUTED elseif Value.isMuted then VoiceState.MUTED elseif Value.isSignalActive then VoiceState.TALKING else VoiceState.INACTIVE else VoiceState.CONNECTING
				end
				return Copy
			end)
		end,
		handleVoiceStateChanged = function(p2, p3)
			-- upvalues: Signal2 (copy), getKey (copy)
			local Key: string = getKey(p2)
			Signal2(function(Tbl)
				-- upvalues: Key (copy), p3 (copy)
				if Tbl[Key] then
					local Copy = table.clone(Tbl)
					Copy[Key] = p3
					
					return Copy
				else
					return Tbl
				end
			end)
		end
	}
end