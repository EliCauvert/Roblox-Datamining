-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Dictionary = require(Parent.llama).Dictionary
local None = require(Parent.llama).None
local RoduxModule = require(Parent.Rodux)
local Actions = ExpChat.Actions

return RoduxModule.createReducer({}, {
	[require(Actions.VoiceParticipantAdded).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		local UserId = p2.userId
		
		return Dictionary.set(p1, UserId, p1[UserId] or false)
	end,
	[require(Actions.VoiceParticipantRemoved).name] = function(p1, p2)
		-- upvalues: Dictionary (copy), None (copy)
		return Dictionary.set(p1, p2.userId, None)
	end,
	[require(Actions.VoiceParticipantToggleMuted).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		if p1[p2.userId] == nil then
			return p1
		else
			return Dictionary.join(p1, { [p2.userId] = p2.isMuted })
		end
	end
})