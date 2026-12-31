local Parent = script:FindFirstAncestor("ExpChat").Parent
local ChatMuteModule = require(Parent.ChatMute)

return require(Parent.Signals).createComputed(function()
	-- upvalues: ChatMuteModule (copy)
	return {
		getMutedGlobalUsernames = ChatMuteModule.getMutedUsernames(),
		getMutedGlobalDisplayNames = ChatMuteModule.getMutedDisplayNames(),
		getMutedGlobalUserIds = ChatMuteModule.getMutedUserIds(),
		muteGlobalUsername = function(Username)
			-- upvalues: ChatMuteModule (upval)
			ChatMuteModule.mutePlayer({ username = Username })
		end,
		unmuteGlobalUsername = function(Username)
			-- upvalues: ChatMuteModule (upval)
			ChatMuteModule.unmutePlayer({ username = Username })
		end,
		muteGlobalDisplayName = function(DisplayName)
			-- upvalues: ChatMuteModule (upval)
			ChatMuteModule.mutePlayer({ displayName = DisplayName })
		end,
		unmuteGlobalDisplayName = function(DisplayName)
			-- upvalues: ChatMuteModule (upval)
			ChatMuteModule.unmutePlayer({ displayName = DisplayName })
		end,
		isUsernameMuted = ChatMuteModule.isUsernameMuted,
		isDisplayNameMuted = ChatMuteModule.isDisplayNameMuted,
		muteGlobalUserId = function(p1)
			-- upvalues: ChatMuteModule (upval)
			ChatMuteModule.mutePlayer({ userId = tostring(p1) })
		end,
		unmuteGlobalUserId = function(p1)
			-- upvalues: ChatMuteModule (upval)
			ChatMuteModule.unmutePlayer({ userId = tostring(p1) })
		end,
		isUserIdMuted = ChatMuteModule.isUserIdMuted
	}
end)