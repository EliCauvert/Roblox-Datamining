-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local CorePackages = game:GetService("CorePackages")
local FFlagEnableVoiceChatStorybookFixModule = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Flags.FFlagEnableVoiceChatStorybookFix)
local CryoModule = require(CorePackages.Packages.Cryo)
local RoduxModule = require(CorePackages.Packages.Rodux)
local VoiceState = nil
VoiceState = if FFlagEnableVoiceChatStorybookFixModule() then require(CorePackages.Workspace.Packages.VoiceChat).Constants.VOICE_STATE else require(script.Parent.Parent.VoiceChatServiceManager).default.VOICE_STATE

return (RoduxModule.createReducer({}, {
	[require(script.Parent.Parent.Actions.VoiceEnabledChanged).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { voiceEnabled = p2.enabled })
	end,
	[require(script.Parent.Parent.Actions.ParticipantAdded).name] = function(p1, p2)
		-- upvalues: VoiceState (ref), CryoModule (copy)
		local UserId = p2.userId
		
		return CryoModule.Dictionary.join(p1, { [UserId] = p1[UserId] or VoiceState.HIDDEN })
	end,
	[require(script.Parent.Parent.Actions.ParticipantRemoved).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { [p2.userId] = CryoModule.None })
	end,
	[require(script.Parent.Parent.Actions.ParticipantsChanged).name] = function(Tbl, p1)
		-- upvalues: VoiceState (ref)
		local NewParticipants = p1.newParticipants
		local Copy = table.clone(Tbl)
		
		for i, NewParticipant in NewParticipants do
			Copy[tostring(i)] = if NewParticipant.subscriptionCompleted then if NewParticipant.isMutedLocally then VoiceState.LOCAL_MUTED elseif NewParticipant.isMuted then VoiceState.MUTED elseif NewParticipant.isSignalActive then VoiceState.TALKING else VoiceState.INACTIVE else VoiceState.CONNECTING
		end
		return Copy
	end,
	[require(script.Parent.Parent.Actions.VoiceStateChanged).name] = function(p2, p3)
		-- upvalues: CryoModule (copy)
		if p2[p3.userId] then
			return CryoModule.Dictionary.join(p2, { [p3.userId] = p3.newState })
		else
			return p2
		end
	end
}))