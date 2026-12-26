-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Dictionary = require(Parent.llama).Dictionary
local None = require(Parent.llama).None
local RoduxModule = require(Parent.Rodux)
local VoiceState = require(Parent.VoiceChat).Constants.VOICE_STATE
local Actions = ExpChat.Actions

return RoduxModule.createReducer({}, {
	[require(Actions.VoiceParticipantAdded).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		local UserId = p2.userId
		
		return Dictionary.join(p1, { [UserId] = p1[UserId] or "Hidden" })
	end,
	[require(Actions.VoiceParticipantRemoved).name] = function(p1, p2)
		-- upvalues: Dictionary (copy), None (copy)
		return Dictionary.join(p1, { [p2.userId] = None })
	end,
	[require(Actions.VoiceParticipantsChanged).name] = function(Tbl, p1)
		-- upvalues: VoiceState (copy)
		local NewParticipants = p1.newParticipants
		local Copy = table.clone(Tbl)
		
		for i, NewParticipant in NewParticipants do
			Copy[tostring(i)] = if NewParticipant.subscriptionCompleted then if NewParticipant.isMutedLocally then VoiceState.LOCAL_MUTED elseif NewParticipant.isMuted then VoiceState.MUTED elseif NewParticipant.isSignalActive then VoiceState.TALKING else VoiceState.INACTIVE else VoiceState.CONNECTING
		end
		return Copy
	end,
	[require(Actions.VoiceStateChanged).name] = function(p2, p3)
		-- upvalues: Dictionary (copy)
		if p2[p3.userId] then
			return Dictionary.join(p2, { [p3.userId] = p3.newState })
		else
			return p2
		end
	end
})